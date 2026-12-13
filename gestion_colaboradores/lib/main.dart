import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'providers/users_provider.dart';
import 'screens/home_screen.dart';
 
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserProvider(),

      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        title: 'Gestión de Colaboradores RRHH',

        theme: ThemeData(
          useMaterial3: true,
 
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF2563EB),
            primary: const Color(0xFF163A70),
            secondary: const Color(0xFF2563EB),
          ),

          scaffoldBackgroundColor: const Color(0xFFF4F7FB),
 
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF163A70),
            foregroundColor: Colors.white,
            centerTitle: true,
            elevation: 2,
          ),

          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2563EB),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 14,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          // Campos de texto
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        home: const HomeScreen(),
      ),
    );
  }
}