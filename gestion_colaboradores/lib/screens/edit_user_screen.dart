import 'package:material_ui/material_ui.dart';
import 'package:gestion_colaboradores/models/user.dart';
import 'package:provider/provider.dart';
import 'package:gestion_colaboradores/providers/users_provider.dart';

class EditUserScreen extends StatefulWidget {
  final User user;

  const EditUserScreen({
    super.key,
    required this.user,
  });

  @override
  State<EditUserScreen> createState() => _EditUserScreenState();
}

class _EditUserScreenState extends State<EditUserScreen> {

  // Clave para validar el formulario
  final _formKey = GlobalKey<FormState>();

  // Controladores de los campos
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;

  @override
  void initState() {
    super.initState();

    // Cargar los datos actuales del colaborador
    nameController = TextEditingController(
      text: widget.user.name,
    );

    emailController = TextEditingController(
      text: widget.user.email,
    );

    phoneController = TextEditingController(
      text: widget.user.phone,
    );
  }

  @override
  void dispose() {
    // Liberar los controladores
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Barra superior
      appBar: AppBar(
        title: const Text('Editar colaborador'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formKey,

          child: ListView(
            children: [

              // Icono de edición
              const Center(
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: Color(0xFFE0ECFF),
                  child: Icon(
                    Icons.edit,
                    size: 40,
                    color: Color(0xFF163A70),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Título del formulario
              const Text(
                'Actualizar información del colaborador',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF163A70),
                ),
              ),

              const SizedBox(height: 24),

              // Campo: Nombre completo
              TextFormField(
                controller: nameController,

                decoration: const InputDecoration(
                  labelText: 'Nombre completo',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese el nombre';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Campo: Correo electrónico
              TextFormField(
                controller: emailController,

                decoration: const InputDecoration(
                  labelText: 'Correo electrónico',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),

                keyboardType: TextInputType.emailAddress,

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese el correo';
                  }

                  if (!RegExp(
                    r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                  ).hasMatch(value.trim())) {
                    return 'Ingrese un correo válido';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Campo: Teléfono
              TextFormField(
                controller: phoneController,

                decoration: const InputDecoration(
                  labelText: 'Teléfono',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),

                keyboardType: TextInputType.phone,

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese el teléfono';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 24),

              // Botón para guardar los cambios
              SizedBox(
                width: double.infinity,

                child: ElevatedButton.icon(
                  icon: const Icon(Icons.save),

                  label: const Text('Guardar cambios'),

                  onPressed: () async {

                    // Validar los campos
                    if (_formKey.currentState!.validate()) {

                      // Crear el colaborador actualizado
                      final updatedUser = User(
                        id: widget.user.id,
                        name: nameController.text.trim(),
                        username: widget.user.username,
                        email: emailController.text.trim(),
                        phone: phoneController.text.trim(),
                        website: widget.user.website,
                      );

                      // Obtener Provider
                      final provider = context.read<UserProvider>();

                      // Actualizar los datos en memoria
                      provider.updateUser(updatedUser);

                      // Guardar los cambios localmente
                      await provider.saveUserChanges(updatedUser);

                      // Verificar que la pantalla siga abierta
                      if (!context.mounted) return;

                      // Regresar al detalle del colaborador
                      Navigator.pop(context);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}