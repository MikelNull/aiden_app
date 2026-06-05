class PetModel {
  final String id;
  final String userId;
  final String tipo;
  final String nombre;
  final int nivel;
  final int xp;
  final int xpParaSiguienteNivel;
  final int etapaEvolucion;
  final Map<String, int> stats;
  final List<String> historialEntrenamiento;
  final DateTime ultimaActividad;

  PetModel({
    required this.id,
    required this.userId,
    required this.tipo,
    required this.nombre,
    required this.nivel,
    required this.xp,
    required this.xpParaSiguienteNivel,
    required this.etapaEvolucion,
    required this.stats,
    required this.historialEntrenamiento,
    required this.ultimaActividad,
  });

  PetModel copyWith({
    int? xp,
    int? nivel,
    int? xpNeed,
    int? etapa,
    String? nombre,
    Map<String, int>? stats,
  }) {
    return PetModel(
      id: id,
      userId: userId,
      tipo: tipo,
      nombre: nombre ?? this.nombre,
      nivel: nivel ?? this.nivel,
      xp: xp ?? this.xp,
      xpParaSiguienteNivel: xpNeed ?? xpParaSiguienteNivel,
      etapaEvolucion: etapa ?? etapaEvolucion,
      stats: stats ?? this.stats,
      historialEntrenamiento: historialEntrenamiento,
      ultimaActividad: DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'tipo': tipo,
        'nombre': nombre,
        'nivel': nivel,
        'xp': xp,
        'xpParaSiguienteNivel': xpParaSiguienteNivel,
        'etapaEvolucion': etapaEvolucion,
        'stats': stats,
        'historialEntrenamiento': historialEntrenamiento,
        'ultimaActividad': ultimaActividad.toIso8601String(),
      };

  factory PetModel.fromMap(String id, Map<String, dynamic> m) => PetModel(
        id: id,
        userId: m['userId'] ?? '',
        tipo: m['tipo'] ?? 'lumis',
        nombre: m['nombre'] ?? '',
        nivel: (m['nivel'] as int?) ?? 1,
        xp: (m['xp'] as int?) ?? 0,
        xpParaSiguienteNivel:
            (m['xpParaSiguienteNivel'] as int?) ?? 100,
        etapaEvolucion: (m['etapaEvolucion'] as int?) ?? 1,
        stats: ((m['stats'] as Map?)?.map(
                (k, v) => MapEntry(k.toString(), (v as int?) ?? 0))) ??
            const {'conocimiento': 50, 'precision': 50, 'datos': 50},
        historialEntrenamiento:
            ((m['historialEntrenamiento'] as List?) ?? const [])
                .map((e) => e.toString())
                .toList(),
        ultimaActividad: DateTime.tryParse(
                m['ultimaActividad']?.toString() ?? '') ??
            DateTime.now(),
      );
}
