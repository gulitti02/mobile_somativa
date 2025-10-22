import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/auth_controller.dart';
import 'register_view.dart';
import 'home_view.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});
  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _emailError;
  String? _passError;
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'Email',
                  errorText: _emailError,
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Digite um email';
                  }
                  final emailRegex = RegExp(r"^[^@\s]+@[^@\s]+\.[^@\s]+$");
                  if (!emailRegex.hasMatch(v.trim())) {
                    return 'Digite um email válido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _pass,
                decoration: InputDecoration(
                  labelText: 'Senha',
                  errorText: _passError,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscure ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  ),
                ),
                obscureText: _obscure,
                validator: (v) {
                  if (v == null || v.isEmpty) {
                    return 'Digite uma senha';
                  }
                  if (v.length < 6) {
                    return 'Digite uma senha com no mínimo 6 caracteres';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: auth.isLoading
                    ? null
                    : () async {
                        setState(() {
                          _emailError = null;
                          _passError = null;
                        });
                        if (!_formKey.currentState!.validate()) return;
                        final navigator = Navigator.of(context);
                        final messenger = ScaffoldMessenger.of(context);
                        final error = await auth.login(
                          _email.text.trim(),
                          _pass.text.trim(),
                        );
                        if (error == null) {
                          navigator.pushReplacement(
                            MaterialPageRoute(builder: (_) => const HomeView()),
                          );
                        } else {
                          // heuristics: map backend message to field if possible
                          final lower = error.toLowerCase();
                          if (lower.contains('email')) {
                            setState(() => _emailError = error);
                          } else if (lower.contains('senha') ||
                              lower.contains('password') ||
                              lower.contains('senha')) {
                            setState(() => _passError = error);
                          } else {
                            messenger.showSnackBar(
                              SnackBar(content: Text(error)),
                            );
                          }
                        }
                      },
                child: auth.isLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Entrar'),
              ),
              TextButton(
                onPressed: () => Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => const RegisterView())),
                child: const Text('Criar conta'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
