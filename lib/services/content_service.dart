import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/data/articles_data.dart';
import '../core/data/daily_facts_data.dart';
import '../core/data/glossary_data.dart';
import '../core/data/learning_paths_data.dart';
import '../core/data/personas_data.dart';
import '../core/data/pet_phrases_data.dart';
import '../core/models/content_models.dart';

class ContentService {
  static final _rand = Random();

  // ── Artículos ──────────────────────────────────────
  List<ArticleModel> getAll() => List.unmodifiable(allArticles);

  List<ArticleModel> getByCategoria(String cat) =>
      allArticles.where((a) => a.categoria == cat).toList();

  List<ArticleModel> getByNivel(String nivel) =>
      allArticles.where((a) => a.nivel == nivel).toList();

  List<ArticleModel> search(String query) {
    if (query.trim().isEmpty) return getAll();
    final q = query.toLowerCase();
    return allArticles.where((a) {
      return a.titulo.toLowerCase().contains(q) ||
          a.resumen.toLowerCase().contains(q) ||
          a.contenido.toLowerCase().contains(q) ||
          a.tags.any((t) => t.toLowerCase().contains(q));
    }).toList();
  }

  ArticleModel? getById(String id) {
    for (final a in allArticles) {
      if (a.id == id) return a;
    }
    return null;
  }

  List<ArticleModel> getRelacionados(String articleId) {
    final art = getById(articleId);
    if (art == null) return [];
    return art.articulosRelacionados
        .map(getById)
        .whereType<ArticleModel>()
        .toList();
  }

  List<ArticleModel> getRecomendados(
      String petTipo, List<String> completados) {
    const petCategoria = {
      'lumis': 'agentes_ia',
      'pixo': 'agentes_ia',
      'numo': 'ciencia_datos',
    };
    final preferida = petCategoria[petTipo];
    final disponibles =
        allArticles.where((a) => !completados.contains(a.id)).toList();
    if (disponibles.isEmpty) return [];
    disponibles.sort((a, b) {
      final pa = a.categoria == preferida ? 0 : 1;
      final pb = b.categoria == preferida ? 0 : 1;
      if (pa != pb) return pa.compareTo(pb);
      return a.tiempoLecturaMin.compareTo(b.tiempoLecturaMin);
    });
    return disponibles.take(5).toList();
  }

  // ── Glosario ───────────────────────────────────────
  List<GlosarioItem> getGlosario() => List.unmodifiable(allTerminos);

  List<GlosarioItem> getDesbloqueados(int nivelUsuario) =>
      allTerminos.where((t) => t.nivelRequerido <= nivelUsuario).toList();

  GlosarioItem? getTermino(String id) {
    for (final t in allTerminos) {
      if (t.id == id) return t;
    }
    return null;
  }

  List<GlosarioItem> searchGlosario(String query) {
    if (query.trim().isEmpty) return getGlosario();
    final q = query.toLowerCase();
    return allTerminos.where((t) {
      return t.termino.toLowerCase().contains(q) ||
          t.terminoIngles.toLowerCase().contains(q) ||
          t.definicionCorta.toLowerCase().contains(q);
    }).toList();
  }

  // ── Dato del día ───────────────────────────────────
  DatoDelDia? getDatoDelDia() {
    if (datosDiarios.isEmpty) return null;
    final dayOfYear = _dayOfYear(DateTime.now());
    final idx = dayOfYear % datosDiarios.length;
    return datosDiarios[idx];
  }

  static int _dayOfYear(DateTime d) {
    final start = DateTime(d.year, 1, 1);
    return d.difference(start).inDays + 1;
  }

  // ── Frases del pet ─────────────────────────────────
  String getFrase(String estado, int nivelPet, String tipoPet) {
    final candidatas = petFrases.where((f) {
      final tipoOk = f.tipo == 'todos' || f.tipo == tipoPet;
      return f.estado == estado && f.nivelMinimo <= nivelPet && tipoOk;
    }).toList();
    if (candidatas.isEmpty) return '';
    return candidatas[_rand.nextInt(candidatas.length)].texto;
  }

  // ── Learning Paths ─────────────────────────────────
  List<LearningPath> getAllPaths() => List.unmodifiable(learningPaths);

  LearningPath? getPathById(String id) {
    for (final p in learningPaths) {
      if (p.id == id) return p;
    }
    return null;
  }

  double getPathProgress(String pathId, List<String> articulosCompletados) {
    final path = getPathById(pathId);
    if (path == null || path.articulosEnOrden.isEmpty) return 0.0;
    final done = path.articulosEnOrden
        .where((id) => articulosCompletados.contains(id))
        .length;
    return done / path.articulosEnOrden.length;
  }

  // ── Personajes ─────────────────────────────────────
  List<PersonajeHistorico> getAllPersonajes() =>
      List.unmodifiable(personajes);

  PersonajeHistorico? getPersonaje(String id) {
    for (final p in personajes) {
      if (p.id == id) return p;
    }
    return null;
  }

  // ── Quiz ───────────────────────────────────────────
  List<QuizPregunta> getQuizParaArticulo(String articuloId) {
    final art = getById(articuloId);
    return art?.quiz ?? const [];
  }

  // ── Daily engagement ───────────────────────────────
  static const _dailyKey = 'daily_action_done';

  Future<bool> completoAccionHoy(String userId) async {
    final p = await SharedPreferences.getInstance();
    final today = _todayKey();
    final last = p.getString('${_dailyKey}_$userId');
    return last == today;
  }

  Future<void> marcarAccionHoy(String userId) async {
    final p = await SharedPreferences.getInstance();
    await p.setString('${_dailyKey}_$userId', _todayKey());
  }

  static String _todayKey() {
    final d = DateTime.now();
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }
}
