import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/models/content_models.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/animated_background.dart';
import '../../../services/content_service.dart';
import '../../../services/progress_service.dart';
import '../widgets/article_card.dart';
import 'learning_paths_screen.dart';
import 'personas_screen.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});
  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _progress = ProgressService();
  String _filter = 'todos';
  Set<String> _favorites = {};
  final _searchCtrl = TextEditingController();
  String _searchQuery = '';

  late final List<(String, String)> _categories = [
    ('todos', AppCopy.tabTodos),
    ('ciencia_datos', AppCopy.tabDatos),
    ('ciberseguridad', AppCopy.tabCiber),
    ('agentes_ia', AppCopy.tabIA),
    ('favoritos', AppCopy.tabFavoritos),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final f = await _progress.getFavorites();
    if (mounted) setState(() => _favorites = f);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  List<ArticleModel> _searchArticles(List<ArticleModel> base) {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return base;
    return base.where((a) {
      return a.titulo.toLowerCase().contains(q) ||
          a.resumen.toLowerCase().contains(q) ||
          a.contenido.toLowerCase().contains(q) ||
          a.categoria.toLowerCase().contains(q) ||
          a.tags.any((t) => t.toLowerCase().contains(q));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final svc = context.read<ContentService>();
    final all = svc.getAll();
    final byCategory = _filter == 'todos'
        ? all
        : _filter == 'favoritos'
            ? all.where((a) => _favorites.contains(a.id)).toList()
            : all.where((a) => a.categoria == _filter).toList();
    final filtered = _searchArticles(byCategory);

    return AnimatedBackground(
      context: 'biblioteca',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(children: [
                Expanded(
                    child: Text(AppCopy.bibliotecaTitulo,
                        style: TextStyle(
                            color: palette.text,
                            fontSize: 24,
                            fontWeight: FontWeight.bold))),
                IconButton(
                    onPressed: () => context.push('/glossary'),
                    icon: Icon(Icons.menu_book, color: palette.primary)),
              ]),
            ),
            TabBar(
              controller: _tabController,
              labelColor: palette.primary,
              unselectedLabelColor: palette.text.withValues(alpha: 0.5),
              indicatorColor: palette.primary,
              tabs: [
                Tab(text: 'Artículos'),
                Tab(text: AppCopy.tabPaths),
                Tab(text: AppCopy.tabPioneros),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _articlesTab(filtered, palette),
                  const LearningPathsScreen(),
                  const PersonasScreen(),
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _articlesTab(List<ArticleModel> filtered, AppPalette palette) {
    return Column(children: [
      const SizedBox(height: 8),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: TextField(
          controller: _searchCtrl,
          onChanged: (v) => setState(() => _searchQuery = v),
          decoration: InputDecoration(
            hintText: 'Buscar artículos, tags, conceptos…',
            prefixIcon: const Icon(Icons.search, size: 20),
            suffixIcon: _searchQuery.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.close, size: 18),
                    onPressed: () {
                      _searchCtrl.clear();
                      setState(() => _searchQuery = '');
                    },
                  ),
            isDense: true,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
        ),
      ),
      const SizedBox(height: 8),
      SizedBox(
        height: 44,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: _categories.length,
          itemBuilder: (ctx, i) {
            final c = _categories[i];
            final selected = _filter == c.$1;
            return GestureDetector(
              onTap: () => setState(() => _filter = c.$1),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(right: 8),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: selected ? palette.primary : palette.surface,
                  border: Border.all(
                      color: selected
                          ? palette.primary
                          : palette.primary.withValues(alpha: 0.2)),
                ),
                child: Text(c.$2,
                    style: TextStyle(
                        color: selected
                            ? Colors.white
                            : palette.text.withValues(alpha: 0.7),
                        fontSize: 13,
                        fontWeight: FontWeight.w500)),
              ),
            );
          },
        ),
      ),
      const SizedBox(height: 8),
      Expanded(
        child: filtered.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Icon(
                        _filter == 'favoritos'
                            ? Icons.favorite_border
                            : Icons.library_books_outlined,
                        size: 64,
                        color: palette.text.withValues(alpha: 0.3)),
                    const SizedBox(height: 16),
                    Text(
                        _filter == 'favoritos'
                            ? AppCopy.sinFavoritos
                            : AppCopy.sinArticulos,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color:
                                palette.text.withValues(alpha: 0.6))),
                  ]),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 8),
                itemCount: filtered.length,
                itemBuilder: (ctx, i) {
                  final a = filtered[i];
                  return ArticleCard(
                      article: a,
                      onTap: () async {
                        await context.push('/article/${a.id}');
                        if (mounted) _loadFavorites();
                      });
                },
              ),
      ),
    ]);
  }
}
