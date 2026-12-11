import 'package:material_ui/material_ui.dart';
import 'package:gestion_colaboradores/models/user.dart';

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
        title: Text(user.name),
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
          ],
        ),
      ),
    );
  }
}