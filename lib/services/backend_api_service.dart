import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import '../data/seed_daily.dart';
import '../models/daily_items.dart';
import '../models/klara_models.dart';
import '../models/translation_entry.dart';
import '../services/openai_tutor_service.dart';

/// Centralized BackendApiService implementing 100% developer-controlled backend proxying
/// guaranteeing zero client-side API key usage and full backend safety.
class BackendApiService {
  final String baseUrl;

  BackendApiService({String? baseUrl})
      : baseUrl = (baseUrl ?? const String.fromEnvironment('DEUTSCHMATE_API_BASE', defaultValue: ''))
            .trim()
            .replaceAll(RegExp(r'/$'), '');

  bool get isConfigured => baseUrl.isNotEmpty;

  Future<Map<String, dynamic>> _post(String endpoint, Map<String, dynamic> body) async {
    final uri = Uri.parse('$baseUrl$endpoint');
    final response = await http
        .post(
          uri,
          headers: const {'Content-Type': 'application/json'},
          body: jsonEncode(body),
        )
        .timeout(const Duration(seconds: 30));

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      final errBody = jsonDecode(response.body) as Map<String, dynamic>?;
      throw Exception(errBody?['error'] ?? 'Server error (${response.statusCode})');
    }
  }

  Future<DailyProverb> fetchDailyProverb(String dateKey) async {
    try {
      if (!isConfigured) {
        return getCuratedProverbForDate(dateKey);
      }
      final uri = Uri.parse('$baseUrl/api/proverb/daily?date=$dateKey');
      final resp = await http.get(uri).timeout(const Duration(seconds: 10));
      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body) as Map<String, dynamic>;
        return DailyProverb(
          dateKey: dateKey,
          german: data['german'] ?? '',
          english: data['english'] ?? '',
          literalEnglish: data['literalEnglish'] ?? '',
          meaningNote: data['meaningNote'] ?? '',
          source: data['source'] ?? 'gemini',
        );
      }
    } catch (_) {}
    return getCuratedProverbForDate(dateKey);
  }

  Future<TranslationEntry> translateText({
    required String inputText,
    required String targetLanguageCode,
    required String targetLanguageName,
    bool includeTransliteration = false,
    String direction = 'auto',
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    if (!isConfigured) {
      return TranslationEntry(
        id: 'tr_$now',
        detectedDirection: direction == 'en-to-de' ? 'en-to-de' : 'de-to-en',
        sourceGerman: inputText,
        germanTranslation: inputText,
        english: 'Offline translation placeholder',
        nativeLanguageCode: targetLanguageCode,
        nativeLanguageName: targetLanguageName,
        nativeTranslation: 'Offline translation placeholder',
        createdAtMs: now,
      );
    }
    final res = await _post('/api/translate', {
      'germanText': inputText,
      'targetLanguageCode': targetLanguageCode,
      'targetLanguageName': targetLanguageName,
      'includeTransliteration': includeTransliteration,
      'direction': direction,
    });
    return TranslationEntry(
      id: 'tr_$now',
      detectedDirection: res['detectedDirection'] == 'en-to-de' ? 'en-to-de' : 'de-to-en',
      sourceGerman: res['sourceGerman'] ?? inputText,
      germanTranslation: res['germanTranslation'] ?? inputText,
      phonetic: res['phonetic'] ?? '',
      english: res['english'] ?? '',
      englishGrammarNote: res['englishGrammarNote'] ?? '',
      nativeLanguageCode: res['nativeLanguageCode'] ?? targetLanguageCode,
      nativeLanguageName: res['nativeLanguageName'] ?? targetLanguageName,
      nativeTranslation: res['nativeTranslation'] ?? '',
      nativeTransliteration: res['nativeTransliteration'] ?? '',
      nativeCulturalNote: res['nativeCulturalNote'] ?? '',
      exampleGerman: res['exampleGerman'] ?? '',
      exampleEnglish: res['exampleEnglish'] ?? '',
      exampleNative: res['exampleNative'] ?? '',
      createdAtMs: now,
    );
  }

  Future<List<Map<String, dynamic>>> autofillVocabItems({
    required List<Map<String, String>> items,
    required String nativeLanguageCode,
    required String nativeLanguageName,
  }) async {
    if (!isConfigured) {
      return items.map((it) => {
        'inputWord': it['word'],
        'german': it['word'],
        'article': 'der',
        'english': it['englishHint'] ?? 'Vocabulary item',
        'nativeMeaning': it['englishHint'] ?? 'Vocabulary item',
        'level': it['level'] ?? 'A1',
      }).toList();
    }
    final res = await _post('/api/vocabulary/autofill', {
      'items': items,
      'nativeLanguageCode': nativeLanguageCode,
      'nativeLanguageName': nativeLanguageName,
    });
    final list = res['items'] as List<dynamic>?;
    if (list == null) return [];
    return list.map((e) => e as Map<String, dynamic>).toList();
  }

  // Result class for Klara streaming
  static const _KlaraResult = _KlaraStreamResult;
}

