import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_final/main.dart';

void main() {
  testWidgets('App abre na tela de login', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Acesse sua conta para continuar.'), findsOneWidget);
  });
}
