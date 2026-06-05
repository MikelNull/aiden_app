import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';
import '../../../services/pet_stats_service.dart';
import '../../../services/progress_service.dart';
import '../../pet/controllers/pet_controller.dart';
import '../../pet/widgets/animated_datapet.dart';
import '../../pet/widgets/pet_mood.dart';
import '../../../services/device_tilt_service.dart';
import '../data/pet_chat_engine.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _input = TextEditingController();
  final List<_Msg> _messages = [];
  final _scroll = ScrollController();
  List<String> _suggestions = [];
  bool _typing = false;

  PetMood get _petMood {
    final ctrl = context.read<PetController>();
    if (ctrl.isThinking || _typing) return PetMood.pensando;
    if (ctrl.emotion == 'feliz') return PetMood.feliz;
    return PetMood.idle;
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      final pet = context.read<PetController>().pet;
      final nivel = pet?.nivel ?? 1;
      _suggestions = PetChatEngine.quickPrompts(nivel);
      _messages.add(_Msg(
          fromPet: true,
          text:
              '¡Canal neuronal activo! Soy ${pet?.nombre ?? "tu DataPet"}. Pregúntame sobre ciber, datos, IA… o enséñame algo con "recuerda que…"'));
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _send([String? preset]) async {
    final t = (preset ?? _input.text).trim();
    if (t.isEmpty || _typing) return;
    final petCtrl = context.read<PetController>();
    final pet = petCtrl.pet;
    final progress = ProgressService();

    setState(() {
      _messages.add(_Msg(fromPet: false, text: t));
      _input.clear();
      _typing = true;
      _suggestions = [];
    });
    petCtrl.setThinking(true);
    _scrollToEnd();

    // Simular "escribiendo…"
    await Future.delayed(Duration(milliseconds: 400 + (t.length * 8).clamp(0, 800)));

    final streak = await progress.getStreak();
    final read = await progress.getReadArticles();
    final response = await PetChatEngine.respond(
      input: t,
      petTipo: pet?.tipo ?? 'lumis',
      nivel: pet?.nivel ?? 1,
      streak: streak,
      articlesRead: read.length,
    );

    // Efecto máquina de escribir
    final full = response.text;
    var shown = '';
    for (int i = 0; i < full.length; i++) {
      if (!mounted) return;
      shown += full[i];
      if (i == 0) {
        setState(() {
          _messages.add(_Msg(fromPet: true, text: shown));
        });
      } else {
        setState(() {
          _messages.last = _Msg(fromPet: true, text: shown);
        });
      }
      if (i % 3 == 0) {
        await Future.delayed(const Duration(milliseconds: 12));
      }
    }

    petCtrl.setThinking(false);
    if (response.mood == 'feliz') petCtrl.setEmotion('feliz');

    if (!mounted) return;
    final stats = context.read<PetStatsService>();
    await stats.onChatMessage(petCtrl);

    if (!mounted) return;
    setState(() {
      _typing = false;
      _suggestions = response.suggestions.isNotEmpty
          ? response.suggestions
          : PetChatEngine.quickPrompts(pet?.nivel ?? 1).take(4).toList();
    });
    _scrollToEnd();
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(_scroll.position.maxScrollExtent,
            duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final pet = context.watch<PetController>().pet;
    final tilt = context.watch<DeviceTiltService>();

    return AnimatedBackground(
      context: 'chat',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios)),
          title: Row(children: [
            if (pet != null)
              AnimatedDataPet(
                tipo: pet.tipo,
                size: 40,
                mood: _petMood,
                evolutionStage: pet.etapaEvolucion,
                tiltX: tilt.tiltX,
                tiltY: tilt.tiltY,
                interactive: true,
              ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(pet?.nombre ?? 'Chat',
                      style: TextStyle(
                          color: palette.text,
                          fontSize: 16,
                          fontWeight: FontWeight.bold)),
                  Text(
                      _typing ? 'escribiendo…' : 'IA simulada · Nivel ${pet?.nivel ?? 1}',
                      style: TextStyle(
                          color: palette.secondary,
                          fontSize: 11)),
                ],
              ),
            ),
          ]),
        ),
        body: Column(children: [
          Expanded(
            child: ListView.builder(
              controller: _scroll,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (ctx, i) => _bubble(_messages[i], palette),
            ),
          ),
          if (_suggestions.isNotEmpty)
            SizedBox(
              height: 42,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: _suggestions.length,
                itemBuilder: (ctx, i) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ActionChip(
                    label: Text(_suggestions[i],
                        style: const TextStyle(fontSize: 12)),
                    onPressed: _typing ? null : () => _send(_suggestions[i]),
                    backgroundColor: palette.primary.withValues(alpha: 0.15),
                    side: BorderSide(
                        color: palette.primary.withValues(alpha: 0.35)),
                    labelStyle: TextStyle(color: palette.text),
                  ),
                ),
              ),
            ),
          Container(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            decoration: BoxDecoration(
              color: palette.surface.withValues(alpha: 0.95),
              border: Border(
                  top: BorderSide(
                      color: palette.primary.withValues(alpha: 0.15))),
            ),
            child: SafeArea(
              top: false,
              child: Row(children: [
                Expanded(
                  child: TextField(
                    controller: _input,
                    enabled: !_typing,
                    style: TextStyle(color: palette.text),
                    decoration: InputDecoration(
                      hintText: 'Pregunta o enseña algo…',
                      hintStyle: TextStyle(
                          color: palette.text.withValues(alpha: 0.45)),
                      filled: true,
                      fillColor: palette.background.withValues(alpha: 0.5),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                    ),
                    onSubmitted: (_) => _send(),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _typing ? null : () => _send(),
                  style: FilledButton.styleFrom(
                    backgroundColor: palette.primary,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(14),
                  ),
                  child: const Icon(Icons.send_rounded, size: 20),
                ),
              ]),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _bubble(_Msg m, AppPalette palette) {
    return Align(
      alignment: m.fromPet ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        constraints:
            BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.78),
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(m.fromPet ? 4 : 18),
            bottomRight: Radius.circular(m.fromPet ? 18 : 4),
          ),
          gradient: m.fromPet
              ? null
              : LinearGradient(colors: [
                  palette.primary.withValues(alpha: 0.5),
                  palette.primary.withValues(alpha: 0.25),
                ]),
          color: m.fromPet ? palette.surface : null,
          border: Border.all(
              color: (m.fromPet ? palette.secondary : palette.primary)
                  .withValues(alpha: 0.2)),
          boxShadow: [
            BoxShadow(
                color: palette.primary.withValues(alpha: 0.06),
                blurRadius: 8,
                offset: const Offset(0, 2)),
          ],
        ),
        child: Text(m.text,
            style: TextStyle(
                color: palette.text, height: 1.45, fontSize: 14)),
      ),
    );
  }
}

class _Msg {
  final bool fromPet;
  final String text;
  _Msg({required this.fromPet, required this.text});
}
