import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:gestion_colaboradores/screens/edit_user_screen.dart';
import 'package:gestion_colaboradores/models/user.dart';

void main() {
  testWidgets(
    'Verificar formulario de edición de colaborador',
    (WidgetTester tester) async {

      // Crear un colaborador de prueba
      final user = User(
        id: 1,
        name: 'Andres Herrera',
        username: 'aherrera',
        email: 'andres@empresa.com',
        phone: '0999999999',
        website: 'empresa.com',
      );

      // Mostrar el formulario
      await tester.pumpWidget(
        MaterialApp(
          home: EditUserScreen(user: user),
        ),
      );

      // Verificar el título
      expect(
        find.text('Editar colaborador'),
        findsOneWidget,
      );

      // Verificar el botón
      expect(
        find.text('Guardar cambios'),
        findsOneWidget,
      );

      // Verificar los datos del colaborador
      expect(
        find.text('Andres Herrera'),
        findsOneWidget,
      );
    },
  );
}