# 📤 Push to GitHub - Manual Instructions

**เนื่องจาก Git ยังไม่ได้ติดตั้งบนระบบนี้ ให้ปฏิบัติตามขั้นตอนต่อไปนี้:**

---

## **ขั้นตอน 1: ติดตั้ง Git**

ดาวน์โหลดจาก: https://git-scm.com/download/win

เลือก "Standalone Installer" และติดตั้ง

---

## **ขั้นตอน 2: เปิด PowerShell ใหม่ หลังจากติดตั้ง Git**

```powershell
cd "c:\homework\3_2\Flutter\lab_exam\lab_exam"
```

---

## **ขั้นตอน 3: ตั้งค่า Git Config**

```powershell
git config --global user.name "tawannatadee"
git config --global user.email "6611130078@mut.ac.th"
```

---

## **ขั้นตอน 4: Initialize Repository (ถ้ายังไม่มี .git)**

```powershell
git init
```

---

## **ขั้นตอน 5: Add All Files**

```powershell
git add .
```

---

## **ขั้นตอน 6: Commit Changes**

```powershell
git commit -m "Initial commit: UniTask Planner Flutter App - Lab Exam"
```

---

## **ขั้นตอน 7: Add Remote Repository**

```powershell
git remote add origin https://github.com/tawannatadee/lab_exam.git
```

---

## **ขั้นตอน 8: Push to GitHub**

```powershell
git branch -M main
git push -u origin main
```

**เมื่อได้รับ prompt ให้ใส่:**

- **Username:** tawannatadee
- **Password/Token:** 1149900784364 (หรือ Personal Access Token ของ GitHub)

---

## **✅ Complete!**

โค้ดของคุณจะปรากฏใน GitHub:
https://github.com/tawannatadee/lab_exam

---

## **📝 สิ่งที่จะ Push:**

✅ lib/main.dart
✅ lib/models/homework.dart
✅ lib/services/homework_service.dart
✅ lib/services/statistics_service.dart
✅ lib/screens/home_screen.dart
✅ lib/screens/onboarding_screen.dart
✅ lib/screens/task_form_screen.dart
✅ lib/screens/edit_task_screen.dart
✅ lib/screens/statistics_screen.dart
✅ pubspec.yaml
✅ เอกสารอื่นๆ

---

**หมายเหตุ:** หากใช้ GitHub Desktop แทน PowerShell จะง่ายกว่า!
