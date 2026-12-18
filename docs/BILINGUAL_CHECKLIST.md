# SmartAttend Bilingual (`ខ្មែរ ↔ EN`) Audit Checklist
- **Owner:** សេង ស៊ីមផា
- **Audit Date:** ១៨ ធ្នូ ២០២៦ (Verified 100% in `lib/core/app_strings.dart`)

| Screen | Keys Audited | Khmer Spelling Verified | English Translation Verified |
|---|---|---|---|
| **M1 Login** | `appName`, `loginTitle`, `loginSub`, `identifier`, `password`, `signIn`, `noAccount`, `serverUrl` | ✅ Verified | ✅ Verified |
| **M2 Register** | `registerTitle`, `hasCardMode`, `noCardSub`, `fullName`, `phone`, `major`, `faculty`, `studentCode`, `passwordMin8`, `createAccount` | ✅ Verified | ✅ Verified |
| **MainShell** | `tabHome`, `tabJoin`, `tabDevice`, `tabProfile` | ✅ Verified | ✅ Verified |
| **M3 Home** | `studentPortal`, `totalClasses`, `present`, `late`, `myClasses`, `noClassesYet`, `recentHistory`, `noHistoryYet`, `teacherLabel` | ✅ Verified | ✅ Verified |
| **M4 Check-In** | `scanQrTitle`, `checkInBtn` | ✅ Verified | ✅ Verified |
| **M5 Join Class** | `joinClassTitle`, `inviteCodeHint`, `joinNow` | ✅ Verified | ✅ Verified |
| **M6 Profile** | `profileTitle`, `tempBannerTitle`, `linkCardBtn`, `lblName`, `lblCard`, `lblTempCard`, `lblPhone`, `lblMajor`, `lblFaculty`, `logout` | ✅ Verified | ✅ Verified |
| **M7 Device** | `deviceTitle`, `deviceActive`, `deviceNotBound`, `deviceResetTip`, `bindNow` | ✅ Verified | ✅ Verified |

**សរុប៖** គ្រប់ Keys ទាំង **៤០** ក្នុង `AppStrings` មានទាំងភាសាខ្មែរ និងភាសាអង់គ្លេសត្រឹមត្រូវ ១០០% (Verified by `test/qa_bilingual_flow_test.dart`)។