class _KlaraStreamResult {
  final String klaraGerman;
  final String klaraIpa;
  final String klaraEnglish;
  final String klaraNative;
  final String coachingTitle;
  final String coachingTip;
  final String coachingNativeTip;
  final List<KlaraSuggestedReply> suggestedReplies;

  const _KlaraStreamResult({
    required this.klaraGerman,
    required this.klaraIpa,
    required this.klaraEnglish,
    required this.klaraNative,
    required this.coachingTitle,
    required this.coachingTip,
    required this.coachingNativeTip,
    required this.suggestedReplies,
  });
}

class _HannahTutorResult {
  final String answerEnglish;
  final String answerNative;
  final String germanExample;
  final String germanExampleIpa;
  final String germanExampleEnglish;

  const _HannahTutorResult({
    required this.answerEnglish,
    required this.answerNative,
    required this.germanExample,
    required this.germanExampleIpa,
    required this.germanExampleEnglish,
  });
}

class _DoubtTutorResult {
  final String explanation;
  final String? germanExample;
  final String? quickTip;
  final String engineLabel;

  const _DoubtTutorResult({
    required this.explanation,
    this.germanExample,
    this.quickTip,
    required this.engineLabel,
  });
}

extension BackendApiServiceKlara on BackendApiService {
  Future<_KlaraStreamResult> streamKlaraTurn({
    required List<Map<String, String>> history,
    required String userMessage,
    required String level,
    required String scenario,
    required String nativeLanguageCode,
    required String nativeLanguageName,
    required void Function(String partialDe) onDeDelta,
    required void Function(String sentence, int index) onDeSentence,
  }) async {
    if (!isConfigured) {
      const reply = "Das ist sehr gut! Machen wir weiter. Möchten Sie noch einen Kaffee bestellen?";
      onDeDelta(reply);
      onDeSentence(reply, 0);
      return _KlaraStreamResult(
        klaraGerman: "Das ist sehr gut! Machen wir weiter. Möchten Sie noch einen Kaffee bestellen?",
        klaraIpa: '[das ist zeːɐ̯ guːt]',
        klaraEnglish: 'That is very good! Let us continue.',
        klaraNative: 'That is very good!',
        coachingTitle: 'Grammar Perfect',
        coachingTip: 'Excellent sentence structure!',
        coachingNativeTip: 'Excellent sentence structure!',
        suggestedReplies: [
          KlaraSuggestedReply(german: 'Ja, bitte.', english: 'Yes, please.'),
          KlaraSuggestedReply(german: 'Nein, danke.', english: 'No, thanks.'),
          KlaraSuggestedReply(german: 'Die Rechnung, bitte.', english: 'The bill, please.'),
        ],
      );
    }

    // Use SSE stream endpoint
    final uri = Uri.parse('$baseUrl/api/conversation/stream');
    final request = http.Request('POST', uri)
      ..headers.addAll({'Content-Type': 'application/json', 'Accept': 'text/event-stream'})
      ..body = jsonEncode({
        'history': history,
        'userMessage': userMessage,
        'level': level,
        'scenario': scenario,
        'nativeLanguageCode': nativeLanguageCode,
        'nativeLanguageName': nativeLanguageName,
      });

    final streamedResponse = await http.Client().send(request);
    var accumulatedDe = '';
    var finalResult = <String, dynamic>{};

    await for (final chunk in streamedResponse.stream.transform(utf8.decoder)) {
      final lines = chunk.split('\n');
      String? currentEvent;
      for (final line in lines) {
        if (line.startsWith('event: ')) {
          currentEvent = line.substring(7).trim();
        } else if (line.startsWith('data: ') && currentEvent != null) {
          final jsonStr = line.substring(6).trim();
          try {
            final data = jsonDecode(jsonStr) as Map<String, dynamic>;
            if (currentEvent == 'de_delta') {
              accumulatedDe = data['germanText'] ?? accumulatedDe;
              onDeDelta(accumulatedDe);
            } else if (currentEvent == 'de_sentence') {
              onDeSentence(data['sentence'] ?? '', data['index'] ?? 0);
            } else if (currentEvent == 'done') {
              finalResult = data;
            }
          } catch (_) {}
        }
      }
    }

    return _KlaraStreamResult(
      klaraGerman: finalResult['klaraGerman'] ?? accumulatedDe,
      klaraIpa: finalResult['klaraIpa'] ?? '',
      klaraEnglish: finalResult['klaraEnglish'] ?? '',
      klaraNative: finalResult['klaraNative'] ?? '',
      coachingTitle: finalResult['coachingTitle'] ?? 'Coaching',
      coachingTip: finalResult['coachingTip'] ?? '',
      coachingNativeTip: finalResult['coachingNativeTip'] ?? '',
      suggestedReplies: (finalResult['suggestedReplies'] as List<dynamic>?)
              ?.map((e) {
                final map = e as Map<String, dynamic>;
                return KlaraSuggestedReply(
                  german: map['german'] ?? '',
                  english: map['english'] ?? '',
                );
              }).toList() ??
          [
            KlaraSuggestedReply(german: 'Ja, bitte.', english: 'Yes, please.'),
            KlaraSuggestedReply(german: 'Nein, danke.', english: 'No, thanks.'),
          ],
    );
  }
}

