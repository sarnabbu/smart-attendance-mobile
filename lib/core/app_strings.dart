// OWNER: ខី វណ្ណារ៉ុង (Code) • សេង ស៊ីមផា (Bilingual QA)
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
      'createAccount': 'បង្កើតគណនី',
      'tabHome': 'ទំព័រដើម',
      'tabJoin': 'ចូលថ្នាក់',
      'tabDevice': 'ទូរស័ព្ទ',
      'tabProfile': 'គណនី',
      'scanQrTitle': 'ស្កេន QR កត់វត្តមាន',
      'joinClassTitle': 'ចូលថ្នាក់រៀនតាមកូដគ្រូ',
      'inviteCodeHint': 'បញ្ចូលកូដ Invite (ឧ. BBU-9X2K)',
      'joinNow': 'ចូលថ្នាក់រៀន',
      'deviceTitle': 'សុវត្ថិភាពឧបករណ៍ (1-Phone Lock)',
      'bindNow': 'ចងភ្ជាប់ទូរស័ព្ទនេះឥឡូវ',
      'profileTitle': 'ប្រវត្តិរូបនិស្សិត',
      'tempBannerTitle': 'គណនីបណ្ដោះអាសន្ន (មិនទាន់ភ្ជាប់កាត BBU)',
      'linkCardBtn': 'ភ្ជាប់កាតនិស្សិតឥឡូវ',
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
      'createAccount': 'Create Account',
      'tabHome': 'Home',
      'tabJoin': 'Join',
      'tabDevice': 'Device',
      'tabProfile': 'Profile',
      'scanQrTitle': 'Scan QR Check-In',
      'joinClassTitle': 'Join Class via Invite Code',
      'inviteCodeHint': 'Enter Invite Code (e.g. BBU-9X2K)',
      'joinNow': 'Join Class',
      'deviceTitle': 'Device Security (1-Phone Lock)',
      'bindNow': 'Bind This Phone Now',
      'profileTitle': 'Student Profile',
      'tempBannerTitle': 'Temporary Profile (No BBU Card Linked)',
      'linkCardBtn': 'Link Student Card Now',
      'logout': 'Sign Out',
      'serverUrl': 'Configure Backend Server URL',
    },
  };
}
