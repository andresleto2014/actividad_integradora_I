import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:gestion_colaboradores/screens/edit_user_screen.dart';
import 'package:gestion_colaboradores/models/user.dart';

void main() {
  testWidgets('Validar formulario de colaborador', (WidgetTester tester) async {

    // Crear un colaborador de prueba
    final user = User(
      id: 1,
      name: 'Steve Andres Herrera',
      username: 'aherrera',
      email: 'andres@wu.com',
      phone: '593993993',
      website: 'wu.com',
    );

    // Mostrar el formulario de edición
    await tester.pumpWidget(
      MaterialApp(
        home: EditUserScreen(user: user),
      ),
    );

    // Verificar que aparece el formulario
    expect(find.text('Editar colaborador'), findsOneWidget);

    // Verificar que aparece el botón
    expect(find.text('Validar datos'), findsOneWidget);

    // Presionar el botón
    await tester.tap(find.text('Validar datos'));
    await tester.pump();

    // Comprobar que los datos son válidos
    expect(
      find.text('Formulario validado correctamente'),
      findsOneWidget,
    );
  });
}