<p align="center">
  <img src="assets/icons/main_logo.png" alt="Boshra Logo" width="160" />
</p>

<h1 align="center">Boshra (بُشرى)</h1>

<p align="center">
  <strong>Your Ad-Free Islamic Companion on the Path of Goodness</strong><br />
  <em>Quran • Prayer Times • Azkar • Boshra's Post • Interactive Islamic History • Widgets</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-3.12+-0175C2?logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Firebase-Functions%20%7C%20Firestore%20%7C%20FCM-FFCA28?logo=firebase&logoColor=black" alt="Firebase" />
  <img src="https://img.shields.io/badge/Languages-8%20Locales-2E7D32" alt="8 Languages" />
  <img src="https://img.shields.io/badge/Ads-100%25%20Ad--Free-C9A227" alt="100% Ad-Free" />
</p>

---

## 🌿 About Boshra

**Boshra (بُشرى)** is a comprehensive, 100% ad-free Islamic mobile application built with **Flutter**. Designed with calm aesthetics, rich custom animations, and a privacy-first architecture, Boshra brings together daily worship, interactive Islamic history, practical Fiqh calculators, live Android home screen widgets, and an optional anonymous kindness network — all localized in **8 languages**.

---

## ✨ Complete Feature Overview

### 📖 Quran & Recitation
- **The Holy Quran (`quran`)**: Clean, book-like Mushaf reading experience using authentic **Uthmanic** and **AmiriQuran** calligraphy, with Tafsir, Ayah interactions, and saved bookmarks.
- **My Quran Marks (`علاماتي في القرآن`)**: Quick-access card on the Home screen displaying your latest saved Quran bookmarks.
- **Audio Reciters (`reciter`)**: Stream and listen to recitations from renowned reciters with background playback support (`just_audio` + `just_audio_background`).
- **Quran Memorization (`hifz`)**: Dedicated tools to support daily Hifz and review.
- **Islamic Radio (`radio`)**: Live Quran and Islamic radio streaming.

### 🕌 Prayer, Qibla & Mosques
- **Accurate Prayer Times (`prayer`)**: Offline calculation via `adhan` with live countdown to the next prayer, customizable Adhan audio alerts, and pre-prayer notifications.
- **Travel Prayer (`travel_prayer`)**: Practical assistant for Qasr and Jam' rules while traveling.
- **Qibla Compass (`qibla`)**: Real-time Qibla direction powered by device compass and location sensors.
- **Nearby Mosques (`mosque`)**: Locate nearby mosques on an interactive map (`google_maps_flutter`).

### 📿 Azkar, Tasbih & Boshra's Garden
- **Daily Azkar (`azkar`)**: Categorized Morning, Evening, Sleep, and situational supplications with interactive counters and progress tracking.
- **Digital Tasbih (`tasbih`)**: Smooth Dhikr counter with tactile haptic feedback.
- **Worship Tracker & Boshra's Garden (`tracker`, `bushra`)**: Track daily worship habits alongside **Boshra (بُشرى)**, an animated companion bird whose garden flourishes with your consistency.
- **Gratitude Journal (`gratitude`)**: A quiet space for daily reflection and thankfulness.
- **Names of Allah (`names_of_allah`)**: Explore and reflect on the 99 Beautiful Names of Allah.

### 🕊️ Boshra's Post (`post`) — Anonymous Kindness & Duas
- **Opt-In & Privacy-First**: Zero server contact until the user explicitly opts in. No name, email, phone number, or social profile is ever collected.
- **Send & Receive Good Words**: Write a kind word or sincere dua and let Boshra carry it anonymously to a fellow Muslim anywhere in the world — in the same app language.
- **Safety & Moderation**: Automated client & server content filtering, daily send limits, one-tap reporting/blocking, automatic data expiry, and full in-app data deletion (`deleteMyData`).
- **Sadaqa Jariya (`sadaqa`) & Letters (`letters`)**: Shareable good-deed links and uplifting spiritual messages.

### 🏛️ Interactive Islamic History & Learning
- **Ghazawat (`ghazawat`)**: Animated, interactive visual storytelling of major historical events:
  - **Battle of Badr** (غزوة بدر)
  - **Battle of Uhud** (غزوة أحد)
  - **Battle of the Trench / Khandaq** (غزوة الخندق)
  - **Conquest of Makkah** (فتح مكة)
- **Prophets of Allah (`prophets`)**: Illustrated interactive stories starting with **Prophet Noah (عليه السلام)** (adhering strictly to Islamic etiquette), paired with a dedicated randomized quiz challenge.
- **The Hijra Journey (`hijra`)**: Cinematic interactive experience built with custom **GLSL fragment shaders** (`hijra_sky`, `hijra_grain`, `hijra_post`) and immersive spatial audio (`flutter_soloud`).
- **History of the Kaaba (`kaaba_history`)**: Visual journey through the history of the Sacred House.
- **More Knowledge Modules**: **Sahaba Quiz (`sahaba_quiz`)**, **Ibtada (`ibtada`)**, **Stories (`story`)**, **Muslims' Journey (`muslims_journey`)**, and **Treasure (`treasure`)**.

