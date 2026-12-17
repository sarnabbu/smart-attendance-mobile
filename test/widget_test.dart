import 'package:flutter_test/flutter_test.dart';
import 'package:smart_attendance_mobile/main.dart';

void main() {
  testWidgets('SmartAttendApp renders LoginScreen when logged out', (WidgetTester tester) async {
    await tester.pumpWidget(const SmartAttendApp(isLoggedIn: false));
    await tester.pump();

    expect(find.text('SmartAttend'), findsOneWidget);
    expect(find.text('ចូលប្រព័ន្ធ'), findsOneWidget);
    expect(find.text('EN'), findsOneWidget);
  });
}
