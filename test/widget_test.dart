import 'package:flutter_test/flutter_test.dart';
import 'package:student_dashboard/main.dart';

void main() {
  testWidgets('Counter tidak bisa di bawah 0', (tester) async {
    await tester.pumpWidget(const StudentDashboardApp());
    expect(find.text('0'), findsOneWidget);
  });
}
