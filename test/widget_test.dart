import 'package:bookiaa/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows splash screen', (tester) async {
    await tester.pumpWidget(const BookiaApp());
    expect(find.text('Bookia'), findsOneWidget);
  });
}