### 🧮 Islamic Calculators & Astronomy
- **Zakat Calculator (`zakat`)**: Easy calculation of Zakat obligations.
- **Mawarith Calculator (`mawarith`)**: Islamic inheritance distribution helper.
- **Islamic Astronomy (`astro`)**: Moon phases and sky-related Islamic insights.

### 📱 Home Screen Widgets & Smart Notifications
- **Android Home Screen Widgets (`widgets`)**:
  - **Next Prayer Widget**: Always-visible countdown to the upcoming prayer.
  - **Boshra's Garden Widget**: Live status of your daily worship companion on your home screen.
- **Smart Notification Coordinator**: Localized Adhan alerts, Morning/Evening Azkar reminders, daily "Message from the Quran" verses, and Boshra's Post delivery alerts — all automatically synchronized when you change the app language.

### 🌍 Localization, Accessibility & Privacy
- **8 Full Languages (RTL & LTR)**:
  - العربية (`ar`) • English (`en`) • Français (`fr`) • Español (`es`) • Italiano (`it`) • فارسی (`fa`) • اردو (`ur`) • हिन्दी (`hi`)
- **Adaptive Design**: Light & Dark themes, glassmorphism accents, custom typography (`IBMPlexSansArabic`, `Uthmanic`, `AmiriQuran`, `ArefRuqaa`, `CormorantGaramond`), and dedicated **Accessibility (`accessibility`)**, **Permissions (`permissions`)**, and **Diagnostics (`diagnostics`)** screens.
- **100% Ad-Free**: No third-party ad networks, no behavioral tracking, and transparent bilingual legal pages:
  - [Privacy Policy](https://boshra-privacy-policy.web.app/privacy.html)
  - [Terms of Use](https://boshra-privacy-policy.web.app/terms.html)

---

## 🛠️ Technology Stack

| Layer | Technologies |
| :--- | :--- |
| **Framework & Language** | Flutter, Dart (`^3.12.2`) |
| **State & Storage** | `provider`, `shared_preferences`, `path_provider` |
| **Audio & Graphics** | `just_audio`, `just_audio_background`, `flutter_soloud`, `video_player`, Custom GLSL Fragment Shaders |
| **Prayer, Quran & Location** | `adhan`, `quran`, `geolocator`, `geocoding`, `flutter_compass`, `sensors_plus`, `google_maps_flutter` |
| **Notifications & Background** | `flutter_local_notifications`, `timezone`, `flutter_timezone`, `workmanager`, `home_widget` |
| **Cloud Backend (Opt-In Post)** | Firebase Core, Firebase Anonymous Auth, Cloud Functions (`europe-west1`), Cloud Firestore, Firebase Cloud Messaging, Firebase App Check |
| **Static Legal Hosting** | Firebase Hosting (`hosting/privacy.html`, `hosting/terms.html`) |

---

## 📂 Project Structure

```text
Boshra/
├── lib/
│   ├── core/               # Theme, providers (LocaleProvider), NotificationCoordinator
│   ├── features/           # Modular feature packages (quran, prayer, azkar, post, ghazawat, prophets, hijra, widgets, ...)
│   └── l10n/               # ARB localizations for all 8 languages
├── functions/              # Firebase Cloud Functions for Boshra's Post (Node.js)
├── hosting/                # Lightweight static Privacy Policy & Terms of Use site
├── android/                # Android native code, Kotlin Home Screen Widgets & Gradle config
└── assets/                 # Fonts, icons, audio, shaders, videos & static data
```

---

## 🚀 Getting Started

### Prerequisites
- **Flutter SDK** (stable) & **Dart SDK** (`>=3.12.2`)
- **Android Studio** / **Xcode** for emulator or device runs
- **Node.js** & **Firebase CLI** (only if deploying Cloud Functions or Hosting)

### Run Locally
```bash
git clone https://github.com/MahmoudAshraf19/Boshra.git
cd Boshra
flutter pub get
flutter run
```

### Build Android Release (App Bundle)
```bash
flutter build appbundle --release --no-tree-shake-icons
```

### Deploy Legal Pages (Firebase Hosting)
```bash
firebase deploy --only hosting
```

---

## 🤝 Contributing

Contributions, bug reports, and feature suggestions are always welcome! Feel free to open an issue on the [Issues page](https://github.com/MahmoudAshraf19/Boshra/issues).

---

## 📄 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

---

<p align="center">
  <strong>Eng. Mahmoud Ashraf — Boshra</strong><br />
  <strong>المهندس / محمود أشرف — بُشرى</strong><br />
  <em>Built with care as a calm, ad-free companion for daily worship.</em>
</p>
