import 'package:flutter_test/flutter_test.dart';
import 'package:ruang_kampus/main.dart';

void main() {
  testWidgets('Aplikasi menampilkan beranda RuangKampus', (WidgetTester tester) async {
    await tester.pumpWidget(const RuangKampusApp());
    await tester.pumpAndSettle();
    expect(find.text('RuangKampus'), findsOneWidget);
    expect(find.text('Beranda'), findsOneWidget);
  });
}
