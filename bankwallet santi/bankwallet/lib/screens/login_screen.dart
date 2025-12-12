import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';
import '../services/api_service.dart';
import '../models/user_model.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController correoController = TextEditingController();
  final TextEditingController contrasenaController = TextEditingController();
  final ApiService apiService = ApiService();

  @override
  void dispose() {
    correoController.dispose();
    contrasenaController.dispose();
    super.dispose();
  }

Future<void> _login() async {
  final correo = correoController.text.trim();
  final contrasena = contrasenaController.text.trim();

  if (correo.isEmpty || contrasena.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Todos los campos son obligatorios")),
    );
    return;
  }

  UserModel? user = await apiService.login(correo, contrasena);

  if (user != null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Bienvenido ${user.nombre} (Rol: ${user.rol})"),
      ),
    );

    Navigator.pushReplacementNamed(context, "/home");

  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Credenciales inválidas")),
    );
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Iniciar Sesión",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),

              CustomTextField(
                controller: correoController,
                label: "Correo",
                icon: Icons.email,
              ),
              const SizedBox(height: 16),

              CustomTextField(
                controller: contrasenaController,
                label: "Contraseña",
                icon: Icons.lock,
                obscureText: true,
              ),
              const SizedBox(height: 32),

              CustomButton(
                text: "Ingresar",
                onPressed: _login,
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/register'),
                child: const Text("¿No tienes cuenta? Regístrate"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
