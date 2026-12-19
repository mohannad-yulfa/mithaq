<div align="center">

# Mithaq — منصة ميثاق

**Multi-Tenant Institutional Document Lifecycle & Local AI Evaluation Mobile App**

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![State Management](https://img.shields.io/badge/GetX-Clean_Architecture-8E24AA?style=for-the-badge)](https://pub.dev/packages/get)
[![Backend](https://img.shields.io/badge/Laravel_Sanctum-REST_API-FF2D20?style=for-the-badge&logo=laravel&logoColor=white)](https://laravel.com)
[![Local AI](https://img.shields.io/badge/Python_FastAPI-Local_NLP-009688?style=for-the-badge&logo=fastapi&logoColor=white)](https://fastapi.tiangolo.com)
[![UI Theme](https://img.shields.io/badge/Theme-Obsidian_Violet-7C3AED?style=for-the-badge)](#interactive-ui-showcase)

<br />

### 🎨 Interactive UI Board (All 54 Screens & Modals)
**[👉 Open Mithaq Mobile UI Board (Live Preview)](https://mohannad-yulfa.github.io/mithaq/)**  
*(54 Frames at `390×844px` · 27 Screens × Dark & Light Modes · Print / PDF & Figma `html.to.design` Ready)*

</div>

---

## 📌 Overview

**Mithaq (منصة ميثاق)** is an enterprise-grade, multi-tenant document lifecycle management platform designed for academic institutions and administrative organizations. This Flutter mobile companion app implements **Feature-First Clean Architecture** with a crisp **Obsidian Tech-Minimalist** visual language (`#09090B` / `#7C3AED`), enabling authors, contributors, and authorized evaluators to track document versions, compare diffs, run strictly **on-premise Local NLP analysis**, and issue formal governance decisions on the go.

---

## ✨ Key Features

| Module | Capabilities |
| :--- | :--- |
| **🔐 Auth & Session Security** | Email/password sign-in via Laravel Sanctum tokens, invited account activation by invite code, forgot/reset password OTP workflow, and secure logout confirmation. |
| **📊 Executive Overview** | Organization workspace header, live document cycle completion progress, bento KPI counters (active docs, pending tasks, review queue, verified archive), and quick **Join by Code** action. |
| **📄 Documents & Contributor Tasks** | Filterable documents queue (`Draft`, `In Review`, `Revisions Requested`, `Approved`), dedicated contributor tasks tab, section ownership tracking, and external PDF/DOCX uploads (up to 25 MB). |
| **🔒 Immutable Version Ledger & Audit Trail** | Read-only version history with SHA integrity hashes and freeze tags, automated pre-submission completeness check modal, and full chronological audit log (`FREEZE_AND_SUBMIT`, `SECTION_UPDATED`, `CHANGES_REQUESTED`). |
| **⚖️ Evaluation Queue & Visual Diff** | Frozen read-only submission preview, line-by-line **Visual Diff** comparison (`v1.0 → v2.0`), timestamped reviewer notes, and structured decision modals (**Approve & Publish**, **Request Revisions**, **Final Reject**). |
| **✨ On-Premise Local AI Assistant** | Advisory-only local Python/FastAPI NLP sheet offering **Semantic Similarity** against the institutional archive (Sentence Transformers) and **Executive Summarization**—with zero external cloud data transfer. |
| **🗄️ Verified Institutional Archive** | Searchable and unit-filterable archive of officially approved records with verification tags, SHA fingerprints, and direct PDF downloads. |
| **🔔 Notifications & Settings** | Real-time notifications center (with unread filter & mark-all-read), FCM push toggle, Dark/Light mode switching, Arabic (`RTL`) / English (`LTR`) localization, and demo role switcher (`Evaluator`, `Creator`, `Contributor`). |

---

## 🖥️ Interactive UI Showcase

All **27 screens and workflow modals** across both **Dark Mode** (`#09090B`) and **Light Mode** (`#FAFAFA`)—totaling **54 frames at `390×844px`**—are bundled in [`docs/index.html`](docs/index.html) with live theme filtering and print/PDF export.

### Screen Groups Included
1. **01 — Auth & Session (5 Screens):** Splash Screen, Login, Activate Invited Account, Forgot Password, Reset Password
2. **02 — Overview & Documents (6 Screens):** Overview Dashboard, Documents List, My Tasks, Document Details (Sections), Immutable Version Ledger, Audit Log
3. **03 — Evaluation & Local AI (6 Screens):** Reviews Queue, Frozen Submission Preview, Visual Diff, Review Notes, Local AI Semantic Similarity Sheet, Local AI Executive Summary Sheet
4. **04 — Archive, Notifications & Settings (4 Screens):** Institutional Archive, Notifications Center, Profile & Settings, Logout Confirmation Modal
5. **05 — Workflow & Decision Modals (6 Modals):** Join by Invite Code, Upload External Version, Pre-Freeze Completeness Check, Approve & Publish, Request Revisions, Final Reject

---

## 🏗️ Architecture & Project Structure

The project follows **Feature-First Clean Architecture** (`data` / `domain` / `presentation`) powered by **GetX**:

```text
lib/
├── core/
│   ├── constants/         # API endpoints, exact Figma design tokens (AppColors), app constants
│   ├── localization/      # Arabic & English translations (AppTranslations) & LocaleController
│   ├── network/           # ApiClient & ApiExceptions (30s API / 120s Local AI timeouts)
│   ├── routes/            # Named routes (AppRoutes) & GetPage bindings (AppPages)
│   ├── storage/           # TokenStorage for Sanctum authentication
│   ├── theme/             # Material 3 Dark/Light themes (IBM Plex Sans Arabic, Inter, JetBrains Mono)
│   ├── utils/             # AppDialogs, AppToast & form Validators
│   └── widgets/           # Reusable Mithaq UI kit (BrandMark, Button, Panel, ModalShell, StatusBadge, TopBar)
├── features/
│   ├── archive/           # Verified institutional archive search & filtering
│   ├── auth/              # Splash, Login, Invited Activation, Forgot & Reset Password
│   ├── documents/         # Documents, My Tasks, Version Ledger, Upload & Completeness Check modals
│   ├── evaluation/        # Reviews Queue, Frozen Preview, Visual Diff, Local AI Sheet & Decision Modals
│   ├── home/              # Main navigation shell, Overview Dashboard & Join Code modal
│   ├── notifications/     # Notifications center & read-state management
│   └── profile/           # User identity, theme/locale preferences, FCM & role preview
├── app.dart
└── main.dart
