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

  // Variable para guardar el texto de búsqueda
  String searchText = '';

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      if (!mounted) return;

      final provider = context.read<UserProvider>();

      await provider.loadFavorites();
      await provider.loadUsers();
    });
  }

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<UserProvider>();

    // Filtrar colaboradores por nombre
    final filteredUsers = provider.users.where((user) {
      return user.name.toLowerCase().contains(
        searchText.toLowerCase(),
      );
    }).toList();

    return Scaffold(

      // Barra superior
      appBar: AppBar(
        title: const Text('Gestión de Colaboradores'),

        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            tooltip: 'Ver favoritos',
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

      // Contenido principal
      body: Column(
        children: [

          // Campo de búsqueda
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Buscar colaborador',
                hintText: 'Ingrese un nombre',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),

              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),
          ),

          // Lista de colaboradores
          Expanded(
            child: provider.isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )

                : filteredUsers.isEmpty
                    ? const Center(
                        child: Text(
                          'No se encontraron colaboradores',
                        ),
                      )

                    : ListView.builder(
                        itemCount: filteredUsers.length,

                        itemBuilder: (context, index) {

                          final user = filteredUsers[index];

                          return ListTile(

                            // Número del colaborador
                            leading: CircleAvatar(
                              child: Text(user.id.toString()),
                            ),

                            // Nombre
                            title: Text(user.name),

                            // Correo electrónico
                            subtitle: Text(user.email),

                            // Botón de favoritos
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

                            // Abrir detalle del colaborador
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