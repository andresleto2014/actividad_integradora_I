import 'package:material_ui/material_ui.dart';
import 'package:gestion_colaboradores/models/user.dart';

class UserCard extends StatelessWidget {
  final User user;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final VoidCallback onTap;

  const UserCard({
    super.key,
    required this.user,
    required this.isFavorite,
    required this.onFavorite,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      // Color de fondo
      color: Colors.white,

      // Separación entre tarjetas
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),

      // Sombra suave
      elevation: 2,

      // Bordes redondeados
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),

        // Ícono del colaborador
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFE0ECFF),
          child: Icon(
            Icons.person,
            color: Color(0xFF163A70),
          ),
        ),

        // Nombre del colaborador
        title: Text(
          user.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Color(0xFF1F2937),
          ),
        ),

        // Correo electrónico
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            user.email,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.grey,
            ),
          ),
        ),

        // Botón de favoritos
        trailing: IconButton(
          icon: Icon(
            isFavorite ? Icons.star : Icons.star_border,
            color: const Color(0xFFF59E0B),
          ),
          tooltip: isFavorite
              ? 'Quitar de favoritos'
              : 'Agregar a favoritos',
          onPressed: onFavorite,
        ),

        // Abrir detalle
        onTap: onTap,
      ),
    );
  }
}