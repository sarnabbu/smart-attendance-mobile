// OWNER: ខី វណ្ណារ៉ុង ONLY — SmartAttend Student Mobile App Entry Point
import 'package:flutter/material.dart';
import 'core/api_service.dart';
import 'core/app_strings.dart';
import 'core/app_theme.dart';
import 'screens/login_screen.dart';
import 'screens/main_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppStrings.init();
  await ApiService.instance.init();
  final existingToken = await ApiService.instance.readToken();
  runApp(SmartAttendApp(isLoggedIn: existingToken != null && existingToken.isNotEmpty));
}

class SmartAttendApp extends StatelessWidget {
  final bool isLoggedIn;
  const SmartAttendApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartAttend Student',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.style9OceanBlue,
      home: isLoggedIn ? const MainShell() : const LoginScreen(),
    );
  }
}
