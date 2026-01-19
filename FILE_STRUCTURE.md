# 📁 UniTask Planner - File Structure Guide

## ✅ แยกไฟล์เสร็จสมบูรณ์ (6 ไฟล์)

```
lib/
├── main.dart (84 lines)
│   └── Root app & Theme management
│
├── models/
│   └── homework.dart (13 lines)
│       └── Data model: Homework class
│
├── services/
│   └── homework_service.dart (56 lines)
│       └── Business logic: Add, delete, filter, reorder
│
└── screens/
    ├── home_screen.dart (180 lines)
    │   └── Main home screen with ReorderableListView
    │
    ├── onboarding_screen.dart (140 lines)
    │   └── Onboarding with PageView (3 pages)
    │
    └── task_form_screen.dart (120 lines)
        └── Form screen for adding new tasks
```

**Total Lines:** 84 + 13 + 56 + 180 + 140 + 120 = **593 lines** (ลดลงจาก 652)

---

## 📋 ไฟล์ละเอียด

### 1️⃣ **lib/main.dart** (84 lines)

**หน้าที่:** Root app & Theme management  
**Classes:**

- `MyApp` - Main app widget with theme state
- `_MyAppState` - Theme state (isDarkMode toggle)
- `MyHomePage` - Navigation wrapper
- `_MyHomePageState` - Show onboarding or home

**Imports:**

```dart
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'services/homework_service.dart';
```

---

### 2️⃣ **lib/models/homework.dart** (13 lines)

**หน้าที่:** Data model  
**Class:**

- `Homework` - Task data with id, subject, title, maxScore, isDone

---

### 3️⃣ **lib/services/homework_service.dart** (56 lines)

**หน้าที่:** Business logic  
**Methods:**

- `filterSearchResults(query)` - BONUS 4: Search filter
- `addHomework(homework)` - Add task
- `deleteHomework(id)` - Delete task
- `toggleHomeworkDone(id)` - Mark complete
- `reorderHomework(oldIndex, newIndex)` - Drag-drop reorder
- `getFilteredList()` - Get filtered tasks
- `isEmpty()` - Check if empty

---

### 4️⃣ **lib/screens/home_screen.dart** (180 lines)

**หน้าที่:** Main home screen  
**Features:**

- AppBar with dark mode toggle (BONUS 2)
- Search TextField (BONUS 4)
- ReorderableListView with Dismissible (BONUS 3)
- Checkbox toggle
- FAB with animation (BONUS 1)

---

### 5️⃣ **lib/screens/onboarding_screen.dart** (140 lines)

**หน้าที่:** Onboarding screen  
**Features:**

- PageView with 3 pages (BONUS 5)
- Page indicator dots
- Navigation buttons (Next, Skip, Get Started)

---

### 6️⃣ **lib/screens/task_form_screen.dart** (120 lines)

**หน้าที่:** Task form  
**Features:**

- 3 TextFormField (Subject, Description, Score)
- Validation (5 rules)
- Animation on save (BONUS 1)

---

## 🎯 Benefits of Modular Structure

✅ **Easy to Maintain** - Each file has single responsibility  
✅ **Easy to Test** - Can test services independently  
✅ **Easy to Extend** - Add new screens/models easily  
✅ **Clean Code** - No massive 650-line file  
✅ **Better Organization** - Related code grouped together  
✅ **Reusable** - Services can be used across screens

---

## 🔄 Data Flow

```
MyApp (Theme State)
  ↓
MyHomePage (Navigation Wrapper)
  ├─ OnboardingScreen (First launch)
  │   └─ onComplete() → Show HomeScreen
  │
  └─ HomeScreen (Main)
      ├─ HomeworkService (Business logic)
      │   ├─ Add homework
      │   ├─ Delete homework
      │   ├─ Filter search
      │   └─ Reorder tasks
      │
      └─ TaskFormScreen (Add task)
          └─ Return Homework object → Add to list
```

---

## 📦 Import Examples

**In HomeScreen:**

```dart
import '../models/homework.dart';
import '../services/homework_service.dart';
import 'task_form_screen.dart';
```

**In TaskFormScreen:**

```dart
import '../models/homework.dart';
```

**In HomeworkService:**

```dart
import '../models/homework.dart';
```

---

## ✅ All Features Still Intact

| Feature               | File                                | Status |
| --------------------- | ----------------------------------- | ------ |
| Onboarding (BONUS 5)  | screens/onboarding_screen.dart      | ✅     |
| Home Screen           | screens/home_screen.dart            | ✅     |
| Task Form             | screens/task_form_screen.dart       | ✅     |
| Animation (BONUS 1)   | screens/\*                          | ✅     |
| Dark Mode (BONUS 2)   | main.dart, screens/home_screen.dart | ✅     |
| Dismissible (BONUS 3) | screens/home_screen.dart            | ✅     |
| Search (BONUS 4)      | services/homework_service.dart      | ✅     |
| Form Validation       | screens/task_form_screen.dart       | ✅     |
| ReorderableListView   | screens/home_screen.dart            | ✅     |

---

## 🚀 Running the App

```bash
cd c:\homework\3_2\Flutter\lab_exam\lab_exam
flutter pub get
flutter run
```

No changes needed to functionality - everything works the same!

---

**Structure:** ✅ Clean & Modular  
**Functionality:** ✅ 100% Intact  
**Code Quality:** ✅ Improved  
**Lines:** ✅ 593 (vs 652 before)
