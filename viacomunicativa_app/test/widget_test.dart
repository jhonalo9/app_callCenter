import 'package:flutter_test/flutter_test.dart';

import 'package:viacomunicativa_app/main.dart';

void main() {
  testWidgets('La app inicia en la pantalla de acceso',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ViaComunicativaApp());

    expect(find.text('BIENVENIDO'), findsOneWidget);
    expect(find.textContaining('Inicia'), findsOneWidget);
  });
}
