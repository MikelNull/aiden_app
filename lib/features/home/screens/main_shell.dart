import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/theme_provider.dart';

class MainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const MainShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
            color: palette.navBar,
            border:
                Border(top: BorderSide(color: palette.surface, width: 1))),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(5, (i) {
                final icons = [
                  Icons.home_outlined,
                  Icons.library_books_outlined,
                  Icons.science_outlined,
                  Icons.emoji_events_outlined,
                  Icons.person_outline,
                ];
                final labels = ['Home', 'Biblio', 'Lab', 'Retos', 'Perfil'];
                final selected = navigationShell.currentIndex == i;
                return Expanded(
                  child: InkWell(
                    onTap: () => navigationShell.goBranch(i,
                        initialLocation:
                            i == navigationShell.currentIndex),
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(icons[i],
                              size: 22,
                              color: selected
                                  ? palette.primary
                                  : palette.text.withValues(alpha: 0.5)),
                          const SizedBox(height: 2),
                          Text(labels[i],
                              style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: selected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  color: selected
                                      ? palette.primary
                                      : palette.text.withValues(alpha: 0.5))),
                        ]),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
