import 'package:cloud_firestore/cloud_firestore.dart';

class RemoteBanner {
  final String titulo;
  final String descripcion;
  final String? articuloId;
  final String? colorHex;

  const RemoteBanner({
    required this.titulo,
    required this.descripcion,
    this.articuloId,
    this.colorHex,
  });

  factory RemoteBanner.fromMap(Map<String, dynamic> data) {
    return RemoteBanner(
      titulo: (data['titulo'] ?? '') as String,
      descripcion: (data['descripcion'] ?? '') as String,
      articuloId: data['articuloId'] as String?,
      colorHex: data['colorHex'] as String?,
    );
  }
}

/// Lee un banner destacado actualizable remotamente desde Firestore.
/// Documento esperado: collection('config').doc('featured_banner') con
/// campos `titulo`, `descripcion`, `articuloId`, `colorHex`, `activo`.
class RemoteBannerService {
  final _db = FirebaseFirestore.instance;

  Future<RemoteBanner?> getActive() async {
    try {
      final doc =
          await _db.collection('config').doc('featured_banner').get();
      if (!doc.exists) return null;
      final data = doc.data();
      if (data == null) return null;
      if (data['activo'] != true) return null;
      return RemoteBanner.fromMap(data);
    } catch (_) {
      return null;
    }
  }
}
