// OWNER: ខី វណ្ណារ៉ុង (Code) • សេង ស៊ីមផា (Bilingual QA — Verified 18 Dec 2026)
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppStrings {
  static const _langPrefKey = 'smartattend_lang';
  static final ValueNotifier<String> lang = ValueNotifier<String>('km');

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    lang.value = prefs.getString(_langPrefKey) ?? 'km';
  }

  static Future<void> setLang(String code) async {
    lang.value = code;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_langPrefKey, code);
  }

  static String t(String key) => _dict[lang.value]?[key] ?? _dict['km']?[key] ?? key;

  static const Map<String, Map<String, String>> _dict = {
    'km': {
      'appName': 'SmartAttend',
      'studentPortal': 'កម្មវិធីនិស្សិត BBU',
      'loginTitle': 'ចូលគណនីនិស្សិត',
      'loginSub': 'ប្រើលេខកាត (TB00081) លេខទូរស័ព្ទ ឬ Email',
      'identifier': 'លេខកាត / លេខទូរស័ព្ទ / Email',
      'password': 'ពាក្យសម្ងាត់',
      'signIn': 'ចូលប្រព័ន្ធ',
      'noAccount': 'មិនទាន់មានគណនី? ចុះឈ្មោះថ្មី',
      'registerTitle': 'ចុះឈ្មោះនិស្សិតថ្មី',
      'hasCardMode': 'ខ្ញុំមានកាតនិស្សិត BBU',
      'noCardSub': 'បិទប៊ូតុងនេះបើមិនទាន់មានកាត (បង្កើត Profile បណ្ដោះអាសន្ន)',
      'fullName': 'ឈ្មោះពេញ *',
      'phone': 'លេខទូរស័ព្ទ *',
      'major': 'ជំនាញសិក្សា (ឧ. Information Technology) *',
      'faculty': 'មហាវិទ្យាល័យ (Optional)',
      'studentCode': 'លេខកាតនិស្សិត BBU (ឧ. TB00081)',
      'passwordMin8': 'ពាក្យសម្ងាត់ (យ៉ាងតិច ៨ ខ្ទង់) *',
      'createAccount': 'បង្កើតគណនី',
      'tabHome': 'ទំព័រដើម',
      'tabJoin': 'ចូលថ្នាក់',
      'tabDevice': 'ទូរស័ព្ទ',
      'tabProfile': 'គណនី',
      'totalClasses': 'ថ្នាក់សរុប',
      'present': 'មកទាន់',
      'late': 'យឺត',
      'myClasses': 'ថ្នាក់រៀនរបស់ខ្ញុំ',
      'noClassesYet': 'មិនទាន់មានថ្នាក់រៀនទេ។ ចុច Tab «ចូលថ្នាក់» ដើម្បីវាយកូដ BBU-XXXX ពីលោកគ្រូ!',
      'recentHistory': 'ប្រវត្តិវត្តមានថ្មីៗ',
      'noHistoryYet': 'មិនទាន់មានប្រវត្តិស្កេនវត្តមានទេ។ ចុចប៊ូតុង + នៅកណ្ដាលខាងក្រោមដើម្បីស្កេន QR!',
      'teacherLabel': 'គ្រូបង្រៀន៖',
      'scanQrTitle': 'ស្កេន QR កត់វត្តមាន',
      'checkInBtn': 'ផ្ទៀងផ្ទាត់ & កត់ត្រាវត្តមាន (2-Step Check-In)',
      'joinClassTitle': 'ចូលថ្នាក់រៀនតាមកូដគ្រូ',
      'inviteCodeHint': 'បញ្ចូលកូដ Invite (ឧ. BBU-9X2K)',
      'joinNow': 'ចូលថ្នាក់រៀន',
      'deviceTitle': 'សុវត្ថិភាពឧបករណ៍ (1-Phone Lock)',
      'deviceActive': 'បានចងភ្ជាប់ទូរស័ព្ទរួចរាល់ (ACTIVE)',
      'deviceNotBound': 'មិនទាន់បានចងភ្ជាប់ទូរស័ព្ទទេ',
      'deviceResetTip': '💡 បើអ្នកប្ដូរទូរស័ព្ទថ្មី សូមប្រាប់លោកគ្រូដោះសោឧបករណ៍តាម Web Portal (Form 07) រួចចុច «ចងភ្ជាប់ទូរស័ព្ទនេះឥឡូវ» ម្ដងទៀត។',
      'bindNow': 'ចងភ្ជាប់ទូរស័ព្ទនេះឥឡូវ',
      'profileTitle': 'ប្រវត្តិរូបនិស្សិត',
      'tempBannerTitle': 'គណនីបណ្ដោះអាសន្ន (មិនទាន់ភ្ជាប់កាត BBU)',
      'linkCardBtn': 'ភ្ជាប់កាតនិស្សិតឥឡូវ',
      'lblName': 'ឈ្មោះ',
      'lblCard': 'លេខកាត BBU',
      'lblTempCard': 'បណ្ដោះអាសន្ន (គ្មានកាត)',
      'lblPhone': 'លេខទូរស័ព្ទ',
      'lblMajor': 'ជំនាញសិក្សា',
      'lblFaculty': 'មហាវិទ្យាល័យ',
      'logout': 'ចាកចេញពីគណនី',
      'serverUrl': 'កំណត់ URL Server (Backend)',
    },
    'en': {
      'appName': 'SmartAttend',
      'studentPortal': 'BBU Student App',
      'loginTitle': 'Student Sign In',
      'loginSub': 'Use Card UID (TB00081), Phone, or Email',
      'identifier': 'Card UID / Phone / Email',
      'password': 'Password',
      'signIn': 'Sign In',
      'noAccount': 'New student? Create an account',
      'registerTitle': 'Student Registration',
      'hasCardMode': 'I have a BBU Student Card',
      'noCardSub': 'Turn off if you have no card yet (Temporary Profile)',
      'fullName': 'Full Name *',
      'phone': 'Phone Number *',
      'major': 'Major (e.g. Information Technology) *',
      'faculty': 'Faculty (Optional)',
      'studentCode': 'BBU Card UID (e.g. TB00081)',
      'passwordMin8': 'Password (min 8 characters) *',
      'createAccount': 'Create Account',
      'tabHome': 'Home',
      'tabJoin': 'Join',
      'tabDevice': 'Device',
      'tabProfile': 'Profile',
      'totalClasses': 'Classes',
      'present': 'Present',
      'late': 'Late',
      'myClasses': 'My Enrolled Classes',
      'noClassesYet': 'No classes yet. Tap the Join tab to enter your teacher\'s BBU-XXXX invite code!',
      'recentHistory': 'Recent Attendance History',
      'noHistoryYet': 'No attendance records yet. Tap the center + button below to scan QR!',
      'teacherLabel': 'Teacher:',
      'scanQrTitle': 'Scan QR Check-In',
      'checkInBtn': 'Verify & Check-In (2-Step Flow)',
      'joinClassTitle': 'Join Class via Invite Code',
      'inviteCodeHint': 'Enter Invite Code (e.g. BBU-9X2K)',
      'joinNow': 'Join Class',
      'deviceTitle': 'Device Security (1-Phone Lock)',
      'deviceActive': 'Phone Bound & Active (ACTIVE)',
      'deviceNotBound': 'Phone Not Bound Yet',
      'deviceResetTip': '💡 If you switched phones, ask your teacher to reset your device on the Web Portal (Form 07), then tap Bind This Phone Now.',
      'bindNow': 'Bind This Phone Now',
      'profileTitle': 'Student Profile',
      'tempBannerTitle': 'Temporary Profile (No BBU Card Linked)',
      'linkCardBtn': 'Link Student Card Now',
      'lblName': 'Name',
      'lblCard': 'BBU Card UID',
      'lblTempCard': 'Temporary (No Card)',
      'lblPhone': 'Phone',
      'lblMajor': 'Major',
      'lblFaculty': 'Faculty',
      'logout': 'Sign Out',
      'serverUrl': 'Configure Backend Server URL',
    },
  };
}
