import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Almacena datos que el usuario "enseña" a su DataPet en el chat.
class PetMemoryService {
  static const _key = 'pet_memory_v1';

  Future<Map<String, String>> getAll() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_key);
    if (raw == null) return {};
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      return m.map((k, v) => MapEntry(k, v.toString()));
    } catch (_) {
      return {};
    }
  }

  Future<void> remember(String key, String value) async {
    final all = await getAll();
    all[key] = value.trim();
    final p = await SharedPreferences.getInstance();
    await p.setString(_key, jsonEncode(all));
  }

  /// Detecta frases tipo "mi color favorito es azul" y las guarda.
  Future<String?> tryLearnFromMessage(String msg) async {
    final t = msg.toLowerCase().trim();
    final patterns = <RegExp, String>{
      RegExp(r'mi color favorito es (.+)'):
          'color_favorito',
      RegExp(r'me llamo (.+)'):
          'nombre_humano',
      RegExp(r'mi comida favorita es (.+)'):
          'comida_favorita',
      RegExp(r'mi hobby es (.+)'):
          'hobby',
      RegExp(r'mi meta es (.+)'):
          'meta',
      RegExp(r'mi animal favorito es (.+)'):
          'animal_favorito',
      RegExp(r'recuerda que (.+)'):
          'nota',
    };
    for (final e in patterns.entries) {
      final m = e.key.firstMatch(t);
      if (m != null && m.groupCount >= 1) {
        final val = m.group(1)!.trim();
        if (val.length > 2 && val.length < 80) {
          await remember(e.value, val);
          return _ack(e.value, val);
        }
      }
    }
    return null;
  }

  String _ack(String key, String val) => switch (key) {
        'color_favorito' =>
          '¡Anotado! Tu color favorito es $val. Lo recordaré 🎨',
        'nombre_humano' => 'Encantado, $val. Guardaré tu nombre.',
        'comida_favorita' => 'Mmm, $val suena bien. Lo tengo en memoria.',
        'hobby' => 'Qué cool que te guste $val. Aprenderé contigo.',
        'meta' => 'Tu meta "$val" me inspira. Vamos a lograrla juntos.',
        'animal_favorito' => 'Los $val son geniales. Lo recordaré.',
        _ => 'Guardado en mi memoria: "$val".',
      };

  Future<String?> recall(String topic) async {
    final all = await getAll();
    if (all.isEmpty) return null;
    final t = topic.toLowerCase();
    if (t.contains('color') && all.containsKey('color_favorito')) {
      return 'Recuerdo que tu color favorito es ${all['color_favorito']}.';
    }
    if ((t.contains('cómo me llamo') || t.contains('mi nombre')) &&
        all.containsKey('nombre_humano')) {
      return 'Te llamas ${all['nombre_humano']}.';
    }
    if (t.contains('meta') && all.containsKey('meta')) {
      return 'Tu meta es: ${all['meta']}.';
    }
    if (t.contains('recuerdas') || t.contains('qué sabes de mí')) {
      final parts = all.entries
          .map((e) => '• ${_label(e.key)}: ${e.value}')
          .join('\n');
      return 'Esto sé de ti:\n$parts';
    }
    return null;
  }

  String _label(String k) => switch (k) {
        'color_favorito' => 'Color favorito',
        'nombre_humano' => 'Tu nombre',
        'comida_favorita' => 'Comida favorita',
        'hobby' => 'Hobby',
        'meta' => 'Meta',
        'animal_favorito' => 'Animal favorito',
        'nota' => 'Nota',
        _ => k,
      };
}
