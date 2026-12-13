Gestión de Colaboradores RRHH

******Descripción******

Esta es una aplicacion móvil diseñada en flutter y dart con el proposito de simular una gestión de control de colaboradores. El usuario consulta esta lista cuando necesite información referente a su colaborador.
La aplicación consume información de usuarios desde la API JSONPlaceholder y permite consultar, buscar, editar y marcar colaboradores como favoritos (esto aplica para fines investigativos del jefe de RRHH).

******Tecnologías utilizadas******
Flutter
Dart
API REST JSONPlaceholder
HTTP
Provider
SharedPreferences
Git y GitHub

******API utilizada******
JSONPlaceholder: https://jsonplaceholder.typicode.com/users
Response de API:
ID
Nombre
Nombre de usuario
Correo electrónico
Teléfono
Sitio web

******Funcionalidades******
Lista de colaboradores
Permite consultar los colaboradores obtenidos desde la API REST.

Detalle del colaborador
Muestra la información individual de cada colaborador.

Búsqueda
Permite buscar colaboradores por nombre en tiempo real.

Contador de resultados
Muestra la cantidad de colaboradores encontrados sobre la lista y se actualiza al usar el buscador.

Favoritos
Permite marcar y desmarcar colaboradores favoritos.

Los favoritos se almacenan localmente mediante SharedPreferences.

Edición de colaboradores
Permite modificar:

Nombre
Correo electrónico
Teléfono
Incluye validaciones para evitar campos vacíos y verificar el formato del correo electrónico.

Persistencia local
Las modificaciones se guardan mediante SharedPreferences.

Al reiniciar la aplicación, los datos guardados se recuperan y se aplican sobre la información obtenida desde la API.

Manejo de errores
La aplicación muestra mensajes cuando falla la consulta a la API e incluye un botón para reintentar la conexión.

******Estructura del proyecto******
gestion_colaboradores/

            lib/
            models/
                user.dart
            services/
                users_service.dart
            providers/
                users_provider.dart
            screens/
                home_screen.dart
                detail_screen.dart
                favorites_screen.dart
                edit_user_screen.dart
            widgets/
                users_card.dart
                main.dart
            test/
                widget_test.dart
                pubspec.yaml
                README.md

******Pruebas******
Para analizar el código:

flutter analyze

Para ejecutar las pruebas automatizadas:

flutter test

******Arquitectura******
El proyecto está organizado por responsabilidades:

Models: representación de datos.
Services: comunicación con la API.
Providers: gestión del estado.
Screens: pantallas de la aplicación.
Widgets: componentes reutilizables.

******Investigación: Gestión de estado con Provider******
Para la investigación de la actividad seleccionamos en la actividad Provider. Este es un paquete utilizado en Flutter para administrar y compartir información entre diferentes componentes y pantallas de una aplicación.

¿Qué problema resuelve Provider en mi aplicación?
En una aplicación Flutter, diferentes pantallas pueden necesitar acceder a la misma información.

Por ejemplo, en nuestro proyecto:
HomeScreen muestra la lista de colaboradores.
DetailScreen presenta la información de un colaborador.
FavoritesScreen muestra los colaboradores favoritos.
EditUserScreen permite modificar información.
Provider permite centralizar la información en una clase y compartirla con las pantallas que la necesitan.
De esta manera, cuando un colaborador se modifica o se marca como favorito, las pantallas pueden actualizarse automáticamente.

La gestión de estado se implementó principalmente en el archivo:

lib/providers/users_provider.dart

Se creó la clase UserProvider:

class UserProvider extends ChangeNotifier {
  final UsersService _usersService = UsersService();

  List<user> users = [];

  bool isLoading = false;
  String? errorMessage;
}
Esta clase administra información compartida por las pantallas.

users: almacena los colaboradores obtenidos desde la API.
isLoading: indica si se están cargando los datos.
errorMessage: almacena los mensajes de error.
ChangeNotifier: permite notificar cambios a la interfaz.

Fuente: https://docs.flutter.dev/data-and-backend/state-mgmt/simple
        https://pub.dev/documentation/provider/latest/
        