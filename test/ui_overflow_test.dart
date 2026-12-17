import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_attendance_mobile/core/app_strings.dart';
import 'package:smart_attendance_mobile/core/app_theme.dart';
import 'package:smart_attendance_mobile/screens/device_status_screen.dart';
import 'package:smart_attendance_mobile/screens/home_screen.dart';
import 'package:smart_attendance_mobile/screens/join_class_screen.dart';
import 'package:smart_attendance_mobile/screens/login_screen.dart';
import 'package:smart_attendance_mobile/screens/main_shell.dart';
import 'package:smart_attendance_mobile/screens/profile_card_screen.dart';
import 'package:smart_attendance_mobile/screens/qr_checkin_screen.dart';
import 'package:smart_attendance_mobile/screens/register_screen.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: AppTheme.style9OceanBlue,
    home: child,
  );
}

void main() {
  Future<void> pumpPhone(WidgetTester tester, Widget screen) async {
    tester.view.physicalSize = const Size(375 * 2, 812 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_wrap(screen));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);
  }

  testWidgets('M1 LoginScreen renders with zero overflow in KM and EN', (tester) async {
    AppStrings.lang.value = 'km';
    await pumpPhone(tester, const LoginScreen());
    expect(find.text('SmartAttend'), findsOneWidget);
    expect(find.text('ចូលប្រព័ន្ធ'), findsOneWidget);

    await tester.tap(find.text('EN'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Sign In'), findsOneWidget);
    expect(tester.takeException(), isNull);
    AppStrings.lang.value = 'km';
  });

  testWidgets('M2 RegisterScreen renders Temporary & BBU Card modes with zero overflow', (tester) async {
    await pumpPhone(tester, const RegisterScreen());
    expect(find.text('ចុះឈ្មោះនិស្សិតថ្មី'), findsOneWidget);
    await tester.tap(find.byType(Switch));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.textContaining('Auto-Fill'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('MainShell (+) FAB + M3 Home, M4 QR, M5 Join, M6 Profile, M7 Device render with zero overflow', (tester) async {
    await pumpPhone(tester, const MainShell());
    expect(find.byIcon(Icons.add), findsOneWidget);

    await pumpPhone(tester, const HomeScreen());
    await pumpPhone(tester, const JoinClassScreen());
    await pumpPhone(tester, const QrCheckInScreen());
    await pumpPhone(tester, const ProfileCardScreen());
    await pumpPhone(tester, const DeviceStatusScreen());
  });
}
