import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/data/app_copy.dart';
import '../controllers/auth_controller.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final ctrl = context.read<AuthController>();
    final ok = await ctrl.signUp(
        _email.text.trim(), _pass.text, _name.text.trim());
    if (!mounted) return;
    if (ok) {
      context.go('/pet-selection');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(ctrl.error ?? AppCopy.errorGenerico)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<AuthController>();
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A1A),
      appBar: AppBar(
          title: Text(AppCopy.tabCrearCuenta),
          backgroundColor: Colors.transparent),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Form(
            key: _formKey,
            child: Column(children: [
              const Text('Únete al DataVerse',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
              const SizedBox(height: 8),
              Text(AppCopy.bienvenidoSubtitulo,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFF9090B0))),
              const SizedBox(height: 32),
              TextFormField(
                controller: _name,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                    labelText: AppCopy.placeholderNombre,
                    prefixIcon: const Icon(Icons.person_outline)),
                validator: (v) =>
                    (v?.isNotEmpty ?? false) ? null : 'Ingresa tu nombre',
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                    labelText: AppCopy.placeholderEmail,
                    prefixIcon: const Icon(Icons.email_outlined)),
                validator: (v) => (v?.contains('@') ?? false)
                    ? null
                    : AppCopy.errorEmailInvalido,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _pass,
                obscureText: true,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                    labelText: AppCopy.placeholderPassword,
                    prefixIcon: const Icon(Icons.lock_outline)),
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
                      : Text(AppCopy.botonCrearCuenta,
                          style: const TextStyle(fontSize: 16)),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
