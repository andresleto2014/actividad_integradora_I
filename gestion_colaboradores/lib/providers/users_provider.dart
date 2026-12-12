import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../services/users_service.dart';

class UserProvider extends ChangeNotifier {
  final UsersService _usersService = UsersService();

  List<User> users = [];

  bool isLoading = false;

  // Lista de IDs de colaboradores favoritos
  List<int> favoriteIds = [];

  // Obtener colaboradores desde la API
  Future<void> loadUsers() async {
    isLoading = true;
    notifyListeners();

    try {
      users = await _usersService.getUsers();
    } catch (e) {
      debugPrint(e.toString());
    }

    isLoading = false;
    notifyListeners();
  }

  // Cargar favoritos guardados en el dispositivo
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