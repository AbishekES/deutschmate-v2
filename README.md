# 🇩🇪 DeutschMate AI — Master German from A1 to C2 🚀

[![Flutter](https://img.shields.io/badge/Flutter-3.3+-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Node.js](https://img.shields.io/badge/Backend-Node.js%2FExpress-339933?logo=node.js&logoColor=white)](https://nodejs.org)
[![Firebase](https://img.shields.io/badge/Database-Firebase%20Firestore-FFCA28?logo=firebase&logoColor=black)](https://firebase.google.com)
[![Gemini API](https://img.shields.io/badge/AI-Google%20Gemini%20Flash-4285F4?logo=google&logoColor=white)](https://ai.google.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

**DeutschMate** is a state-of-the-art, AI-powered German language learning mobile application built with **Flutter (Material 3)** and a secure **Node.js/TypeScript Developer-Controlled Backend**. Styled in an exquisite Google AI Studio dark slate/charcoal theme with vibrant Gemini blue-violet-cyan neon accents, DeutschMate offers an immersive, privacy-first learning journey for CEFR levels **A1 through C2**.

---

## ✨ Key Features & Architecture

### 🤖 1. AI-Powered Sub-Studios (Backend-Secured)
- **Klara Conversational AI**: Real-time streaming German conversation partner with speech synthesis, phonetic breakdowns, and immediate coaching tips.
- **Hannah 4-Case Grammar Tutor**: Interactive expert grammar tutor specializing in Nominativ, Akkusativ, Dativ, and Genitiv with instant examples and audio playback.
- **AI Study Assistant**: Doubt-clearing chatbot supporting trilingual explanations (English, German, Malayalam/Manglish) with multi-model fallback.
- **Afrin the Study Cat**: Interactive study companion in Friends Zone accessible via `/afrin <prompt>` for quick study tips and motivation.

### 👥 2. Friends Zone Anonymous Study Group Chat
- Secure, privacy-first peer study lounge with auto-generated pseudonyms (`GermanLearner_XXXX`).
- Channel filters (**All Learners**, **A1–A2**, **B1–C2**).
- Built-in profanity filter, PII redaction, reporting, and moderation.

### 📚 3. Comprehensive Curriculum & Tools
- **24-Day Structured Daily Lessons**: Sequential progression unlocking daily grammar, vocabulary, and quizzes.
- **Smart Trilingual Translator**: Instant German-to-English/Native translation with grammar notes, IPA phonetic guides, and audio.
- **Neon Vocabulary Deck**: Spaced-repetition flashcards with bulk import and AI autofill.
- **Goethe & telc Exam Simulator**: 3-Teile exam practice (Hören, Lesen, Schreiben, Sprechen) with strict readiness tracking.
- **Fun Zone**: Gamified learning with mini-games, daily challenges, streak counters, and XP badges.

---

## 🔒 Privacy & Security First
- **Zero API Key Exposure**: End-users never see or manage API keys. All calls to Google Gemini and Azure Speech are securely routed through the developer-controlled Node.js backend.
- **Cloud Synchronization**: User profiles, streaks, vocabulary decks, and exam progress securely synced via Firebase Authentication & Cloud Firestore.

---

## 🛠️ Tech Stack

- **Frontend**: Flutter, Dart, Provider state management, Google Fonts, FlutterTTS, AudioPlayers, SQLite local caching.
- **Backend**: Node.js, Express, TypeScript, Firebase Admin / Firestore, Google GenAI SDK (`@google/genai`).
- **Design System**: Material 3 Dark Theme with Slate (`#0A0F1D`, `#131B2E`) and Gemini Neon Accents (`#2563EB`, `#7C3AED`, `#06B6D4`).

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `>=3.3.0`
- Node.js `18+` & npm
- Firebase CLI & project configuration (`lib/firebase_options.dart`)

### 1. Run the Backend
```bash
cd backend
npm install
# Set up your .env file with GEMINI_API_KEY=your_key
npm run dev
```

### 2. Run the Flutter App
```bash
flutter pub get
flutter run --dart-define=DEUTSCHMATE_API_BASE=http://localhost:3000
```

---

## 📄 License
This project is open-source under the [MIT License](LICENSE).

---


