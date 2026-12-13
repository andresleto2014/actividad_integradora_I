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
        title: 'Dashboard de Colaboradores - RRHH',
        home: const HomeScreen(),
      ),
    );
  }
}