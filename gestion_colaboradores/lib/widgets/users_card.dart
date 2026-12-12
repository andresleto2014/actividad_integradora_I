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
    return ListTile(
      leading: CircleAvatar(
        child: Text(user.id.toString()),
      ),

      title: Text(user.name),

      subtitle: Text(user.email),

      trailing: IconButton(
        icon: Icon(
          isFavorite ? Icons.star : Icons.star_border,
          color: Colors.amber,
        ),
        onPressed: onFavorite,
      ),

      onTap: onTap,
    );
  }
}