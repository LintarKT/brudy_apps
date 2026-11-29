import 'package:flutter_test/flutter_test.dart';

import 'package:brudy_apps/main.dart';

void main() {
  testWidgets('Halaman login tampil', (WidgetTester tester) async {
    await tester.pumpWidget(const BrudyApp());

    // Judul "Login" dan tombol "Login" sama-sama muncul
    expect(find.text('Login'), findsWidgets);
    expect(find.text('Buat Akun'), findsOneWidget);
  });
}
