import 'package:flutter_test/flutter_test.dart';
import 'package:gestion_colaboradores/models/user.dart';

void main() {
  final json = <String, dynamic>{
    'id': 1,
    'name': 'Leanne Graham',
    'username': 'Bret',
    'email': 'Sincere@april.biz',
    'phone': '1-770-736-8031',
    'website': 'hildegard.org',
  };

  test('User.fromJson lee todos los campos', () {
    final user = User.fromJson(json);
    expect(user.id, 1);
    expect(user.name, 'Leanne Graham');
    expect(user.email, 'Sincere@april.biz');
  });

  test('Los datos del User se pueden editar', () {
    final user = User.fromJson(json);
    user.name = 'Nuevo Nombre';
    expect(user.name, 'Nuevo Nombre');
  });
}