import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/data/app_copy.dart';
import '../controllers/auth_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final ctrl = context.read<AuthController>();
    final ok = await ctrl.signIn(_email.text.trim(), _pass.text);
    if (!mounted) return;
    if (ok) {
      context.go('/home');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(ctrl.error ?? AppCopy.errorAuth)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<AuthController>();
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A1A),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Text(AppCopy.bienvenidoTitulo,
                      style: const TextStyle(
                          color: Color(0xFF9090B0), fontSize: 14)),
                  const SizedBox(height: 4),
                  ShaderMask(
                    shaderCallback: (r) => const LinearGradient(
                      colors: [Color(0xFF7B2FFF), Color(0xFF00E5FF)],
                    ).createShader(r),
                    child: const Text(
                      'AIDEN',
                      style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: 6),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(AppCopy.tabIniciarSesion,
                      style: const TextStyle(
                          color: Color(0xFF9090B0), fontSize: 16)),
                  const SizedBox(height: 40),
                  TextFormField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                        labelText: AppCopy.placeholderEmail,
                        prefixIcon:
                            const Icon(Icons.email_outlined)),
                    validator: (v) => (v?.contains('@') ?? false)
                        ? null
                        : AppCopy.errorEmailInvalido,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _pass,
                    obscureText: _obscure,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: AppCopy.placeholderPassword,
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                          icon: Icon(_obscure
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined),
                          onPressed: () =>
                              setState(() => _obscure = !_obscure)),
                    ),
                    validator: (v) => (v?.length ?? 0) >= 6
                        ? null
                        : AppCopy.errorPasswordDebil,
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: ctrl.isLoading ? null : _submit,
                      style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF7B2FFF),
                          padding: const EdgeInsets.symmetric(vertical: 16)),
                      child: ctrl.isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: Colors.white))
                          : Text(AppCopy.botonIniciarSesion,
                              style: const TextStyle(fontSize: 16)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: ctrl.isLoading
                        ? null
                        : () async {
                            final ok = await ctrl.signInGoogle();
                            if (!context.mounted) return;
                            if (ok) context.go('/home');
                          },
                    icon: const Icon(Icons.g_mobiledata, size: 24),
                    label: Text(AppCopy.botonGoogle),
                    style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Color(0xFF3A3A5A)),
                        padding: const EdgeInsets.symmetric(
                            vertical: 14, horizontal: 24)),
                  ),
                  const SizedBox(height: 24),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Text('¿No tienes cuenta? ',
                        style: TextStyle(color: Color(0xFF9090B0))),
                    TextButton(
                        onPressed: () => context.go('/register'),
                        child: Text(AppCopy.tabCrearCuenta,
                            style:
                                const TextStyle(color: Color(0xFF7B2FFF)))),
                  ]),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
