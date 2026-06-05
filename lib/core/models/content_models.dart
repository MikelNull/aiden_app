import 'package:flutter/material.dart';

class ArticleModel {
  final String id;
  final String titulo;
  final String categoria;
  final String nivel;
  final int tiempoLecturaMin;
  final String contenido;
  final String resumen;
  final String curiosidad;
  final List<String> tags;
  final List<String> articulosRelacionados;
  final List<QuizPregunta> quiz;
  final String colorHex;
  bool esFavorito;
  bool estaCompletado;

  ArticleModel({
    required this.id,
    required this.titulo,
    required this.categoria,
    required this.nivel,
    required this.tiempoLecturaMin,
    required this.contenido,
    required this.resumen,
    required this.curiosidad,
    this.tags = const [],
    this.articulosRelacionados = const [],
    this.quiz = const [],
    this.colorHex = '#7B2FFF',
    this.esFavorito = false,
    this.estaCompletado = false,
  });

  Color get color => _parseHex(colorHex);

  int get xpReward {
    final base = tiempoLecturaMin > 0 ? tiempoLecturaMin * 10 : 50;
    return base.clamp(20, 200);
  }
}

class QuizPregunta {
  final String texto;
  final List<String> opciones;
  final int correcta;
  final String explicacion;

  const QuizPregunta({
    required this.texto,
    required this.opciones,
    required this.correcta,
    required this.explicacion,
  });
}

class GlosarioItem {
  final String id;
  final String termino;
  final String terminoIngles;
  final String definicionCorta;
  final String definicionCompleta;
  final String analogia;
  final String ejemplo;
  final int nivelRequerido;
  final String categoria;
  final List<String> articulosRelacionados;
  bool estaDesbloqueado;

  GlosarioItem({
    required this.id,
    required this.termino,
    required this.terminoIngles,
    required this.definicionCorta,
    required this.definicionCompleta,
    required this.analogia,
    required this.ejemplo,
    required this.nivelRequerido,
    required this.categoria,
    this.articulosRelacionados = const [],
    this.estaDesbloqueado = false,
  });
}

class DatoCurioso {
  final int dia;
  final String texto;
  final String categoria;
  final String? articuloRelacionado;

  const DatoCurioso({
    required this.dia,
    required this.texto,
    required this.categoria,
    this.articuloRelacionado,
  });
}

class PetFrase {
  final String estado;
  final int nivelMinimo;
  final String texto;
  final String tipo;

  const PetFrase({
    required this.estado,
    required this.nivelMinimo,
    required this.texto,
    required this.tipo,
  });
}

class DatoDelDia {
  final int dia;
  final String texto;
  final String categoria;
  final String emoji;
  final String? articuloRelacionado;

  const DatoDelDia({
    required this.dia,
    required this.texto,
    required this.categoria,
    required this.emoji,
    this.articuloRelacionado,
  });
}

class LearningPath {
  final String id;
  final String titulo;
  final String descripcion;
  final String categoria;
  final int tiempoTotalMin;
  final List<String> articulosEnOrden;
  final String certificadoTitulo;
  final String colorHex;
  final String icono;

  const LearningPath({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.categoria,
    required this.tiempoTotalMin,
    required this.articulosEnOrden,
    required this.certificadoTitulo,
    required this.colorHex,
    required this.icono,
  });

  Color get color => _parseHex(colorHex);
}

class CampaignWorld {
  final String id;
  final String numero;
  final String titulo;
  final String subtitulo;
  final String narrativa;
  final String colorHex;
  final String icono;
  final int nivelRequerido;
  final List<CampaignMission> misiones;

  const CampaignWorld({
    required this.id,
    required this.numero,
    required this.titulo,
    required this.subtitulo,
    required this.narrativa,
    required this.colorHex,
    required this.icono,
    required this.nivelRequerido,
    required this.misiones,
  });
}

class CampaignMission {
  final String id;
  final String titulo;
  final String descripcion;
  final String articuloId;
  final String? experimentoId;
  final int xpRecompensa;

  const CampaignMission({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.articuloId,
    this.experimentoId,
    this.xpRecompensa = 75,
  });
}

class PersonajeHistorico {
  final String id;
  final String nombre;
  final String periodo;
  final String areaContribucion;
  final String descripcionCorta;
  final String descripcionCompleta;
  final List<String> logros;
  final String fraseIconica;
  final String colorTarjeta;
  final String articuloRelacionado;

  const PersonajeHistorico({
    required this.id,
    required this.nombre,
    required this.periodo,
    required this.areaContribucion,
    required this.descripcionCorta,
    required this.descripcionCompleta,
    required this.logros,
    required this.fraseIconica,
    required this.colorTarjeta,
    required this.articuloRelacionado,
  });

  Color get color => _parseHex(colorTarjeta);
}

Color _parseHex(String hex) {
  var h = hex.replaceAll('#', '').trim();
  if (h.length == 6) h = 'FF$h';
  try {
    return Color(int.parse(h, radix: 16));
  } catch (_) {
    return const Color(0xFF7B2FFF);
  }
}