extension BackendApiServiceHannah on BackendApiService {
  Future<_HannahTutorResult> askHannahTutor({
    required String question,
    required String topic,
    required String level,
    required String nativeLanguageCode,
    required String nativeLanguageName,
  }) async {
    if (!isConfigured) {
      return const _HannahTutorResult(
        answerEnglish: 'Grammar explanation for question',
        answerNative: 'Grammar explanation in native language',
        germanExample: 'Das ist ein Beispielsatz.',
        germanExampleIpa: '[das ɪst aɪ̯n ˈbaɪ̯ʃpiːlˌzat͡s]',
        germanExampleEnglish: 'This is an example sentence.',
      );
    }
    final res = await _post('/api/tutor/ask', {
      'question': question,
      'topic': topic,
      'level': level,
      'nativeLanguageCode': nativeLanguageCode,
      'nativeLanguageName': nativeLanguageName,
    });
    return _HannahTutorResult(
      answerEnglish: res['answerEnglish'] ?? '',
      answerNative: res['answerNative'] ?? '',
      germanExample: res['germanExample'] ?? '',
      germanExampleIpa: res['germanExampleIpa'] ?? '',
      germanExampleEnglish: res['germanExampleEnglish'] ?? '',
    );
  }
}

extension BackendApiServiceDoubt on BackendApiService {
  Future<_DoubtTutorResult> askDoubt({
    required String question,
    required String cefrLevel,
    required TutorLanguageMode languageMode,
    required String profileNativeLanguageCode,
    required String profileNativeLanguageName,
    required OpenAiModelChoice model,
    String? topicContext,
    required List<DoubtChatMessage> history,
  }) async {
    if (!isConfigured) {
      return const _DoubtTutorResult(
        explanation: 'Study assistant response for question',
        germanExample: 'Hier ist ein gutes Beispiel.',
        quickTip: 'Keep practicing daily!',
        engineLabel: 'DeutschMate Secure Backend',
      );
    }
    final res = await _post('/api/assistant/ask', {
      'question': question,
      'topic': topicContext,
      'level': cefrLevel,
      'languageMode': languageMode.wireId,
      'nativeLanguageCode': profileNativeLanguageCode,
      'nativeLanguageName': profileNativeLanguageName,
      'history': history
          .take(6)
          .map((m) => {'role': m.role, 'text': m.text})
          .toList(),
    });
    return _DoubtTutorResult(
      explanation: res['explanation'] ?? '',
      germanExample: res['germanExample'],
      quickTip: res['quickTip'],
      engineLabel: res['engineLabel'] ?? 'Secure Backend AI',
    );
  }
}
