Gestión de Colaboradores RRHH
Autor: Steve Andres Herrera Chavez
Carrera: Ingenieria en sistemas digitales
Actividad integradora 1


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

Incluye pruebas del modelo User y de la lógica de favoritos.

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
        
****** USO de la IA en el proyecto******
Se ha usado la IA para 3 problematicas.
Cuando el colaborador se editaba, esta información no se actualizaba en el form de los datos de usuario, se debe salir y volver a entrar para que se tome lo correco. Se realizo un promt con la problematica y claude code nos recomendó escucha con context.watch y busca al colaborador actualizado en provider.users. Por eso, al volver del formulario, el detalle también muestra los datos nuevos.

Durante la colaboración con un compañero tuve problemas porque uso una versión de Flutter (3.47) superior a la suya. Al ejecutar su proyecto, Gradle exigía una versión más nueva que la configurada, y Flutter marcaba material.dart como obsoleto y modificaba archivos automáticamente, que aparecían como cambios al hacer commit sin ser parte de mi mejora. Con apoyo de la IA Claude Code ejecuté la app con flutter run --android-skip-build-dependency-validation, que omite la verificación de la versión de Gradle, y descarté en GitHub Desktop los archivos modificados automáticamente, para que mi Pull Request solo incluyera mi mejora.

Crear el issue y el Pull Request fue un reto porque era la primera vez que colaboraba en un repositorio ajeno con este flujo. Tuve que aprender a trabajar en una rama propia sin tocar main, y corregir su nombre al formato fix/<usuario>-<mejora>. También cambié de mejora al descubrir que la búsqueda ya existía, y simulé los errores para tomar las capturas antes/después. Al final logré un PR limpio con 3 commits, enlazado al issue con Closes #2, que entendí como la forma ordenada de proponer cambios para que el dueño los revise antes de integrarlos. Todo este proceso fue asistido por claude code ya que corria el riesgo de afectar la rama main.


enlace al github
https://github.com/andresleto2014/AI3_DisenoWeb_AndresHerrera.git
