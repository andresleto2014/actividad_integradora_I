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

    // Obtener solamente colaboradores favoritos
    final favorites = provider.users.where((user) {
      return provider.isFavorite(user.id);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Colaboradores Favoritos'),
      ),

      body: Column(
        children: [
          const SizedBox(height: 20),

          // Encabezado de favoritos
          const CircleAvatar(
            radius: 35,
            backgroundColor: Color(0xFFE0ECFF),
            child: Icon(
              Icons.favorite,
              size: 35,
              color: Color(0xFF163A70),
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'Mis colaboradores favoritos',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF163A70),
            ),
          ),

          const SizedBox(height: 20),

          // Lista de favoritos
          Expanded(
            child: favorites.isEmpty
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
          ),
        ],
      ),
    );
  }
}
