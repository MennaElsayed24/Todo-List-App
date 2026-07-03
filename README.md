# 📱 Taskify — Flutter To-Do List App

A beautiful, feature-rich To-Do List application built with Flutter, inspired by the Productivo design aesthetic (purple/blue gradient theme).

---

## ✨ Features

- **Add, Edit & Delete Tasks** — Full CRUD for task management
- **Mark Complete / Pending** — Animated toggle with visual feedback
- **Priority Levels** — High 🔴 / Medium 🟡 / Low 🟢
- **Categories** — Personal 🏠, Work 💼, Health 💪, Shopping 🛒, Other 📌
- **Due Dates** — Calendar date picker with overdue highlighting
- **Search** — Real-time task filtering by title/description
- **Filter Tabs** — All / Active / Done
- **Statistics Screen** — Progress ring, priority/category breakdown
- **Notifications Screen** — Overdue, due today & high priority alerts
- **Motivational Quote API** — Fetches quotes from ZenQuotes API
- **Local Storage** — Tasks persist using `shared_preferences`
- **Animated Splash Screen**
- **Swipe to Delete** — Dismissible cards with confirmation

---

## 🏗️ Project Structure

```
lib/
├── main.dart                    # App entry point + Provider setup
├── models/
│   ├── task_model.dart          # Task data model + JSON serialization
│   └── quote_model.dart         # Quote model for API response
├── providers/
│   └── task_provider.dart       # State management (ChangeNotifier)
├── screens/
│   ├── splash_screen.dart       # Animated splash screen
│   ├── home_screen.dart         # Main task list (ListView)
│   ├── add_edit_task_screen.dart# Form screen to add/edit tasks
│   ├── stats_screen.dart        # Statistics + API quote
│   └── notifications_screen.dart# Overdue & urgent tasks
├── services/
│   ├── task_service.dart        # Local storage logic
│   └── api_service.dart         # HTTP call to ZenQuotes API
├── widgets/
│   ├── task_card.dart           # Reusable task list item
│   ├── stats_card.dart          # Small stat summary widget
│   └── filter_chip_row.dart     # All/Active/Done filter tabs
└── utils/
    └── app_theme.dart           # Colors, gradients, ThemeData
```

---

## 📋 Requirements Checklist

| Requirement           | Implementation                                      |
|-----------------------|-----------------------------------------------------|
| ✅ Multiple Screens   | Splash, Home, Add/Edit, Stats, Notifications (5 screens) |
| ✅ ListView           | `SliverList` in HomeScreen with animated TaskCards  |
| ✅ User Input (Form)  | Full form in AddEditTaskScreen with validation       |
| ✅ StatefulWidget     | HomeScreen, AddEditTaskScreen, StatsScreen, SplashScreen |
| ✅ Organized Code     | Models / Screens / Widgets / Services / Providers   |
| ✅ API + JSON         | ZenQuotes REST API → `Quote.fromJson()` parsing     |

---

## 🔌 API Integration

**Endpoint:** `GET https://zenquotes.io/api/random`

**Response Example:**
```json
[{"q": "Stay focused.", "a": "Tim Ferriss"}]
```

Handled gracefully with fallback quotes if the network is unavailable.

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK ≥ 3.0.0
- Android Studio / VS Code
- Android Emulator or Physical Device

### Installation

```bash
# 1. Open the project in Android Studio
cd todo_app

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

### Add Internet Permission (Already Included)
The `android/app/src/main/AndroidManifest.xml` includes:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

---

## 📦 Dependencies

```yaml
http: ^1.1.0               # API calls
shared_preferences: ^2.2.2 # Local task storage
intl: ^0.18.1              # Date formatting
uuid: ^4.2.1               # Unique task IDs
provider: ^6.1.1           # State management
google_fonts: ^6.1.0       # Typography
flutter_animate: ^4.3.0    # Animations
```

---

## 🎨 Design System

| Token          | Value                  |
|----------------|------------------------|
| Primary Purple | `#7C5CBF`              |
| Light Purple   | `#9B7DD4`              |
| Accent Blue    | `#6EC6F5`              |
| Success Green  | `#4CAF82`              |
| Warning Amber  | `#FFB74D`              |
| Error Red      | `#E57373`              |
| Background     | `#F4F0FF`              |
| Text Dark      | `#2D1F4E`              |

---

## 🖥️ Screen Tour

1. **Splash Screen** — Animated logo + loading indicator
2. **Home Screen** — Greeting, search bar, stats row, filter chips, task list
3. **Add Task Screen** — Title, description, priority, category, due date
4. **Edit Task Screen** — Same form pre-filled with task data
5. **Statistics Screen** — Progress ring, motivational quote (from API), charts
6. **Notifications Screen** — Overdue / due today / high priority alerts

---

## 💡 Key Flutter Concepts Used

- `StatefulWidget` with `setState()` and `AnimationController`
- `ChangeNotifier` + `Provider` for shared state
- `SliverList` / `CustomScrollView` for smooth ListView
- `Dismissible` for swipe-to-delete
- `PageRouteBuilder` for custom transitions
- `SharedPreferences` for JSON persistence
- `http` package for REST API calls
- `Form` + `TextFormField` + `GlobalKey<FormState>` for input validation
