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