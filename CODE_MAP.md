# main.dart - Line-by-Line Feature Map

## 📍 Find Any Feature Quickly

### Import & Entry Point

- **Lines 1-5:** Flutter imports & main()

### Data Model

- **Lines 8-22:** `Homework` class definition
  - id, subject, title, maxScore, isDone

### Root App Widget (Theme State)

- **Lines 25-51:** `MyApp` (StatefulWidget)
  - Line 35: `bool isDarkMode` - BONUS 2 state
  - Line 42: Dark/Light theme switch

### Home Page (Main Screen)

- **Lines 54-290:** `MyHomePage` & `_MyHomePageState`

#### State Variables (Lines 68-77)

- `List<Homework> homeworkList` - Main data
- `List<Homework> filteredList` - Search results
- `String searchQuery` - Current search
- `bool showOnboarding` - First launch flag

#### Methods (Lines 79-145)

- **Line 95:** `filterSearchResults()` - BONUS 4
- **Line 110:** `addHomework()`
- **Line 120:** `deleteHomework()`
- **Line 130:** `toggleHomeworkDone()`
- **Line 140:** `reorderHomework()` - ReorderableListView callback

#### Build Method - UI (Lines 147-290)

- **Line 147-160:** Check if showing onboarding
- **Line 162-175:** AppBar with title + dark mode button (BONUS 2)
- **Line 177-185:** Search TextField (BONUS 4)
- **Line 187-280:** ReorderableListView with Dismissible

#### Empty State (Lines 190-210)

- Shows when no homework or no search results

#### ReorderableListView (Lines 212-280)

- **Line 220:** `Dismissible` with `key: ValueKey(homework.id)`
- **Line 225-240:** Green background (swipe right) - Done
- **Line 241-245:** Red background (swipe left) - Delete
- **Line 247-265:** `onDismissed` callback (BONUS 3)
- **Line 268-300:** `Card` with `ListTile` displaying task
  - Checkbox, subject, description, score, done badge

#### FAB (Lines 415-425)

- **Line 415:** `ScaleTransition` wrapper (BONUS 1)
- **Line 418:** Navigate to `TaskFormScreen`

---

### Onboarding Screen

- **Lines 330-530:** `OnboardingScreen` & `_OnboardingScreenState` (BONUS 5)

#### Page Controller (Lines 345-348)

- PageController for managing PageView

#### Build Method (Lines 365-530)

- **Line 370:** `PageView` with 3 children
- **Line 380-415:** 3 onboarding pages with `buildOnboardingPage()`
- **Line 430-475:** Page indicator dots
- **Line 475-525:** Navigation buttons (Next/Skip/Get Started)

#### buildOnboardingPage Method (Lines 354-362)

- Constructs each page: icon, title, description

---

### Task Form Screen

- **Lines 533-647:** `TaskFormScreen` & `_TaskFormScreenState`

#### State Variables (Lines 548-553)

- `AnimationController _animationController` - For save button animation (BONUS 1)
- `GlobalKey<FormState> _formKey` - Form validation
- TextEditingControllers for 3 fields

#### Init & Dispose (Lines 555-570)

- Initialize AnimationController
- Dispose of resources properly

#### Methods (Lines 572-583)

- `_saveHomework()` - Validate form & trigger animation

#### Build Method - Scaffold (Lines 585-647)

- **Line 585-590:** AppBar with "เพิ่มงานใหม่"
- **Line 593-647:** Form body with ListView

#### Form Fields (Lines 603-635)

1. **Subject Field (Lines 607-620)**
   - Label: "ชื่อวิชา \*"
   - Validation: Not empty

2. **Description Field (Lines 622-645)**
   - Label: "รายละเอียดงาน \*"
   - Multiline (minLines: 3, maxLines: 5)
   - Validation: Not empty AND length ≥ 5

3. **Score Field (Lines 647-665)**
   - Label: "คะแนนเต็ม \*"
   - NumberWithOptions(decimal: true)
   - Validation: Valid number AND > 0

#### Save Button (Lines 680-690)

- **Line 680:** `ScaleTransition` with animation (BONUS 1)
- **Line 685:** `onPressed: _saveHomework`
- **Line 690:** Button text "บันทึกงาน"

---

## 🎯 Find Comments by AI-ASSISTED

Press Ctrl+F and search: `// AI-ASSISTED:`

