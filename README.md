<div align="center">

# 🔐 Auth UI

**A pixel-perfect, cross-platform Flutter authentication flow — Splash, Login & Sign Up.**

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](#-license)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-informational?style=for-the-badge)](#)

[![Stars](https://img.shields.io/github/stars/Tarek3222/Auth-UI?style=for-the-badge)](https://github.com/Tarek3222/Auth-UI/stargazers)
[![Last Commit](https://img.shields.io/github/last-commit/Tarek3222/Auth-UI?style=for-the-badge)](https://github.com/Tarek3222/Auth-UI/commits/main)

</div>

---

## 📖 Overview

**Auth UI** is a Flutter implementation of a modern authentication experience — a **Splash screen**, **Login screen**, and **Sign Up screen** — built from a UI/UX design and translated into clean, reusable Flutter widgets.

The project focuses on **front-end craftsmanship**: precise layout, custom form fields, SVG-based iconography, and a design system driven entirely by shared assets rather than one-off styling. It's built as a **foundation** — the visual and structural layer that a real authentication feature (Firebase Auth, a REST API, or any backend) can be plugged into.

**Who it's for:**
- 📱 Developers who need a ready-made, well-organized auth UI to bootstrap a new app
- 🎨 Designers/engineers evaluating how a Figma-style auth flow translates into Flutter
- 🧑‍💻 Recruiters/reviewers looking for evidence of clean widget composition and asset-driven UI work

**Key value:** a small, readable codebase that demonstrates disciplined component reuse (`CustomTextFormFiled`), scalable vector iconography, and a folder structure ready to grow into a full-featured app.

---

## ✨ Features

- ✅ **Splash Screen** — animated intro with logo, brand copy, and timed auto-navigation
- ✅ **Login Screen** — username/password fields, "Forgot Password?" affordance, social login row (Google, Facebook, Apple)
- ✅ **Sign Up Screen** — full registration form (first name, last name, username, email, password, confirm password)
- ✅ **Reusable Input Component** — a single `CustomTextFormFiled` widget powers every text field in the app
- ✅ **SVG-First Iconography** — logo and social icons rendered via `flutter_svg` for crisp, resolution-independent visuals
- ✅ **Custom Typography** — bundled Roboto (Regular/Bold) fonts for consistent branding across platforms
- ✅ **Two-Way Navigation** — seamless push/pop flow between Login and Sign Up
- ✅ **Multi-Platform Ready** — Android, iOS, Web, Windows, macOS, and Linux targets are pre-configured

---

## 📸 Screenshots

<div align="center">

| Splash | Login | Sign Up |
|:---:|:---:|:---:|
| <img src="assets/app_images/splash.png" width="220"/> | <img src="assets/app_images/login.png" width="220"/> | <img src="assets/app_images/sign_up.png" width="220"/> |

</div>

---

## 🛠 Tech Stack

| Category | Technology |
|---|---|
| **Framework** | [Flutter](https://flutter.dev) (stable channel) |
| **Language** | [Dart](https://dart.dev) `^3.11.5` |
| **UI Toolkit** | Material Design widgets |
| **Vector Graphics** | [`flutter_svg`](https://pub.dev/packages/flutter_svg) `^2.3.0` |
| **Iconography** | `cupertino_icons`, custom SVG assets |
| **Fonts** | Custom-bundled Roboto (Regular/Bold) |
| **Linting** | `flutter_lints` `^6.0.0` |
| **Platforms** | Android · iOS · Web · Windows · macOS · Linux |

> **Not yet part of this project** (see [Future Improvements](#-future-improvements)): state management library, dependency injection, backend/API integration, persistent local storage, and automated CI/CD. This repo currently focuses on the UI layer.

---

## 🏗 Architecture

The codebase favors **simplicity and readability** over premature abstraction, matching its current scope as a UI-focused flow:

- **Pattern:** Presentation-only, view/widget separation — no business logic layer yet since there's no backend to orchestrate
- **State Management:** Native Flutter (`StatelessWidget` / `StatefulWidget`) — the only mutable state today is the splash screen's timed navigation
- **Dependency Injection:** None required at this stage (no services to inject)
- **Networking:** Not implemented — screens are static/local until an API or auth provider is wired in
- **Local Storage:** Not implemented — no persisted user/session data yet
- **Error Handling:** Not yet implemented (no forms currently validate input — see roadmap)

**Folder structure:**

```
lib/
├── main.dart                        # App entry point & MaterialApp config
├── views/
│   ├── splash_view.dart             # Animated splash + timed navigation
│   ├── login_view.dart              # Login screen scaffold
│   └── sign_up_view.dart            # Sign up screen & form
└── widgets/
    ├── home_body.dart               # Login form body (extracted for reuse/testing)
    └── custom_text_form_filed.dart  # Shared styled TextFormField
```

Assets are similarly organized by purpose (`assets/images`, `assets/svgs`, `assets/fonts`, `assets/app_images`), keeping design resources decoupled from code.

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable channel, compatible with Dart `^3.11.5`)
- A configured emulator/simulator, physical device, or a Chrome/desktop target

### Installation

```bash
# Clone the repository
git clone https://github.com/Tarek3222/Auth-UI.git
cd Auth-UI

# Install dependencies
flutter pub get
```

### Run the project

```bash
# List available devices
flutter devices

# Run on a connected device/emulator
flutter run

# Or target a specific platform
flutter run -d chrome
flutter run -d windows
```

---

## 💡 Engineering Highlights

- **Component reuse over duplication** — every text field across Login and Sign Up shares one `CustomTextFormFiled` widget, so styling changes happen in a single place instead of six.
- **Scalable, resolution-independent assets** — icons and the logo are SVGs rendered through `flutter_svg`, avoiding blurry raster icons across device densities.
- **Design-to-code fidelity** — layout uses `Stack`/`Positioned` compositions to precisely match the source design's overlapping shapes (e.g., the layered rectangles behind the login form).
- **Separation of concerns** — screen scaffolding (`views/`) is kept separate from composable UI pieces (`widgets/`), making the login form body reusable and easier to test in isolation.
- **Clean baseline for growth** — no premature architecture (state management, DI, networking layers) was bolted on before there was a real need for it, keeping the code easy to read and easy to extend correctly.


---

## 📄 License

This project is licensed under the **MIT License**.
*(No `LICENSE` file is present yet — add one at the repo root to make this official; see [choosealicense.com](https://choosealicense.com/licenses/mit/).)*

---

## 👤 Author

**Tarek**

[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Tarek3222)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](www.linkedin.com/in/tarek-ahmed-belal-62b238368)
[![Email](https://img.shields.io/badge/Email-D14836?style=for-the-badge&logo=gmail&logoColor=white)](mailto:tarekahmedbelal@gmail.com)

