# UniTask Planner - Design Documentation

## Lab Exam Part 1 (ส่วนที่ 1: การออกแบบ)

---

## 1. แนวคิดและวัตถุประสงค์ (Concept & Purpose)

**ชื่อแอป:** UniTask Planner  
**วัตถุประสงค์:** แอปจัดการงานส่งอาจารย์สำหรับนักศึกษา ที่เน้นการจัดลำดับความสำคัญด้วยมือ (Manual Priority) ด้วยระบบ Drag & Drop และแจ้งเตือนความสำเร็จ

---

## 2. รายละเอียดหน้าจอ (Screen Specifications)

### Screen 1: Onboarding Screen (หน้าแนะนำแอป) - BONUS 5

**ประเภท:** `PageView` with 3 pages  
**หน้าที่:** แสดงเมื่อเปิดแอปครั้งแรก

**องค์ประกอบ:**

- **Page 1:** Icon (📅 schedule) + Title "จัดการเวลา" + Description "จัดการงานส่งอาจารย์ให้เป็นระเบียบและทันเวลา"
- **Page 2:** Icon (📋 list) + Title "จัดลำดับความสำคัญ" + Description "ลากจัดลำดับงานตามความสำคัญของคุณเอง"
- **Page 3:** Icon (🏆 emoji_events) + Title "ทำให้เสร็จ" + Description "ติดตามความสำเร็จและยินดีกับตัวเอง" + Button "เริ่มต้นใช้งาน"

**Navigation:**

- ปุ่ม "ถัดไป" เลื่อนไปหน้าถัดไป
- ปุ่ม "ข้ามไป" ทุกหน้า ข้ามไปหน้า Home
- ปุ่ม "เริ่มต้นใช้งาน" หน้าที่ 3 นำไปยัง Home Screen
- Indicator dots แสดงตำแหน่งปัจจุบัน

---

### Screen 2: Home Screen (หน้าหลัก)

**หน้าที่:** แสดงรายการงาน, ค้นหา, จัดลำดับ, ลบ/แก้ไขสถานะ

**Components:**

#### AppBar

- **Title:** "UniTask Planner"
- **Action Icon:** 🌙 Dark Mode Toggle (BONUS 2)
  - ไอคอนพระจันทร์ (Dark Mode) / ☀️ (Light Mode)
  - กดเพื่อสลับ Theme

#### Search Bar (BONUS 4)

- **Type:** `TextField`
- **Functionality:** Filter รายการตามชื่อวิชาหรือรายละเอียด
- **Position:** ด้านบนสุดของ Body

#### Body - ReorderableListView

- **Type:** `ReorderableListView`
- **Items:** `Card` ที่เป็น `Dismissible`
- **Feature:** ลากจัดลำดับงานได้อิสระ

#### Card/ListTile Design

```
┌─────────────────────────────────────────────┐
│ ☑ วิชา: แคลคูลัส                   20 คะแนน  │
│    รายละเอียด: ส่งรายงาน...       ✓ เสร็จแล้ว │
└─────────────────────────────────────────────┘
```

- **Leading:** Checkbox (toggle isDone)
- **Title:** Subject (with strikethrough if done)
- **Subtitle:** Description
- **Trailing:** Score + Done Badge

#### Dismissible Actions (BONUS 3)

- **Swipe Right → Left:** 🗑️ Delete (สีแดง)
- **Swipe Left → Right:** ✓ Mark as Done (สีเขียว)

#### Floating Action Button (BONUS 1)

- **Icon:** ➕ Plus
- **Position:** Bottom Right
- **Animation:** `ScaleTransition` effect
- **Action:** Navigate to Task Form Screen

---

### Screen 3: Task Form Screen (หน้าเพิ่มงานใหม่)

**หน้าที่:** กรอกข้อมูลงานใหม่

**Components:**

- **AppBar Title:** "เพิ่มงานใหม่"

#### Form Fields (3 fields required):

**1. Subject Name Field**

```dart
TextFormField(
  label: "ชื่อวิชา *",
  hint: "เช่น แคลคูลัส, ฟิสิกส์",
  validation: ต้องไม่เว้นว่าง
)
```

**2. Description Field**

```dart
TextFormField(
  label: "รายละเอียดงาน *",
  hint: "เช่น ส่งรายงาน, ทำแบบฝึกหัด",
  minLines: 3,
  maxLines: 5,
  validation: ต้องยาวกว่า 5 ตัวอักษร
)
```

**3. Max Score Field**

```dart
TextFormField(
  label: "คะแนนเต็ม *",
  hint: "เช่น 10, 20, 50",
  keyboardType: NumberWithOptions(decimal: true),
  validation: ต้องเป็นตัวเลขและมากกว่า 0
)
```

#### Save Button

- **Type:** `ElevatedButton`
- **Text:** "บันทึกงาน"
- **Animation:** `ScaleTransition` (BONUS 1)
- **Action:** บันทึกและกลับไปหน้า Home

---

## 3. ระบบและ Logic (System & Logic)

### 3.1 การใช้ Key (Key Usage) - ตอบข้อ 1.3

**ประเภท:** `ValueKey<String>` (ใช้ Homework.id)

**ตำแหน่งใช้:**

```dart
Dismissible(
  key: ValueKey(homework.id),  // ← ใช้ ValueKey
  child: ListTile(
    key: ValueKey(homework.id),  // ← ใช้ที่ ListTile ด้วย
    ...
  )
)
```

**เพราะอะไร:**

