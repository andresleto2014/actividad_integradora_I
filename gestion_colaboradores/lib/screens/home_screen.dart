import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:gestion_colaboradores/providers/users_provider.dart';
import 'package:gestion_colaboradores/screens/detail_screen.dart';
import 'package:gestion_colaboradores/screens/favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      await context.read<UserProvider>().loadUsers();
      await context.read<UserProvider>().loadFavorites();
    });

  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Colaboradores'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FavoritesScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: provider.isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : ListView.builder(
              itemCount: provider.users.length,
              itemBuilder: (context, index) {
                final user = provider.users[index];

              return ListTile(
                leading: CircleAvatar(
                  child: Text(user.id.toString()),
                ),
                title: Text(user.name),
                subtitle: Text(user.email),

                trailing: IconButton(
                  icon: Icon(
                    provider.isFavorite(user.id)
                        ? Icons.star
                        : Icons.star_border,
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