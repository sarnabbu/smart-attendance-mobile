# SmartAttend Mobile App — Sprint 2 QA Test Report & E2E Checklist (v0.2.0)
- **Owner:** សេង ស៊ីមផា (Mobile QA Tester & Documentation)
- **Sprint Date:** ថ្ងៃព្រហស្បតិ៍–សុក្រ ទី ២៤–២៥ ធ្នូ ២០២៦ (Week 2 Final QA)
- **App Version:** `v0.2.0+2` (Style 9 Ocean Blue • Logo #12 • Live Camera QR + Real GPS + Offline ML Kit OCR)
- **System Alignment:**
  - Backend: `smart-attendance-backend` (`commit aab03b7` — 63/63 JUnit 5 Tests Passed)
  - Web App: `smart-attendance-web` (`commit ef204c1` — PR #1, #2, #3 Merged • 0 Build Errors)
  - Mobile App: `smart-attendance-mobile` (`commit d3a97bb` — `flutter analyze`: 0 issues)

---

## ១. លទ្ធផលតេស្តស្វ័យប្រវត្តិ v0.2.0 (Automated Flutter QA — 375×812 Compact Phone)

| # | Screen | Test Case (Sprint 1 + Sprint 2) | KM | EN | Overflow | Status |
|---|---|---|---|---|---|---|
| 1 | **M1 Login** | Login តាម Phone / Card UID (`TB00081`) / Email + Server URL Dialog + `ខ្មែរ/EN` | Pass | Pass | 0 | ✅ PASS |
| 2 | **M2 Register** | បង្កើត Profile បណ្ដោះអាសន្នគ្មានកាត (`studentCode = null`) | Pass | Pass | 0 | ✅ PASS |
| 3 | **M2 Register** | បើក Switch កាត BBU → បង្ហាញប៊ូតុង **«ថតកាត BBU» (Camera OCR)** & **«រើសរូបកាត» (Gallery OCR)** | Pass | Pass | 0 | ✅ PASS |
| 4 | **MainShell** | Bottom Navigation 4 Tabs + ប៊ូតុងសញ្ញាបូក `+` កណ្ដាលស្កេន QR | Pass | Pass | 0 | ✅ PASS |
| 5 | **M3 Home** | Stat Card (`Classes`, `Present`, `Late`) + Enrolled Classes + History | Pass | Pass | 0 | ✅ PASS |
| 6 | **M4 Check-In** | Live Camera QR (`mobile_scanner`) + Real GPS Status Bar (`geolocator`) + Flash + Manual Mode | Pass | Pass | 0 | ✅ PASS |
| 7 | **M5 Join Class** | ចូលថ្នាក់តាមកូដ `BBU-XXXX` (Auto Uppercase) | Pass | Pass | 0 | ✅ PASS |
| 8 | **M6 Profile** | Banner ភ្ជាប់កាតតាមក្រោយ + ប៊ូតុង **«ស្កេនកាត OCR»** (`PUT /api/users/me/card`, មិនដាច់ JWT) | Pass | Pass | 0 | ✅ PASS |
| 9 | **M7 Device** | បង្ហាញ Local Device UUID + `Bind This Phone Now` (1-Student-1-Device) | Pass | Pass | 0 | ✅ PASS |

---

## ២. បញ្ជីតេស្តជុំគ្នា ៤ នាក់ E2E Rehearsal (ចន្ទ ២៨ – ព្រហ ៣១ ធ្នូ ២០២៦)

| ជំហាន | អ្នកអនុវត្ត | សកម្មភាពតេស្តផ្ទាល់ (Backend + Web + Mobile) | លទ្ធផលរំពឹងទុក | ស្ថានភាព |
|---|---|---|---|---|
| **E2E-01** | **ភិរ៉ាក់នាន់** (Web Admin) | Login Admin → Form 11 បង្កើតបន្ទប់ `TEST-HOME` (Radius 200m) + Form 09 បង្កើតគ្រូ ១ | បន្ទប់ & គ្រូរក្សាទុកក្នុង PostgreSQL ជោគជ័យ | [ ] ត្រៀមតេស្ត ២៨ ធ្នូ |
| **E2E-02** | **ម៉េងទី** (Web Teacher) | Login គ្រូ → Form 04 បង្កើតថ្នាក់ `CS-301` → ទទួលបានកូដ `BBU-XXXX` | ថ្នាក់ថ្មី + Invite Code បង្ហាញលើ Form 03 | [ ] ត្រៀមតេស្ត ២៨ ធ្នូ |
| **E2E-03** | **វណ្ណារ៉ុង & ស៊ីមផា** (Mobile) | M2 ចុះឈ្មោះសិស្សបណ្ដោះអាសន្ន → Auto Bind Device (M7) → M5 វាយកូដ `BBU-XXXX` | សិស្សចូលថ្នាក់ `CS-301` ជោគជ័យ | [ ] ត្រៀមតេស្ត ២៨ ធ្នូ |
| **E2E-04** | **ម៉េងទី** (Web) → **វណ្ណារ៉ុង** (Mobile) | គ្រូបើក Form 05 Projector QR → សិស្សចុច `+` ស្កេន QR ផ្ទាល់ពីអេក្រង់ | Mobile ចេញ `✅ PRESENT` + ឈ្មោះលោតចូល Live Roster ក្នុង 3s! | [ ] ត្រៀមតេស្ត ២៨ ធ្នូ |
| **E2E-05** | **វណ្ណារ៉ុង** (Mobile) | សាកស្កេន QR ដដែលម្ដងទៀត (Anti-Replay Test) | Backend បដិសេធ `409 Conflict` ភ្លាមៗ! | [ ] ត្រៀមតេស្ត ២៨ ធ្នូ |
| **E2E-06** | **ស៊ីមផា** (Mobile M6) | ភ្ជាប់កាត BBU (`PUT /api/users/me/card`) រួច Refresh Home | លេខកាតអាប់ដេតដោយគ្មាន Error `401`! | [ ] ត្រៀមតេស្ត ២៨ ធ្នូ |
| **E2E-07** | **ម៉េងទី** (T6) → **ភិរ៉ាក់នាន់** (A5) | គ្រូ Reset Device សិស្សលើ Form 07 → Admin ឆែក Form 12 Audit Logs | ឃើញ Log `DEVICE_RESET` ពិតប្រាកដក្នុង `audit_logs`! | [ ] ត្រៀមតេស្ត ២៨ ធ្នូ |
