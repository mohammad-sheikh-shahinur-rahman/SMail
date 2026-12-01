<div align="center">

  <img src="assets/images/logo.png" alt="S MAIL Logo" width="100" />

  # 📬 S MAIL

  **An Ultra-Secure, AI-Powered, Luxury cPanel & IMAP/SMTP Email Client for Flutter**

  [![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
  [![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
  [![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Desktop-4CAF50?style=for-the-badge)](https://flutter.dev)
  [![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)](LICENSE)

  *Experience email management redefined with liquid glassmorphism, real-time push sync, on-device AI summarization, hands-free voice typing, and military-grade local encryption.*

</div>

---

## 🌟 Overview

**S MAIL** is an advanced, high-performance Flutter email client engineered specifically for cPanel, custom domain IMAP/SMTP accounts, and enterprise mail servers. Built with a reactive **Drift SQLite** offline-first architecture and **Glassmorphism UI**, S MAIL delivers a seamless, luxury experience across phones, tablets, and desktop devices.

---

## ✨ Feature Highlights

### 🎨 Glassmorphism & Adaptive UI
- **Liquid Glass Theme**: Translucent frosted glass cards, adaptive backdrop blurs, and dynamic ambient lighting.
- **Adaptive Multi-Pane Layout**: Automatically transforms into a 2-column split-view layout on Tablets, Foldables, and Desktops ($\ge 720\text{dp}$).
- **Dark & Light Modes**: Native dark mode optimization for OLED displays.

### ⚡ Real-Time Sync & Background Mail
- **IMAP Push Listener**: Immediate incoming email detection via `enough_mail` IMAP IDLE.
- **WorkManager Background Worker**: Background polling and local push notifications even when the app is closed.
- **Auto-Port & Origin IP Fallback**: Auto-resolves cPanel origin server IPs and Google DNS MX records to bypass Cloudflare proxy timeouts.

### 🤖 Smart AI Engine
- **AI Email Summarizer**: Generates 3 key bullet-point takeaways from long email threads with one tap.
- **Smart Reply Suggestions**: Instant contextual quick-reply chips (*"Sounds good, thank you!"*, *"Thanks for the update!"*).
- **Voice Email Reader (TTS)**: Reads subjects, senders, and message bodies aloud using `flutter_tts`.

### 🎙️ Hands-Free Voice Typing
- **Speech-to-Text Compose**: Dictate subject lines and body text naturally in Bengali or English via `speech_to_text`.

### 📥 Power Inbox & Bulk Actions
- **Interactive Swipe Actions**: Swipe right for Mark Read/Unread & Star; swipe left for Archive & Delete.
- **Bulk Operations**: Multi-select mode with **Select All / Deselect All**, counter indicator, and bulk status updates.
- **Quick Filter Chips Bar**: Instant one-tap filter for `Unread`, `Starred`, `Attachments`, and `Today`.
- **Custom Folders & Labels**: Create and organize custom labels (*Work*, *Personal*, *Invoices*).

### 📄 Attachment & Document Hub
- **In-App Image Viewer**: Pinch-to-zoom fullscreen photo gallery powered by `photo_view`.
- **Native PDF Reader**: In-app document viewer powered by `flutter_pdfview`.
- **1-Tap Save to Downloads**: Download attachments directly to device's native `Download` folder.
- **Print & Export to PDF**: Convert entire email correspondence into formatted PDF files for printing or archival.

### 🛡️ Enterprise Security & Privacy
- **Biometric & PIN App Lock**: Lock screen protection with auto-lock timeout upon returning from background.
- **Local AES Encryption**: Credentials and passwords encrypted using `flutter_secure_storage`.
- **Tracking Pixel Suppressor**: Option to block external `<img src="...">` remote images for privacy protection.
- **Phishing & Safety Warning Banner**: Automated security alerts for suspicious external senders or urgent requests.
- **Calendar Invite (.ics) Parser**: Interactive event card rendering for meeting requests.

---

## 🛠️ Tech Stack & Architecture

- **UI Framework**: [Flutter](https://flutter.dev) (Dart 3)
- **Local Database**: [Drift (SQLite)](https://drift.simonbinder.eu)
- **Mail Protocol Engine**: [`enough_mail`](https://pub.dev/packages/enough_mail) (IMAP, SMTP, Mime parsing)
- **Secure Storage**: [`flutter_secure_storage`](https://pub.dev/packages/flutter_secure_storage) (AES-encrypted KeyStore)
- **Background Tasks**: [`workmanager`](https://pub.dev/packages/workmanager)
- **AI & Media**: [`speech_to_text`](https://pub.dev/packages/speech_to_text), [`flutter_tts`](https://pub.dev/packages/flutter_tts), [`photo_view`](https://pub.dev/packages/photo_view), [`flutter_pdfview`](https://pub.dev/packages/flutter_pdfview)
- **Document Generation**: [`pdf`](https://pub.dev/packages/pdf), [`printing`](https://pub.dev/packages/printing)

---

## 📁 Directory Structure

```text
s_mail/
├── lib/
│   ├── core/
│   │   ├── i18n/          # English & Bengali String Localizations
│   │   ├── security/      # Crypto & Secure Storage Services
│   │   └── services/      # Background Sync, Notifications, Home Widgets, Avatar Service
│   ├── data/
│   │   ├── local/db/      # Drift SQLite Tables & Code Generators
│   │   ├── remote/        # IMAP & SMTP Network Handlers
│   │   └── repositories/  # Email Data Repositories & Business Logic
│   ├── presentation/
│   │   ├── screens/       # Inbox, Compose, Email Detail, Lock, Login, Settings
│   │   └── widgets/       # Glassmorphic UI Widgets & Cards
│   └── main.dart          # Application Entry Point & Lifecycle Listeners
└── pubspec.yaml           # Dependencies & Assets Configuration
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `^3.11.0` or higher
- Android Studio / VS Code with Flutter extension
- An active cPanel or IMAP/SMTP Email Account

### Installation

1. **Clone the Repository**
   ```bash
   git clone https://github.com/your-username/s_mail.git
   cd s_mail
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Build Code Generators (Drift DB)**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the Application**
   ```bash
   flutter run
   ```

---

## ⚙️ cPanel Configuration Guide

S MAIL connects seamlessly with cPanel mail servers using the following recommended configurations:

| Protocol | Server Address | Recommended Port | Encryption |
| :--- | :--- | :--- | :--- |
| **IMAP (Incoming)** | `mail.yourdomain.com` | `993` | SSL / TLS |
| **IMAP (Alternative)** | `mail.yourdomain.com` | `143` | STARTTLS / Non-SSL |
| **SMTP (Outgoing)** | `mail.yourdomain.com` | `465` | SSL / TLS |
| **SMTP (Alternative)** | `mail.yourdomain.com` | `587` | STARTTLS |

> **Note**: If your domain uses Cloudflare Proxy (Orange Cloud), S MAIL's built-in **Google DNS MX Resolver** automatically detects the origin server IP (`135.181.x.x`) to bypass Cloudflare timeouts without manual DNS changes.

---

## 📜 License & Acknowledgments

Distributed under the **MIT License**. See `LICENSE` for more information.

Designed with ❤️ for professionals who demand privacy, speed, and luxury.
