import 'package:material_ui/material_ui.dart';

import 'package:gestion_colaboradores/models/user.dart';
import 'package:gestion_colaboradores/services/users_service.dart';

class UserProvider extends ChangeNotifier {
  final UsersService _usersService = UsersService();

  List<User> users = [];

  bool isLoading = false;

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
}