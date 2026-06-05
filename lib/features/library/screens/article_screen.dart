import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/data/app_copy.dart';
import '../../../core/models/content_models.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/code_block.dart';
import '../../../services/content_service.dart';
import '../../../services/pet_stats_service.dart';
import '../../../services/progress_service.dart';
import '../../pet/controllers/pet_controller.dart';

class ArticleScreen extends StatefulWidget {
  final String articleId;
  const ArticleScreen({super.key, required this.articleId});
  @override
  State<ArticleScreen> createState() => _ArticleScreenState();
}

class _ArticleScreenState extends State<ArticleScreen> {
  final _progress = ProgressService();
  double _scrollProgress = 0;
  bool _quizOpened = false;
  bool _xpGranted = false;
  bool _isFavorite = false;
  final _scrollCtrl = ScrollController();

  ArticleModel? get _article =>
      context.read<ContentService>().getById(widget.articleId);

  @override
  void initState() {
    super.initState();
    _scrollCtrl.addListener(_onScroll);
    _loadFavorite();
  }

  Future<void> _loadFavorite() async {
    final fav = await _progress.isFavorite(widget.articleId);
    if (mounted) setState(() => _isFavorite = fav);
  }

  Future<void> _toggleFavorite() async {
    final added = await _progress.toggleFavorite(widget.articleId);
    if (!mounted) return;
    setState(() => _isFavorite = added);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(added
          ? AppCopy.favoritoAgregado
          : AppCopy.favoritoEliminado),
      duration: const Duration(seconds: 2),
    ));
  }

  void _onScroll() {
    final max = _scrollCtrl.position.maxScrollExtent;
    if (max <= 0) return;
    setState(() =>
        _scrollProgress = (_scrollCtrl.offset / max).clamp(0.0, 1.0));
  }

  Future<void> _openQuizOrComplete() async {
    if (_quizOpened) return;
    _quizOpened = true;
    final article = _article;
    if (article == null) return;
    await _progress.markArticleRead(article.id);
    if (!mounted) return;
    if (article.quiz.isNotEmpty) {
      await context.push('/quiz', extra: article.quiz);
      if (!mounted) return;
      await _grantBaseXpIfNotGranted(article);
    } else {
      await _grantBaseXpIfNotGranted(article);
    }
    if (mounted) {
      _showCompleteDialog(article);
    }
  }

  Future<void> _grantBaseXpIfNotGranted(ArticleModel article) async {
    if (_xpGranted) return;
    _xpGranted = true;
    final petCtrl = context.read<PetController>();
    final stats = context.read<PetStatsService>();
    await stats.onArticleRead(petCtrl);
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    final result =
        await petCtrl.addXP(amount: article.xpReward, userId: uid);
    if (!mounted) return;
    if (result.evolvedToStage != null) {
      context.push('/evolution', extra: {
        'from': result.evolvedFromStage,
        'to': result.evolvedToStage,
        'petTipo': petCtrl.pet?.tipo ?? 'lumis',
      });
    }
  }

  void _showCompleteDialog(ArticleModel article) {
    final palette = context.read<ThemeProvider>().palette;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: palette.surface,
        title: Text(AppCopy.articuloCompleto,
            textAlign: TextAlign.center,
            style: TextStyle(color: palette.text)),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('+${article.xpReward} XP',
              style: TextStyle(
                  color: palette.primary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.center),
        ]),
        actions: [
          TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                if (mounted) context.pop();
              },
              child: Text(AppCopy.quizBotonContinuar)),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  Widget _chip(String label, Color color) => Container(
        margin: const EdgeInsets.only(bottom: 4),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: color.withValues(alpha: 0.12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Text(label,
            style: TextStyle(
                color: color, fontSize: 12, fontWeight: FontWeight.w500)),
      );

  Widget _renderParagraph(String text, AppPalette palette) {
    if (text.startsWith('```')) {
      final firstLine = RegExp(r'^```(\w*)').firstMatch(text);
      final lang = firstLine?.group(1) ?? '';
      final code = text
          .replaceAll(RegExp(r'^```\w*\n?'), '')
          .replaceAll('```', '');
      return CodeBlock(code: code.trim(), language: lang, palette: palette);
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: _parseMarkdown(text, palette),
    );
  }

  Widget _parseMarkdown(String text, AppPalette palette) {
    final lines = text.split('\n');
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: lines.map((line) {
          if (line.startsWith('## ')) {
            return Padding(
                padding: const EdgeInsets.only(bottom: 8, top: 4),
                child: Text(line.substring(3),
                    style: TextStyle(
                        color: palette.text,
                        fontSize: 18,
                        fontWeight: FontWeight.bold)));
          }
          if (line.startsWith('**') && line.endsWith('**')) {
            return Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(line.replaceAll('**', ''),
                    style: TextStyle(
                        color: palette.secondary,
                        fontWeight: FontWeight.bold)));
          }
          if (line.startsWith('- ')) {
            return Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(children: [
                  Text(' • ', style: TextStyle(color: palette.primary)),
                  Expanded(
                      child: Text(line.substring(2),
                          style: TextStyle(
                              color: palette.text.withValues(alpha: 0.85),
                              height: 1.5))),
                ]));
          }
          return Text(line,
              style: TextStyle(
                  color: palette.text.withValues(alpha: 0.85),
                  height: 1.7,
                  fontSize: 14));
        }).toList());
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeProvider>().palette;
    final article = _article;
    if (article == null) {
      return Scaffold(
        backgroundColor: palette.background,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios)),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.article_outlined,
                  size: 64, color: palette.text.withValues(alpha: 0.4)),
              const SizedBox(height: 16),
              Text('Artículo no disponible',
                  style: TextStyle(color: palette.text)),
            ]),
          ),
        ),
      );
    }

    final paragraphs = article.contenido
        .split('\n\n')
        .where((p) => p.trim().isNotEmpty)
        .toList();

    return Scaffold(
      backgroundColor: palette.background,
      body: Column(children: [
        LinearProgressIndicator(
          value: _scrollProgress,
          minHeight: 3,
          backgroundColor: palette.surface,
          valueColor: AlwaysStoppedAnimation(palette.primary),
        ),
        Expanded(
          child: CustomScrollView(
            controller: _scrollCtrl,
            slivers: [
              SliverAppBar(
                expandedHeight: 160,
                pinned: true,
                backgroundColor: palette.background,
                leading: IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.arrow_back_ios,
                        color: Colors.white)),
                actions: [
                  IconButton(
                    onPressed: _toggleFavorite,
                    icon: Icon(
                      _isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: _isFavorite ? Colors.redAccent : Colors.white,
                    ),
                    tooltip: _isFavorite
                        ? 'Quitar de favoritos'
                        : 'Guardar en favoritos',
                  ),
                  IconButton(
                    onPressed: () => Share.share(
                        'Aprendí sobre "${article.titulo}" en AIDEN'),
                    icon: const Icon(Icons.share, color: Colors.white),
                    tooltip: 'Compartir',
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(article.titulo,
                      style: const TextStyle(fontSize: 14),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          palette
                              .categoryColor(article.categoria)
                              .withValues(alpha: 0.5),
                          palette.background,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(spacing: 8, children: [
                          _chip(
                              article.categoria.replaceAll('_', ' '),
                              palette.categoryColor(article.categoria)),
                          if (article.tiempoLecturaMin > 0)
                            _chip(
                                '${article.tiempoLecturaMin} ${AppCopy.tiempoLectura}',
                                palette.text.withValues(alpha: 0.5)),
                          _chip(
                              '+${article.xpReward} XP', palette.primary),
                        ]),
                        const SizedBox(height: 20),
                        if (article.resumen.isNotEmpty) ...[
                          Text(article.resumen,
                              style: TextStyle(
                                  color:
                                      palette.text.withValues(alpha: 0.7),
                                  fontStyle: FontStyle.italic,
                                  fontSize: 15,
                                  height: 1.5)),
                          const SizedBox(height: 20),
                        ],
                        ...paragraphs.map(
                            (p) => _renderParagraph(p, palette)),
                        if (article.curiosidad.isNotEmpty) ...[
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: palette.secondary
                                  .withValues(alpha: 0.1),
                              border: Border(
                                  left: BorderSide(
                                      color: palette.secondary, width: 3)),
                            ),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Sabías que',
                                      style: TextStyle(
                                          color: palette.secondary,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 1)),
                                  const SizedBox(height: 6),
                                  Text(article.curiosidad,
                                      style: TextStyle(
                                          color: palette.text,
                                          height: 1.5)),
                                ]),
                          ),
                        ],
                        const SizedBox(height: 32),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: _xpGranted
                                ? null
                                : _openQuizOrComplete,
                            icon: Icon(article.quiz.isEmpty
                                ? Icons.check_circle
                                : Icons.quiz),
                            label: Text(article.quiz.isEmpty
                                ? AppCopy.botonMarcarCompleto
                                : 'Hacer quiz'),
                            style: FilledButton.styleFrom(
                                backgroundColor: palette.primary,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 14)),
                          ),
                        ),
                        if (article.quiz.isNotEmpty)
                          Center(
                            child: TextButton(
                                onPressed: _xpGranted
                                    ? null
                                    : () async {
                                        if (_quizOpened) return;
                                        _quizOpened = true;
                                        await _progress
                                            .markArticleRead(article.id);
                                        if (!mounted) return;
                                        await _grantBaseXpIfNotGranted(
                                            article);
                                        if (mounted) {
                                          _showCompleteDialog(article);
                                        }
                                      },
                                child: Text(AppCopy.botonSaltarQuiz,
                                    style: TextStyle(
                                        color: palette.text
                                            .withValues(alpha: 0.6)))),
                          ),
                        const SizedBox(height: 80),
                      ]),
                ),
              ),
            ],
          ),
        ),
      ]),
    );
  }
}
