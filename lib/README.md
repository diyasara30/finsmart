# FinSmart 💳
**Smart Receipt Scanning & Expense Management — AI-Powered FinTech App**

---

## 📱 Screens Included

| # | Screen | File |
|---|--------|------|
| 1 | Splash Screen | `splash_screen.dart` |
| 2 | Login Screen | `login_screen.dart` |
| 3 | Home Dashboard | `home_screen.dart` |
| 4 | Scan Receipt | `scan_receipt_screen.dart` |
| 5 | Receipt Results | `receipt_results_screen.dart` |
| 6 | Expense History | `expense_history_screen.dart` |
| 7 | Analytics Dashboard | `analytics_screen.dart` |
| 8 | Budget Tracking | `budget_tracking_screen.dart` |
| 9 | Expense Search | `expense_search_screen.dart` |
| 10 | PDF Reports | `pdf_reports_screen.dart` |
| 11 | Smart Notifications | `notifications_screen.dart` |
| 12 | Spending Prediction | `spending_prediction_screen.dart` |

---

## 🎨 Design System

| Token | Value |
|-------|-------|
| Primary | `#2563EB` Deep Blue |
| Secondary | `#14B8A6` Teal |
| Accent | `#22C55E` Soft Green |
| Background | `#F8FAFC` |
| Card radius | 14–20 px |
| Font | Inter (Google Fonts) |

---

## 🚀 Setup & Run

### Prerequisites
- Flutter SDK `>=3.0.0`
- Dart SDK `>=3.0.0`
- Android Studio / VS Code with Flutter extension
- Android emulator or physical device

### 1. Clone / Copy the project
```bash
cd finsmart
```

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Run on Android
```bash
flutter run
```

### 4. Build release APK
```bash
flutter build apk --release
```
APK output: `build/app/outputs/flutter-apk/app-release.apk`

---

## 📦 Dependencies

```yaml
fl_chart: ^0.68.0          # Pie, Bar, Line charts
google_fonts: ^6.1.0        # Inter font
intl: ^0.18.1               # Date/number formatting
percent_indicator: ^4.2.3   # Circular progress indicator
flutter_svg: ^2.0.9         # SVG assets
```

---

## 📁 Project Structure

```
lib/
├── main.dart                   ← App entry point
├── theme/
│   └── app_theme.dart          ← Colors, shadows, ThemeData
├── widgets/
│   └── common_widgets.dart     ← Reusable UI components
└── screens/
    ├── splash_screen.dart
    ├── login_screen.dart
    ├── home_screen.dart
    ├── scan_receipt_screen.dart
    ├── receipt_results_screen.dart
    ├── expense_history_screen.dart
    ├── analytics_screen.dart
    ├── budget_tracking_screen.dart
    ├── expense_search_screen.dart
    ├── pdf_reports_screen.dart
    ├── notifications_screen.dart
    └── spending_prediction_screen.dart
```

---

## 🧩 Reusable Components (`common_widgets.dart`)

- `PrimaryButton` — full-width CTA button with loading state
- `OutlinedAppButton` — outlined variant
- `AppTextField` — styled input with prefix/suffix icons
- `AppCard` — white card with shadow
- `GradientCard` — blue gradient card
- `ExpenseCard` — row card for expense lists
- `AlertCard` — colored alert/notification card
- `CategoryBadge` — filter chip with selection state
- `AIInsightCard` — gradient AI insights panel
- `AppBottomNav` — custom bottom navigation bar with scan FAB
- `SectionHeader` — title + "see all" link row
- `StatChip` — compact icon + label + value chip

---

## 🔌 Next Steps (Real Integration)

1. **Camera / OCR** — integrate `camera` + `google_mlkit_text_recognition`
2. **Backend** — Firebase / Supabase for auth and data
3. **AI categorization** — OpenAI / Gemini API for receipt parsing
4. **Real PDF generation** — `pdf` package
5. **Push notifications** — Firebase Cloud Messaging
6. **Local storage** — `hive` or `sqflite` for offline support
