// Model for Hannah tutor chat messages
class HannahChatMessage {
  final String id;
  final String uid;
  final String role; // 'user' or 'assistant'
  final String content;
  final int createdAtMs;

  const HannahChatMessage({
    required this.id,
    required this.uid,
    required this.role,
    required this.content,
    required this.createdAtMs,
  });

  factory HannahChatMessage.fromJson(Map<String, dynamic> json) {
    return HannahChatMessage(
      id: json['id'] as String? ?? '',
      uid: json['uid'] as String? ?? '',
      role: json['role'] as String? ?? 'user',
      content: json['content'] as String? ?? '',
      createdAtMs: (json['created_at_ms'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uid': uid,
      'role': role,
      'content': content,
      'created_at_ms': createdAtMs,
    };
  }

  HannahChatMessage copyWith({
    String? id,
    String? uid,
    String? role,
    String? content,
    int? createdAtMs,
  }) {
    return HannahChatMessage(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      role: role ?? this.role,
      content: content ?? this.content,
      createdAtMs: createdAtMs ?? this.createdAtMs,
    );
  }

  @override
  String toString() {
    return 'HannahChatMessage(id: $id, role: $role, content: ${content.substring(0, content.length > 50 ? 50 : content.length)}...)';
  }
}