
import 'package:flutter_test/flutter_test.dart';
import 'package:suda_mobile/main.dart';

void main() {
  testWidgets('S.U.D.A muestra la pantalla de inicio de sesión', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SUDAApp());

    expect(find.text('S.U.D.A'), findsOneWidget);
    expect(find.text('Bienvenido'), findsOneWidget);
    expect(find.text('Iniciar sesión'), findsOneWidget);
  });
}
