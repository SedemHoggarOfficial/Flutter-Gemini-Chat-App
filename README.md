# 🚀 Flutter Gemini Chat App

A **modern, cross-platform AI chat application** built with **Flutter** and powered by **Google Gemini**. This app delivers a clean, responsive chat experience across **Android, iOS, and Web**, with a scalable architecture suitable for production use.

---

## 📌 Table of Contents

1. [Overview](#overview)
2. [Features](#features)
3. [Screenshots](#screenshots)
4. [Tech Stack](#tech-stack)
5. [Project Architecture](#project-architecture)
6. [Getting Started](#getting-started)
7. [Configuration](#configuration)
8. [Running the App](#running-the-app)
10. [Security Considerations](#security-considerations)
11. [Future Improvements](#future-improvements)
12. [Contributing](#contributing)
13. [License](#license)

---

## 📖 Overview

The **Flutter Gemini Chat App** is an AI-powered conversational application that integrates **Google Gemini** for intelligent responses. It is designed with **clean architecture principles**, ensuring maintainability, scalability, and ease of testing.

The app supports real-time chat interactions, handles AI prompts efficiently, and provides a smooth user experience with Flutter’s modern UI capabilities.

---

## ✨ Features

* 🤖 **AI-powered chat** using Google Gemini
* 📱 **Cross-platform support** (Android, iOS, Web)
* 🎨 **Modern Material UI** with Flutter
* 🧠 **State management** using Provider
* 🔌 **Clean separation of concerns** (presentation, domain, data layers)
* 🛠️ **Developer-friendly architecture**
* 🧪 Easy to extend with authentication, persistence, or offline support

---

## 🖼️ Screenshots

Below are screenshots of the application UI. These images are stored in the `screenshots/` folder and will render automatically on GitHub.

## Sample UI Screenshots

Here are some screenshots of the application in action:

<img src="screenshots/welcomeD.png" width="250">
<img src="screenshots/welcomeL.png" width="250">
<img src="screenshots/ChatD.png" width="250">
<img src="screenshots/ChatL.png" width="250">

> 📌 **Note:** Ensure your screenshots are placed in a folder named `screenshots` at the root of the repository and that the filenames match exactly.

---

## 🧰 Tech Stack

* **Flutter** (Dart)
* **Google Gemini API**
* **Provider** for state management
* **Dio** for network requests
* **Material Design 3**

---

## 🏗️ Project Architecture

The project follows a **feature-first clean architecture** approach:

* **Presentation Layer** – UI widgets and controllers
* **Domain Layer** – Business logic and use cases
* **Data Layer** – API services and repositories

This architecture improves:

* Testability
* Maintainability
* Scalability

---

## 🚀 Getting Started

### Prerequisites

Ensure you have the following installed:

* Flutter SDK (latest stable)
* Dart SDK
* Android Studio / VS Code
* A valid **Google Gemini API Key**

---

## ⚙️ Configuration

1. Clone the repository:

   ```bash
   git clone https://github.com/SedemHoggarOfficial/Flutter-Gemini-Chat-App.git
   cd flutter-gemini-chat-app
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Configure your Gemini API key:

   Create a configuration file (e.g. `lib/core/gemini_config.dart`) and add:

   ```dart
   const String geminiApiKey = "YOUR_API_KEY";
   ```

> ❗ Never commit API keys directly to a public repository. Use environment variables or `.gitignore` where possible.

---

## ▶️ Running the App

### Mobile (Android / iOS)

```bash
flutter run
```

### Web

```bash
flutter run -d chrome
```

### Build Release

```bash
flutter build apk
flutter build web
```


---

## 🔐 Security Considerations

* Do **not** expose API keys in source control
* Use `.env` files or secure storage for secrets
* Validate and sanitize user inputs
* Apply request limits where possible

---

## 🚧 Future Improvements

* 🔑 User authentication (Supabase / Firebase)
* 💾 Chat history persistence
* 📡 Offline support
* 🧠 Prompt templates & conversation memory
* 🌍 Multi-language support
* 🧪 Unit & widget testing

---

## 🤝 Contributing

Contributions are welcome!

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Open a Pull Request

Please ensure code follows Flutter best practices and is well-documented.

---

## 📄 License

This project is licensed under the **MIT License**.

---

### ⭐ If you find this project useful, please consider giving it a star on GitHub!

Happy coding! 🚀
