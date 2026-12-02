import 'package:flutter_test/flutter_test.dart';
import 'package:unratoapp/main.dart';

void main() {
  testWidgets('welcome screen opens the sign-in flow', (tester) async {
    await tester.pumpWidget(const UnratoApp());

    expect(find.text('¡Bienvenido a UnRato!'), findsOneWidget);
    await tester.tap(find.text('Comenzar'));
    await tester.pumpAndSettle();

    expect(find.text('¡Qué bueno verte!'), findsOneWidget);
    expect(find.text('Correo electrónico'), findsOneWidget);
    expect(find.text('Contraseña'), findsOneWidget);
  });

  testWidgets('sign-in screen opens registration with profile fields', (
    tester,
  ) async {
    await tester.pumpWidget(const UnratoApp());
    await tester.tap(find.text('Comenzar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Regístrate'));
    await tester.pumpAndSettle();

    expect(find.text('Crea tu cuenta'), findsOneWidget);
    expect(find.text('Nombre'), findsOneWidget);
    expect(find.text('Apellido'), findsOneWidget);
    expect(find.text('Fecha de nacimiento'), findsOneWidget);
    expect(find.text('Género'), findsOneWidget);
    expect(find.text('¿Qué te gusta hacer?'), findsOneWidget);
    expect(find.text('Crear cuenta'), findsOneWidget);
  });

  testWidgets('birth date field opens the Spanish date picker', (tester) async {
    await tester.pumpWidget(const UnratoApp());
    await tester.tap(find.text('Comenzar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Regístrate'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Selecciona una fecha'));
    await tester.tap(find.text('Selecciona una fecha'));
    await tester.pumpAndSettle();

    expect(find.text('Selecciona tu fecha de nacimiento'), findsOneWidget);
    expect(find.text('Cancelar'), findsOneWidget);
    expect(find.text('Aceptar'), findsOneWidget);
  });
}
