// Sprint 2 QA Automated Verification: Live Camera QR UI + Offline ML Kit OCR UI (Seng Simpha)
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_attendance_mobile/core/app_strings.dart';
import 'package:smart_attendance_mobile/core/app_theme.dart';
import 'package:smart_attendance_mobile/screens/qr_checkin_screen.dart';
import 'package:smart_attendance_mobile/screens/register_screen.dart';

Widget _wrap(Widget child) => MaterialApp(theme: AppTheme.style9OceanBlue, home: child);

void main() {
  testWidgets('Sprint 2 QA: M2 Register shows Camera & Gallery OCR buttons with zero overflow', (tester) async {
    tester.view.physicalSize = const Size(375 * 2, 812 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    AppStrings.lang.value = 'km';

    await tester.pumpWidget(_wrap(const RegisterScreen()));
    await tester.pump(const Duration(milliseconds: 100));

    // Toggle BBU Card Mode ON
    await tester.tap(find.byType(Switch));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('ថតកាត BBU'), findsOneWidget);
    expect(find.text('រើសរូបកាត'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Sprint 2 QA: M4 QrCheckInScreen shows GPS status strip & toggles Manual mode cleanly', (tester) async {
    tester.view.physicalSize = const Size(375 * 2, 812 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    AppStrings.lang.value = 'km';

    await tester.pumpWidget(_wrap(const QrCheckInScreen()));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byIcon(Icons.my_location_rounded), findsOneWidget);
    await tester.tap(find.byIcon(Icons.keyboard_alt_outlined));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('QR Token (sessionId|nonce|ts|sig)'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
