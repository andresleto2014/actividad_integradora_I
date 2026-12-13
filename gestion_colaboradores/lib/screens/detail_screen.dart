import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:gestion_colaboradores/models/user.dart';
import 'package:gestion_colaboradores/providers/users_provider.dart';
import 'edit_user_screen.dart';

class DetailScreen extends StatelessWidget {
  final User user;

  const DetailScreen({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserProvider>();

    final updatedUser = provider.users.firstWhere(
      (u) => u.id == user.id,
      orElse: () => user,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del colaborador'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 45,
              backgroundColor: Color(0xFFE0ECFF),
              child: Icon(
                Icons.person,
                size: 50,
                color: Color(0xFF163A70),
              ),
            ),

            const SizedBox(height: 16),

            Text(
              updatedUser.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF163A70),
              ),
            ),

            const SizedBox(height: 24),

            Card(
              color: Colors.white,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.badge),
                    title: const Text('Usuario'),
                    subtitle: Text(updatedUser.username),
                  ),
                  const Divider(),

                  ListTile(
                    leading: const Icon(Icons.email),
                    title: const Text('Correo electrónico'),
                    subtitle: Text(updatedUser.email),
                  ),
                  const Divider(),

                  ListTile(
                    leading: const Icon(Icons.phone),
                    title: const Text('Teléfono'),
                    subtitle: Text(updatedUser.phone),
                  ),
                  const Divider(),

                  ListTile(
                    leading: const Icon(Icons.language),
                    title: const Text('Sitio web'),
                    subtitle: Text(updatedUser.website),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.edit),
                label: const Text('Editar colaborador'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EditUserScreen(
                        user: updatedUser,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}