import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';
import '../../../services/pet_customization_service.dart';
import '../controllers/pet_controller.dart';
import '../widgets/animated_datapet.dart';

class PetCustomizationScreen extends StatefulWidget {
  const PetCustomizationScreen({super.key});
  @override
  State<PetCustomizationScreen> createState() =>
      _PetCustomizationScreenState();
}

class _PetCustomizationScreenState extends State<PetCustomizationScreen> {
  final _svc = PetCustomizationService();
  String _active = 'none';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final a = await _svc.getActive();
    if (mounted) {
      setState(() {
        _active = a;
        _loading = false;
      });
    }
  }

  Future<void> _select(PetAccessory acc, int petLevel) async {
    if (acc.unlockLevel > petLevel) return;
    await _svc.setActive(acc.id);
    if (mounted) setState(() => _active = acc.id);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final pet = context.watch<PetController>().pet;
    final level = pet?.nivel ?? 1;
    final accessoryShown = _active == 'none' ? null : _active;
    return AnimatedBackground(
      context: 'profile',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          iconTheme: IconThemeData(color: palette.text),
          title: Text('Personalizar DataPet',
              style: TextStyle(color: palette.text)),
        ),
        body: _loading
            ? Center(child: CircularProgressIndicator(color: palette.primary))
            : SafeArea(
                child: Column(
                  children: [
                    SizedBox(
                      height: 200,
                      child: Center(
                        child: pet == null
                            ? const SizedBox.shrink()
                            : AnimatedDataPet(
                                tipo: pet.tipo,
                                evolutionStage: pet.etapaEvolucion,
                                size: 180,
                                accessoryId: accessoryShown,
                                interactive: true,
                              ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        itemCount: PetCustomizationService.catalog.length,
                        itemBuilder: (ctx, i) {
                          final acc = PetCustomizationService.catalog[i];
                          return _row(acc, level, palette);
                        },
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _row(PetAccessory acc, int petLevel, AppPalette palette) {
    final unlocked = acc.unlockLevel <= petLevel;
    final selected = _active == acc.id;
    return Card(
      color: palette.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
            color: selected
                ? palette.primary
                : palette.primary.withValues(alpha: 0.15),
            width: selected ? 2 : 1),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              unlocked ? palette.primary.withValues(alpha: 0.18) : palette.surface,
          child: Icon(
              unlocked
                  ? _iconFor(acc.id)
                  : Icons.lock_outline,
              color: unlocked ? palette.primary : palette.text.withValues(alpha: 0.4)),
        ),
        title: Text(acc.name,
            style: TextStyle(
                color:
                    unlocked ? palette.text : palette.text.withValues(alpha: 0.5),
                fontWeight: FontWeight.w600)),
        subtitle: Text(
          unlocked
              ? acc.description
              : 'Desbloquea al nivel ${acc.unlockLevel}',
          style: TextStyle(color: palette.text.withValues(alpha: 0.6)),
        ),
        trailing: selected
            ? Icon(Icons.check_circle, color: palette.success)
            : null,
        onTap: unlocked ? () => _select(acc, petLevel) : null,
      ),
    );
  }

  IconData _iconFor(String id) => switch (id) {
        'glasses' => Icons.visibility_outlined,
        'hat' => Icons.celebration_outlined,
        'halo' => Icons.workspace_premium_outlined,
        'helmet' => Icons.shield_moon_outlined,
        _ => Icons.pets,
      };
}
