import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/users_provider.dart';
import 'detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<UserProvider>();

    final favorites = provider.users.where((user) {
      return provider.isFavorite(user.id);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Colaboradores Favoritos'),
      ),

      body: favorites.isEmpty
          ? const Center(
              child: Text(
                'No tienes colaboradores favoritos',
              ),
            )
          : ListView.builder(
              itemCount: favorites.length,

              itemBuilder: (context, index) {

                final user = favorites[index];

                return ListTile(
                  leading: CircleAvatar(
                    child: Text(user.id.toString()),
                  ),

                  title: Text(user.name),

                  subtitle: Text(user.email),

                  trailing: IconButton(
                    icon: const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                    onPressed: () {
                      provider.toggleFavorite(user.id);
                    },
                  ),

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(
                          user: user,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}