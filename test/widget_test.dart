// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:bugmaster3000/main.dart';

void main() {
  testWidgets('BugMaster 3000 smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BugMaster3000());

    // Verify that the home page loads with the title
    expect(find.text('Bem-vindo ao BugMaster 3000!'), findsOneWidget);
    expect(find.text('"O Pior App do Mundo"\n(mas é divertido, confia 😄)'), findsOneWidget);

    // Verify that all menu options are present
    expect(find.text('🎮 Jogo do Clique Maluco'), findsOneWidget);
    expect(find.text('🎰 Roleta da Sorte (ou Azar)'), findsOneWidget);
    expect(find.text('🎯 Quiz do Absurdo'), findsOneWidget);
    expect(find.text('🎪 Gerador de Desculpas'), findsOneWidget);
  });
}
