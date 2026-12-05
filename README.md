# e-Şantiye — Construction Site Daily Reporting App (Flutter)

[![CI](https://github.com/LokmanBeyaz/e_santiye/actions/workflows/ci.yml/badge.svg)](https://github.com/LokmanBeyaz/e_santiye/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

A cross-platform **Flutter** enterprise mobile/tablet application built with **MVVM + Provider + Mixin** architecture for managing daily construction site reports across multiple companies and projects.

---

## Architecture Overview

```mermaid
flowchart TD
    Views["Feature Views & Atomic Widgets\n(Login · Company · Project · Daily Report)"]
    VMs["ChangeNotifier ViewModels\n(LoginVM · CompanyVM · ProjectVM · DailyReportVM + Mixins)"]
    Services["Domain REST Services\n(Auth · Project · Weather · Personnel · Machine · Subcontractor · Work · Image)"]
    Storage["Secure Storage\n(flutter_secure_storage — JWT)"]
    API["Configurable ERP REST API\n(--dart-define=API_BASE_URL)"]

    Views -->|Provider / Consumer| VMs
    VMs --> Services
    Services --> Storage
    Services <-->|HTTPS / JSON + Bearer JWT| API
```

### Architectural Highlights
- **MVVM + Composable Mixins:** `DailyReportViewModel` composes domain-specific mixins (`WeatherMixin`, `PersonnelMixin`, `MachineMixin`, `SubcontractorMixin`, `WorkMixin`, `ReportImageMixin`) to keep state logic modular and maintainable instead of monolithic.
- **Responsive Mobile & Tablet UI:** Dedicated responsive breakpoints (`ResponsiveHelper`) adapt grids, tables, and modal dialogs across portrait/landscape phone and tablet viewports.
- **Token-Scoped Multi-Company Flow:** Authenticates once, stores JWT securely via `flutter_secure_storage`, and exchanges a company-scoped JWT upon company selection.
- **Off-Main-Thread Parsing:** Uses Flutter `compute()` isolates for parsing media/report collections to keep scrolling smooth.
- **Environment-Driven API Configuration:** All API and document host URLs are injected via `--dart-define` with safe placeholder defaults — no production endpoints or secrets are committed.

---

## Modules & Features

1. **Authentication & Multi-Company Context**
   - Secure login with token persistence (`flutter_secure_storage`)
   - Company selection with company-scoped JWT refresh
   - Project selection with date-range filtering
2. **Daily Site Report Modules**
   - **Weather Tracking:** Daily temperature and weather condition logs
   - **Personnel Management:** Employee search, role assignment, daily attendance table, and date-to-date personnel transfer dialog
   - **Machinery Operations:** Working hours/quantity tracking with CRUD support and soft-delete confirmation
   - **Subcontractor Tracking:** Subcontractor account (`Cari`) selection, personnel management, and multi-day transfer flow
   - **Work / BOQ Progress (Metraj):** Structured progress reporting table
   - **Site Photos & Media:** Categorized photo capture/selection (`image_picker`), multipart upload, full-screen viewer, and safe image error fallbacks

---

## Tech Stack

| Category | Packages / Tools |
| --- | --- |
| **Framework** | Flutter, Dart (SDK `^3.11.0`) |
| **State Management** | `provider` (`ChangeNotifier` + domain mixins) |
| **Networking** | `http`, `http_parser` (REST + Multipart file upload) |
| **Security & Permissions** | `flutter_secure_storage`, `permission_handler` |
| **Media & Localization** | `image_picker`, `flutter_localizations`, `intl` (`tr_TR`) |

---

## Project Structure

```text
e_santiye/
├── lib/
│   ├── main.dart
│   ├── core/
│   │   ├── constants/          # AppConstants (dart-define API config), AssetsConstants
│   │   ├── extensions/         # ResponsiveHelper & context theme extensions
│   │   ├── models/             # User, Company, Project & daily report domain models
│   │   ├── services/           # 9 focused REST & secure storage services
│   │   ├── theme/              # Light & dark Material 3 theme
│   │   ├── utils/              # Route transitions (FadeRoute)
│   │   └── widgets/            # Shared dialogs & animated MasterToast
│   └── features/
│       ├── view/               # Login, CompanySelection, ProjectSelection, DailyReport + widgets
│       ├── view_model/         # MVVM ChangeNotifiers & report mixins
│       └── widget/             # Feature-specific reusable widgets
├── assets/image/               # App icon, splash, and UI illustrations
└── test/                       # Unit tests for config, models, and ViewModels
```

---

## Getting Started

### Prerequisites
- Flutter SDK (`>=3.24`, Dart `^3.11.0`)
- A compatible backend REST API implementing the expected endpoints in [app_constants.dart](lib/core/constants/app_constants.dart)

### Install & Run
```bash
flutter pub get

# Run against your own API server using --dart-define
flutter run \
  --dart-define=API_BASE_URL=https://your-api-host.example.com/api \
  --dart-define=DOC_BASE_URL=https://your-docs-host.example.com/
```

### Static Analysis & Tests
```bash
flutter analyze
flutter test
```

## License

This project is available under the MIT License.
