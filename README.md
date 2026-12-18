<p align="center">
  <img src="assets/images/app_logo.png" alt="Tech Nest Admin Logo" width="200">
</p>

<h1 align="center">Tech Nest Admin</h1>

<p align="center">
  <strong>Enterprise-Grade E-Commerce Management Dashboard</strong>
  <br>
  <em>The operational backbone for the modern e-commerce ecosystem, engineered with scalability and performance at its core.</em>
</p>

<p align="center">
  <a href="https://flutter.dev">
    <img src="https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">
  </a>
  <a href="https://dart.dev">
    <img src="https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">
  </a>
  <a href="https://firebase.google.com/">
    <img src="https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black" alt="Firebase">
  </a>
  <a href="LICENSE">
    <img src="https://img.shields.io/badge/License-MIT-success?style=for-the-badge" alt="License">
  </a>
  <img src="https://img.shields.io/badge/Status-Production_Ready-brightgreen?style=for-the-badge" alt="Status">
</p>

<br>

## 🚀 About the Project

**Tech Nest Admin** is a premium, highly scalable administrative panel designed to serve as the control center for the Tech Nest e-commerce ecosystem. Moving beyond simple data entry, it is built to handle complex operational workflows, providing administrators with real-time insights and unparalleled control over their product catalogs, inventory levels, and system health.

Built with a relentless focus on maintainability and performance, it leverages industry-leading practices to deliver a SaaS-level experience directly to your dashboard.

---

## ✨ Key Features

We engineered Tech Nest Admin to handle enterprise-level demands without compromising on user experience.

| Feature | Description |
| :--- | :--- |
| 📦 **Product Management** | Comprehensive CRUD capabilities for the product catalog. Handle complex variants, dynamic pricing, multiple high-res image assets, and real-time stock status seamlessly. |
| 🗂️ **Category Routing** | Dynamically structure and restructure your store’s taxonomy. Manage complex hierarchies with intuitive nested category controls. |
| 📊 **Admin Dashboard** | High-level metrics at a glance. Monitor platform health, recent transactions, and fulfillment statuses through a responsive, data-driven interface. |
| 🔐 **Secure Access** | Fortified session management with encrypted token handling and protected routing, ensuring your sensitive data remains inaccessible to unauthorized entities. |
| 🌍 **Localization Ready** | Built with `flutter_slang`, supporting instant, type-safe multi-language translations for global operations teams. |

---

## 🛠️ Tech Stack

Tech Nest Admin is built upon a foundation of modern, highly scalable technologies designed for long-term growth and stability.

- **Frontend Framework**: Flutter (Dart 3+)
- **Architecture Standard**: Clean Architecture (Strict Presentation → Domain → Data boundaries)
- **State Management**: Cubit (Bloc) utilizing sealed states for exhaustive UI rendering.
- **Networking**: Dio (integrated via a custom `BaseApiClient` with advanced interceptors)
- **Dependency Injection**: `get_it` for decoupled service provision.
- **Routing**: `go_router` supporting deep linking and robust route guarding.
- **Backend Infrastructure**: Firebase & Scalable REST APIs.

---

## 💡 Why Tech Nest Admin?

- **Uncompromising Architecture**: By enforcing strict architectural boundaries, we ensure that UI refactors never break core business logic.
- **Predictable State Flow**: Utilizing Bloc/Cubit with sealed states guarantees that every UI state is handled explicitly, eliminating unhandled exceptions and phantom loading screens.
- **Enterprise-Ready Networking**: Our network layer is abstracted and hardened, providing centralized token injection, error parsing, and transparent retries.
- **Beautiful by Default**: Implements a highly cohesive design system built on custom theme extensions, avoiding inline styling and guaranteeing visual consistency.

---

## 🏗️ Architecture Overview

Our application strictly adheres to the **Clean Architecture** paradigm, ensuring separation of concerns:

1. **Presentation Layer**: Purely reactive UI and State Management. Widgets only listen to `Cubit` states and never perform business logic directly.
2. **Domain Layer**: The heart of the application. Pure Dart code containing `Entities` and `UseCases`. It knows absolutely nothing about Flutter or external APIs.
3. **Data Layer**: The gateway to the outside world. Implements domain contracts via robust Data Sources and maps raw API responses into strongly typed `ApiResult<T>` wrappers.

---

## ⚙️ Installation & Setup

Get the project running on your local machine in minutes.

**1. Clone the repository**
```bash
git clone https://github.com/marwan-gharib/tech-nest-admin.git
cd tech-nest-admin
```

**2. Fetch dependencies**
```bash
flutter pub get
```

**3. Generate localization accessors** *(Required for slang)*
```bash
dart run slang
```

**4. Firebase Configuration** *(If applicable)*
Ensure you have placed the respective `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) in the designated platform directories, or utilize `flutterfire_cli` to configure them automatically.

**5. Run the application**
```bash
flutter run
```

---

## 🚀 Build & Release

Prepare the application for production deployment with optimized, release-ready builds.

**For Android (APK):**
```bash
flutter build apk --release
```

**For Android (App Bundle for Play Store):**
```bash
flutter build appbundle --release
```

**For iOS:**
```bash
flutter build ipa --release
```

---

## 🔮 Future Improvements

We are continuously evolving the platform. Our roadmap includes:

- [ ] **Advanced Analytics Dashboard**: Deep-dive metrics, custom date-range reporting, and user acquisition funnels.
- [ ] **Granular Roles & Permissions (RBAC)**: Fine-tuned access control allowing distinct views for Super Admins, Inventory Managers, and Customer Support.
- [ ] **Order & Fulfillment Management**: End-to-end order tracking, refund processing, and automated shipping integrations.
- [ ] **Real-Time Notification System**: Push notifications and in-app alerts for critical low-stock warnings and high-value orders.

---

## 📄 License

This project is open-sourced under the MIT License. See the [LICENSE](LICENSE) file for the full text.

<br>

<p align="center">
  <em>Crafted with precision for the modern e-commerce landscape.</em>
</p>
