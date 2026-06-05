import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/data/app_copy.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _ctrl = PageController();
  int _page = 0;

  List<({String titulo, String desc, String boton, IconData icon})> get _pages =>
      [
        (
          titulo: AppCopy.onbTitulo1,
          desc: AppCopy.onbDesc1,
          boton: AppCopy.onbBoton1,
          icon: Icons.auto_awesome,
        ),
        (
          titulo: AppCopy.onbTitulo2,
          desc: AppCopy.onbDesc2,
          boton: AppCopy.onbBoton2,
          icon: Icons.psychology,
        ),
        (
          titulo: AppCopy.onbTitulo3,
          desc: AppCopy.onbDesc3,
          boton: AppCopy.onbBoton3,
          icon: Icons.rocket_launch,
        ),
      ];

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _next() {
    if (_page >= _pages.length - 1) {
      context.go('/register');
    } else {
      _ctrl.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A1A),
      body: SafeArea(
        child: Column(children: [
          Align(
            alignment: Alignment.topRight,
            child: TextButton(
                onPressed: () => context.go('/register'),
                child: Text(AppCopy.onbSaltar,
                    style: const TextStyle(color: Color(0xFF9090B0)))),
          ),
          Expanded(
            child: PageView.builder(
              controller: _ctrl,
              onPageChanged: (i) => setState(() => _page = i),
              itemCount: _pages.length,
              itemBuilder: (ctx, i) {
                final p = _pages[i];
                return Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(colors: [
                              Color(0xFF7B2FFF),
                              Color(0xFF00E5FF)
                            ])),
                        child: Icon(p.icon,
                            size: 56, color: Colors.white),
                      ),
                      const SizedBox(height: 40),
                      Text(p.titulo,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 16),
                      Text(p.desc,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Color(0xFF9090B0),
                              fontSize: 15,
                              height: 1.6)),
                    ],
                  ),
                );
              },
            ),
          ),
          Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                  _pages.length,
                  (i) => AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: _page == i ? 24 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: _page == i
                                ? const Color(0xFF7B2FFF)
                                : const Color(0xFF3A3A5A)),
                      ))),
          Padding(
            padding: const EdgeInsets.all(32),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _next,
                style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF7B2FFF),
                    padding: const EdgeInsets.symmetric(vertical: 16)),
                child: Text(_pages[_page].boton,
                    style: const TextStyle(fontSize: 16)),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
