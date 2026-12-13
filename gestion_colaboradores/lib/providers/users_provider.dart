import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:gestion_colaboradores/models/user.dart';
import 'package:gestion_colaboradores/services/users_service.dart';
import 'dart:convert';

class UserProvider extends ChangeNotifier {
  final UsersService _usersService = UsersService();

  List<User> users = [];

  bool isLoading = false;
  String? errorMessage;

  // Lista de IDs de colaboradores favoritos
  List<int> favoriteIds = [];

  // Obtener colaboradores y recuperar modificaciones guardadas
  Future<void> loadUsers() async {

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      
      users = await _usersService.getUsers();
 
      final prefs = await SharedPreferences.getInstance();
 
      final changes = prefs.getString('user_changes');

      if (changes != null) {
        final savedChanges =
            jsonDecode(changes) as Map<String, dynamic>;

        // Recorrer los colaboradores
        for (final user in users) {
          final saved = savedChanges[user.id.toString()];

          if (saved is Map<String, dynamic>) {
            // Aplicar las modificaciones guardadas
            user.name = saved['name'] ?? user.name;
            user.email = saved['email'] ?? user.email;
            user.phone = saved['phone'] ?? user.phone;
          }
        }
      }
    } catch (e) {
        errorMessage = 'No se pudieron cargar los colaboradores';
        debugPrint('Error al cargar colaboradores: $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  
 
  void updateUser(User updatedUser) {

    final index = users.indexWhere(
      (user) => user.id == updatedUser.id,
    );

    if (index != -1) {
      users[index] = updatedUser;
      notifyListeners();
    }
  }

    // Guardar modificaciones localmente
  Future<void> saveUserChanges(User user) async {
    final prefs = await SharedPreferences.getInstance();

    final changes = prefs.getString('user_changes');

    Map<String, dynamic> savedChanges = {};

    if (changes != null) {
      savedChanges = jsonDecode(changes);
    }

    savedChanges[user.id.toString()] = {
      'name': user.name,
      'email': user.email,
      'phone': user.phone,
    };

    await prefs.setString(
      'user_changes',
      jsonEncode(savedChanges),
    );
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    favoriteIds = prefs
            .getStringList('favorites')
            ?.map((id) => int.parse(id))
            .toList() ??
        [];

    notifyListeners();
  }

  // Agregar o quitar un colaborador de favoritos
  Future<void> toggleFavorite(int userId) async {
    final prefs = await SharedPreferences.getInstance();

    if (favoriteIds.contains(userId)) {
      favoriteIds.remove(userId);
    } else {
      favoriteIds.add(userId);
    }

    await prefs.setStringList(
      'favorites',
      favoriteIds.map((id) => id.toString()).toList(),
    );

    notifyListeners();
  }

  // Verificar si un colaborador es favorito
  bool isFavorite(int userId) {
    return favoriteIds.contains(userId);
  }
}