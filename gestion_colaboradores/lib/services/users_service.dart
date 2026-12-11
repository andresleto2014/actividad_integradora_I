import 'dart:convert';
import 'package:gestion_colaboradores/models/user.dart';
import 'package:http/http.dart' as http;


class UsersService {
Future<List<User>> getUsers() async {
  final response = await http.get(
  Uri.parse('https://jsonplaceholder.typicode.com/users',),
  );

  if (response.statusCode == 200){
    List<dynamic> data = 
      jsonDecode(response.body);
    return data
      .map((user) => User.fromJson(user)).toList();
  }else {
    throw Exception("Error al obtener usuario");  
  }

}

}