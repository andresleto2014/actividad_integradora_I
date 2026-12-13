import 'package:flutter_test/flutter_test.dart';
import 'package:gestion_colaboradores/providers/users_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('toggleFavorite agrega y quita un favorito', () async {
    SharedPreferences.setMockInitialValues({});
    final provider = UserProvider();

    await provider.toggleFavorite(1);
    expect(provider.isFavorite(1), isTrue);

    await provider.toggleFavorite(1);
    expect(provider.isFavorite(1), isFalse);
  });
}