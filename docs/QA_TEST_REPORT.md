# SmartAttend Mobile App — Sprint 1 QA Test Report (v0.1)
- **Owner:** សេង ស៊ីមផា (Mobile QA Tester & Documentation)
- **Sprint Date:** ថ្ងៃសុក្រ ទី ១៨ ធ្នូ ២០២៦ (Week 1 Friday)
- **App Version:** `v0.1.0+1` (Style 9 Ocean Blue & Sky Cyan • Logo #12)
- **Backend Compatibility:** `smart-attendance-backend` (`commit aab03b7`, 63/63 Tests Passed)

---

## ១. លទ្ធផលតេស្តស្វ័យប្រវត្តិ (Automated Flutter QA — 375×812 Compact Phone)

| # | Screen | Test Case | Khmer (`km`) | English (`en`) | Overflow Check | Status |
|---|---|---|---|---|---|---|
| 1 | **M1 Login** | បង្ហាញ Logo #12, Input Email/Phone/Card UID, ប៊ូតុង Server URL & `ខ្មែរ/EN` | Pass | Pass | 0 Overflow | ✅ PASS |
| 2 | **M2 Register** | បង្កើត Profile បណ្ដោះអាសន្នគ្មានកាត (`studentCode = null`) | Pass | Pass | 0 Overflow | ✅ PASS |
| 3 | **M2 Register** | បើក Switch មានកាត BBU → បង្ហាញប្រអប់ Offline OCR Auto-Fill | Pass | Pass | 0 Overflow | ✅ PASS |
| 4 | **MainShell** | Bottom Navigation 4 Tabs + ប៊ូតុងសញ្ញាបូក `+` កណ្ដាលស្កេន QR | Pass | Pass | 0 Overflow | ✅ PASS |
| 5 | **M3 Home** | Stat Card (`Classes`, `Present`, `Late`) + Enrolled Classes + History | Pass | Pass | 0 Overflow | ✅ PASS |
| 6 | **M4 Check-In** | លំហូរ ២ ជំហាន `/api/qr/verify` → `/api/attendance/check-in` | Pass | Pass | 0 Overflow | ✅ PASS |
| 7 | **M5 Join Class** | ប្រអប់វាយកូដ `BBU-XXXX` (Auto Uppercase) | Pass | Pass | 0 Overflow | ✅ PASS |
| 8 | **M6 Profile** | ព័ត៌មានសិស្ស + Banner ភ្ជាប់កាតតាមក្រោយ (`PUT /api/users/me/card`) | Pass | Pass | 0 Overflow | ✅ PASS |
| 9 | **M7 Device** | បង្ហាញ Local Device UUID + ប៊ូតុង `Bind This Phone Now` | Pass | Pass | 0 Overflow | ✅ PASS |

---

## ២. កំហុសដែលបានរកឃើញ និងជួសជុលរួចក្នុងសប្ដាហ៍ទី ១
1. **BUG-M01 (Fixed in `1162bb6`):** `RenderFlex overflow` 102px លើ Stat Cards ក្នុង `home_screen.dart` និង 81px លើ Bottom Bar ក្នុង `main_shell.dart` ពេលបើកលើទូរស័ព្ទអេក្រង់តូច (`375px`) → កែដោយប្រើ `Expanded` + `TextOverflow.ellipsis`។
2. **BUG-M02 (Fixed in Sprint 1 Friday):** អក្សរខ្មែរមួយចំនួនលើ `M3`, `M4`, `M6`, `M7` មិនទាន់ប្ដូរទៅអង់គ្លេសពេលចុច `EN` → បានបំពេញគ្រប់ Key ក្នុង `lib/core/app_strings.dart` និងផ្ទៀងផ្ទាត់ ១០០%។

---

## ៣. ផែនការតេស្តសប្ដាហ៍ទី ២ (ព្រហ ២៤ – សុក្រ ២៥ ធ្នូ ២០២៦ — APK v0.2)
- [ ] តេស្ត Live Camera QR (`mobile_scanner`) ស្កេនផ្ទាល់ពីអេក្រង់ Web Projector របស់ម៉េងទី
- [ ] តេស្ត Real GPS Geofence (`geolocator`) ជាមួយបន្ទប់ `TEST-HOME` របស់ភិរ៉ាក់នាន់
- [ ] តេស្ត Live Camera OCR (`google_mlkit_text_recognition`) ថតកាតនិស្សិត BBU ពិត
