import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/theme/theme_provider.dart';
import '../controllers/pet_controller.dart';
import '../widgets/animated_datapet.dart';

class PetNameScreen extends StatefulWidget {
  const PetNameScreen({super.key});
  @override
  State<PetNameScreen> createState() => _PetNameScreenState();
}

class _PetNameScreenState extends State<PetNameScreen> {
  final _name = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    final tipo = context.read<PetController>().selectedTipo;
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (tipo == null || uid == null || _name.text.trim().isEmpty) return;
    setState(() => _saving = true);
    final ok = await context.read<PetController>().createPet(
        userId: uid, tipo: tipo, nombre: _name.text.trim());
    if (!mounted) return;
    setState(() => _saving = false);
    if (!mounted) return;
    if (ok) {
      context.go('/home');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppCopy.errorGenerico)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final tipo = context.watch<PetController>().selectedTipo ?? 'lumis';
    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_ios)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(children: [
            AnimatedDataPet(tipo: tipo, size: 160),
            const SizedBox(height: 24),
            Text('Dale un nombre',
                style: TextStyle(
                    color: palette.text,
                    fontSize: 26,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            TextField(
              controller: _name,
              style: TextStyle(color: palette.text, fontSize: 18),
              textAlign: TextAlign.center,
              decoration: const InputDecoration(hintText: 'Nombre del pet'),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _saving ? null : _create,
                style: FilledButton.styleFrom(
                    backgroundColor: palette.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14)),
                child: _saving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white))
                    : const Text('Crear DataPet',
                        style: TextStyle(fontSize: 16)),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
