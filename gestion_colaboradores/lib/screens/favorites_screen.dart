import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/users_provider.dart';
import 'package:gestion_colaboradores/widgets/users_card.dart';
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

                return UserCard(
                user: user,

                isFavorite: provider.isFavorite(user.id),

                onFavorite: () {
                  provider.toggleFavorite(user.id);
                },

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