### All Comment Locations:

1. **Line 4:** Entry point
2. **Line 8:** Data model
3. **Line 25:** Root widget with theme state
4. **Line 35:** isDarkMode variable
5. **Line 42:** Theme switching logic
6. **Line 54:** Home page widget
7. **Line 68:** List state variables
8. **Line 78:** Initialize filtered list
9. **Line 95:** BONUS 4 - Filter function
10. **Line 110:** Add homework method
11. **Line 120:** Delete homework method
12. **Line 130:** Toggle done method
13. **Line 140:** Reorder callback
14. **Line 147-160:** Onboarding check
15. **Line 162:** AppBar
16. **Line 168:** BONUS 2 - Dark mode button
17. **Line 177:** Search bar
18. **Line 187:** Reorderable list
19. **Line 190:** Empty state
20. **Line 220:** BONUS 3 - Dismissible with key
21. **Line 225:** Green background (Done swipe)
22. **Line 241:** Red background (Delete swipe)
23. **Line 247:** BONUS 3 - Dismissible actions
24. **Line 268:** Value key usage
25. **Line 330:** BONUS 5 - Onboarding screen
26. **Line 345:** PageController
27. **Line 370:** BONUS 5 - PageView
28. **Line 354:** Build onboarding page
29. **Line 430:** BONUS 5 - Page indicators
30. **Line 475:** BONUS 5 - Navigation buttons
31. **Line 533:** Task form screen
32. **Line 548:** Animation controller
33. **Line 555:** Init animation
34. **Line 572:** Save homework function
35. **Line 585:** Scaffold AppBar
36. **Line 603:** Subject field validation
37. **Line 622:** Description field validation
38. **Line 647:** Score field validation
39. **Line 680:** BONUS 1 - Scale animation
40. **Line 685:** Save button

---

## 🔍 Search by Feature

### To Find...

**BONUS 1 (Animation):**

- Search: `ScaleTransition`
- Lines: 415, 680

**BONUS 2 (Dark Mode):**

- Search: `isDarkMode`
- Lines: 35, 42, 168

**BONUS 3 (Dismissible):**

- Search: `Dismissible`
- Lines: 220-280

**BONUS 4 (Search):**

- Search: `filterSearchResults`
- Lines: 95-108, 177

**BONUS 5 (Onboarding):**

- Search: `PageView`
- Lines: 370, `OnboardingScreen` class line 330

**Key Usage:**

- Search: `ValueKey`
- Lines: 220, 268

**Validation:**

- Search: `validator:`
- Lines: 605, 630, 655

**ReorderableListView:**

- Search: `onReorder:`
- Lines: 212-280

**Form:**

- Search: `Form(`
- Lines: 596-640

---

## 📊 Statistics

| Component        | Lines     | Count   |
| ---------------- | --------- | ------- |
| Imports & main() | 1-5       | 5       |
| Homework class   | 8-22      | 15      |
| MyApp widget     | 25-51     | 27      |
| MyHomePage class | 54-290    | 237     |
| State methods    | 79-145    | 67      |
| Build method     | 147-290   | 144     |
| OnboardingScreen | 330-530   | 201     |
| TaskFormScreen   | 533-647   | 115     |
| **TOTAL**        | **1-647** | **647** |

---

## 🎨 Design Pattern

```
main.dart Structure:
├── Imports & Entry
├── Models
│   └── Homework
├── Widgets (Root to Leaf)
│   ├── MyApp (Theme State)
│   │   └── MyHomePage (List State)
│   │       ├── Build Home UI
│   │       └── ReorderableListView
│   │           └── Dismissible
│   │               └── ListTile
│   │
│   ├── OnboardingScreen (First Launch)
│   │   └── PageView with 3 pages
│   │
│   └── TaskFormScreen (Form)
│       └── Form with 3 Fields
└── (No separate files - single file implementation)
```

---

## 🚀 Key Navigation

- **To Home UI:** Line 162 (AppBar) → Line 187 (Search) → Line 212 (List)
- **To Onboarding:** Line 147 → Lines 330-530
- **To Form:** Line 418 → Lines 533-647
- **Dark Mode Logic:** Line 42
- **Validation:** Lines 605, 630, 655

---

**Created: January 19, 2026**  
**File: main.dart (647 lines)**  
**Project: UniTask Planner**