1. **Identity:** เมื่อ ReorderableListView สลับตำแหน่ง ต้องรู้ว่า Card ไหนคือ object ไหน
2. **State Preservation:** ถ้าไม่ใช้ Key ที่ระบุตัวตน:
   - Checkbox state อาจสับสน ชี้ผิดข้อมูล
   - สี/Visual state ไม่ติดตามข้อมูล
   - Dismissible ลบข้อมูลผิด
3. **Flutter Widget Tree:** Element Tree ใช้ Key เพื่อจับคู่ Widget กับ Element ของมัน

### 3.2 Dismissible - Two Direction Swipe (BONUS 3)

**Background (Right):** Swipe RIGHT → LEFT ลบ (สีแดง)

```dart
Dismissible(
  direction: DismissDirection.startToEnd,
  background: Container(color: Colors.green, ...),
  onDismissed: (direction) {
    if (direction == DismissDirection.startToEnd) {
      toggleHomeworkDone(id);  // Mark as Done
    }
  }
)
```

**SecondaryBackground (Left):** Swipe LEFT → RIGHT ลบ (สีแดง)

```dart
secondaryBackground: Container(color: Colors.red, ...),
onDismissed: (direction) {
  if (direction == DismissDirection.endToStart) {
    deleteHomework(id);  // Delete
  }
}
```

### 3.3 Validation Logic (Form Validation)

| Field           | Validation                       | Error Message                      |
| --------------- | -------------------------------- | ---------------------------------- |
| **Subject**     | `value.isEmpty`                  | "กรุณาระบุชื่อวิชา"                |
| **Description** | `value.length < 5`               | "รายละเอียดต้องยาวกว่า 5 ตัวอักษร" |
| **Score**       | `double.tryParse(value) == null` | "คะแนนต้องเป็นตัวเลข"              |
| **Score**       | `score <= 0`                     | "คะแนนต้องมากกว่า 0"               |

### 3.4 ReorderableListView - Reorder Logic

```dart
void reorderHomework(int oldIndex, int newIndex) {
  if (newIndex > oldIndex) newIndex -= 1;
  final item = homeworkList.removeAt(oldIndex);
  homeworkList.insert(newIndex, item);
}
```

### 3.5 Search Filter Logic (BONUS 4)

```dart
void filterSearchResults(String query) {
  if (query.isEmpty) {
    filteredList = homeworkList;
  } else {
    filteredList = homeworkList
        .where((hw) =>
            hw.subject.toLowerCase().contains(query.toLowerCase()) ||
            hw.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}
```

### 3.6 Dark Mode Toggle (BONUS 2)

```dart
bool isDarkMode = false;

// In MaterialApp
theme: isDarkMode
    ? ThemeData.dark(useMaterial3: true)
    : ThemeData.light(useMaterial3: true)

// Toggle in AppBar
IconButton(
  icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
  onPressed: () => setState(() => isDarkMode = !isDarkMode)
)
```

### 3.7 Animation (BONUS 1)

**ScaleTransition** ที่ปุ่ม Save:

```dart
ScaleTransition(
  scale: Tween<double>(begin: 1.0, end: 0.95).animate(_animationController),
  child: ElevatedButton(onPressed: _saveHomework, ...)
)
```

---

## 4. Data Model

```dart
class Homework {
  final String id;              // Unique identifier
  final String subject;         // วิชา
  final String title;           // รายละเอียด
  final double maxScore;        // คะแนนเต็ม
  bool isDone;                  // สถานะเสร็จ

  Homework({
    required this.id,
    required this.subject,
    required this.title,
    required this.maxScore,
    this.isDone = false,
  });
}
```

---

## 5. Navigation Flow

```
Onboarding Screen (PageView 3 pages)
        ↓
        ↓ (Get Started / Skip)
        ↓
Home Screen (ReorderableListView)
    ↓           ↓
    ↓ (FAB) Task Form Screen
    ↓           ↓
    ← ← ← ← ← ← ← (Save Homework)
```

---

## 6. Checklist - คะแนน 70 เต็ม

| ข้อ            | รายละเอียด                     | คะแนน  | Status |
| -------------- | ------------------------------ | ------ | ------ |
| 1.1            | Design 3 Screens (วาด Diagram) | 10     | ✓      |
| 1.2            | Explain Key Usage & Validation | 10     | ✓      |
| **Part 1 รวม** |                                | **20** | ✓      |
| 2.1            | Create Project & Implement UI  | 25     | ✓      |
| **Part 2 รวม** |                                | **25** | ✓      |
| B1             | Animation (ScaleTransition)    | 5      | ✓      |
| B2             | Dark Mode Toggle               | 5      | ✓      |
| B3             | Dismissible (2 directions)     | 5      | ✓      |
| B4             | Search Filter Function         | 5      | ✓      |
| B5             | Onboarding Screen (PageView)   | 5      | ✓      |
| **Bonus รวม**  |                                | **25** | ✓      |
| **Total**      |                                | **70** | ✓      |

---

## 7. Implementation Notes

- ✓ ใช้ `setState` สำหรับ State Management
- ✓ เพิ่ม Comment `// AI-ASSISTED: ...` ทุกจุดหลัก
- ✓ ใช้ Material Design 3 (`useMaterial3: true`)
- ✓ Support Thai Language
- ✓ Empty State UI (ไม่มีงาน/ไม่พบผล)
- ✓ SnackBar notification (ลบ/ทำเสร็จ)

---

**Document Created:** January 19, 2026  
**Exam Code:** Lab_Exam_UniTask_Planner  
**Total Score Expected:** 70/70
