// QA Automated Bilingual & Navigation Verification (Week 1 Friday — Simpha Deliverable)
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_attendance_mobile/core/app_strings.dart';
import 'package:smart_attendance_mobile/core/app_theme.dart';
import 'package:smart_attendance_mobile/screens/device_status_screen.dart';
import 'package:smart_attendance_mobile/screens/home_screen.dart';
import 'package:smart_attendance_mobile/screens/join_class_screen.dart';
import 'package:smart_attendance_mobile/screens/main_shell.dart';
import 'package:smart_attendance_mobile/screens/qr_checkin_screen.dart';
import 'package:smart_attendance_mobile/screens/register_screen.dart';

Widget _wrap(Widget child) => MaterialApp(theme: AppTheme.style9OceanBlue, home: child);

void main() {
  testWidgets('All 7 screens switch cleanly to English (EN) with zero overflow', (tester) async {
    tester.view.physicalSize = const Size(375 * 2, 812 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    AppStrings.lang.value = 'en';
    addTearDown(() => AppStrings.lang.value = 'km');

    await tester.pumpWidget(_wrap(const RegisterScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Student Registration'), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(_wrap(const MainShell()));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Join'), findsOneWidget);
    expect(find.text('Device'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(_wrap(const HomeScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('My Enrolled Classes'), findsOneWidget);
    expect(find.text('Recent Attendance History'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(_wrap(const JoinClassScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Join Class via Invite Code'), findsWidgets);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(_wrap(const QrCheckInScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Scan QR Check-In'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.keyboard_alt_outlined));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Verify & Check-In (2-Step Flow)'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(_wrap(const DeviceStatusScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Device Security (1-Phone Lock)'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
