import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:gestion_colaboradores/widgets/users_card.dart';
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

    // Cargar colaboradores y favoritos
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
          // Contador de resultados
          // Contador de resultados
        if (!provider.isLoading && provider.errorMessage == null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('${filteredUsers.length} colaboradores'),
            ),
          ),
          // Lista de colaboradores
          Expanded(
            child: provider.isLoading
            

                // Mostrar indicador mientras carga
                ? const Center(
                    child: CircularProgressIndicator(),
                  )

                // Mostrar mensaje cuando ocurre un error
                : provider.errorMessage != null
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [

                              const Icon(
                                Icons.error_outline,
                                size: 48,
                                color: Colors.red,
                              ),

                              const SizedBox(height: 12),

                              Text(
                                provider.errorMessage!,
                                textAlign: TextAlign.center,
                              ),

                              const SizedBox(height: 16),

                              // Botón para volver a consultar la API
                              ElevatedButton(
                                onPressed: () {
                                  provider.loadUsers();
                                },
                                child: const Text('Reintentar'),
                              ),
                            ],
                          ),
                        ),
                      )

                    // Mostrar mensaje si no hay coincidencias
                    : filteredUsers.isEmpty
                        ? const Center(
                            child: Text(
                              'No se encontraron colaboradores',
                            ),
                          )

                        // Mostrar lista de colaboradores
                        : ListView.builder(
                            itemCount: filteredUsers.length,

                            itemBuilder: (context, index) {

                              final user = filteredUsers[index];

                              return UserCard(
                                user: user,

                                isFavorite:
                                    provider.isFavorite(user.id),

                                // Agregar o quitar favoritos
                                onFavorite: () {
                                  provider.toggleFavorite(user.id);
                                },

                                // Abrir detalle del colaborador
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          DetailScreen(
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