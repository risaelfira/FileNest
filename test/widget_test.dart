import 'package:flutter_test/flutter_test.dart';

import 'package:e_arsip_app/main.dart'; // sesuaikan dengan nama app kamu

void main() {
  testWidgets('App loads without crashing', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const MyApp());

    // Cek apakah title E-Arsip muncul
    expect(find.text('E-Arsip'), findsOneWidget);
  });
}
