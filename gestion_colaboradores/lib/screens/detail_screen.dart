import 'package:material_ui/material_ui.dart';
import 'package:gestion_colaboradores/models/user.dart';
import 'edit_user_screen.dart';

class DetailScreen extends StatelessWidget {
  final User user;

  const DetailScreen({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del colaborador'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              user.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text('Usuario: ${user.username}'),
            Text('Correo: ${user.email}'),
            Text('Teléfono: ${user.phone}'),
            Text('Sitio web: ${user.website}'),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              icon: const Icon(Icons.edit),
              label: const Text('Editar colaborador'),

              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditUserScreen(
                      user: user,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}