import 'dart:math';
import '../../../core/data/app_copy.dart';
import '../../../services/pet_memory_service.dart';

/// Motor de chat simulado tipo IA: intents, contexto del pet, memoria del usuario.
class PetChatEngine {
  static final _r = Random();
  static final _memory = PetMemoryService();

  /// Respuestas rápidas sugeridas según nivel del pet.
  static List<String> quickPrompts(int nivel) => [
        '¿Qué es phishing?',
        'Explícame SQL Injection',
        '¿Cómo protejo mi WiFi?',
        'Recuerda que me gusta programar',
        '¿Qué sabes de mí?',
        if (nivel >= 3) 'Dame un tip de ciberseguridad',
        if (nivel >= 5) '¿Qué es un LLM?',
        'Cuéntame un dato curioso',
      ];

  static Future<ChatResponse> respond({
    required String input,
    required String petTipo,
    required int nivel,
    required int streak,
    required int articlesRead,
  }) async {
    final t = input.toLowerCase().trim();

    // Intentar aprender algo del usuario
    final learned = await _memory.tryLearnFromMessage(input);
    if (learned != null) {
      return ChatResponse(text: learned, mood: 'feliz', xpHint: true);
    }

    // Recuperar memoria
    final recalled = await _memory.recall(t);
    if (recalled != null &&
        (t.contains('recuerda') ||
            t.contains('qué sabes') ||
            t.contains('mi color') ||
            t.contains('mi nombre') ||
            t.contains('cómo me llamo'))) {
      return ChatResponse(text: recalled, mood: 'idle');
    }

    if (t.isEmpty) {
      return ChatResponse(
          text: _pick(AppCopy.chatBienvenida,
              fallback: 'Canal abierto. ¿Qué exploramos?'),
          mood: 'idle');
    }

    // Saludos
    if (_match(t, ['hola', 'hi', 'hey', 'buenas', 'qué tal'])) {
      return ChatResponse(
        text: _greet(petTipo, nivel),
        mood: 'feliz',
        suggestions: ['¿Qué es phishing?', 'Dame un tip', '¿Qué sabes de mí?'],
      );
    }

    if (_match(t, ['adiós', 'chao', 'bye', 'hasta luego'])) {
      return ChatResponse(
          text: _pick(AppCopy.chatDespedida,
              fallback: 'Hasta pronto. Sigue aprendiendo.'),
          mood: 'idle');
    }

    // Identidad del pet
    if (_match(t, ['quién eres', 'quien eres', 'qué eres', 'presentate'])) {
      return ChatResponse(text: _identity(petTipo, nivel), mood: 'idle');
    }

    // Progreso
    if (_match(t, ['mi progreso', 'mi nivel', 'cuánto llevo', 'estadísticas'])) {
      return ChatResponse(
        text:
            'Estás en nivel $nivel conmigo. Has leído $articlesRead artículos y tu racha es de $streak días. ${_encourage(nivel)}',
        mood: 'feliz',
      );
    }

    // Ciberseguridad
    if (_match(t, [
      'phishing',
      'suplantación',
      'correo falso',
      'correo sospechoso'
    ])) {
      return ChatResponse(
        text:
            'Phishing = engañarte para que des datos en sitios falsos. Señales: urgencia, dominios raros, enlaces acortados. Prueba el simulador en Inicio → Phishing.',
        mood: 'pensando',
        suggestions: ['¿Qué es XSS?', 'Tip de contraseñas'],
      );
    }

    if (_match(t, ['sql', 'inyección', 'injection', 'sql injection'])) {
      return ChatResponse(
        text:
            'SQL Injection ocurre cuando la app pega tu texto directo en una consulta SQL. Un atacante puede escribir `admin\' --` y saltarse el login. Defensa: consultas parametrizadas. Lee el artículo cy_007 en Biblioteca → Ciber.',
        mood: 'pensando',
      );
    }

    if (_match(t, ['xss', 'csrf', 'cross-site'])) {
      return ChatResponse(
        text:
            'XSS ejecuta JavaScript malicioso en tu navegador desde un sitio legítimo. CSRF te hace enviar peticiones que no querías. Defensa: sanitizar entradas, cookies HttpOnly, tokens CSRF.',
        mood: 'pensando',
      );
    }

    if (_match(
        t, ['contraseña', 'password', 'clave', 'gestor', 'bitwarden'])) {
      return ChatResponse(
        text:
            'Reglas de oro: 12+ caracteres, únicas por sitio, gestor de contraseñas (Bitwarden), 2FA en email y banco. Prueba el simulador de fortaleza en Inicio.',
        mood: 'idle',
      );
    }

    if (_match(t, ['wifi', 'mitm', 'red pública', 'vpn'])) {
      return ChatResponse(
        text:
            'WiFi público = riesgo MITM. Usa VPN, solo HTTPS, nunca operaciones bancarias en redes abiertas. En casa: WPA3, contraseña larga, WPS desactivado.',
        mood: 'pensando',
      );
    }

    if (_match(t, ['ddos', 'botnet', 'denegación'])) {
      return ChatResponse(
        text:
            'DDoS satura un servicio con tráfico masivo desde botnets. No roba datos, tumba servidores. Defensa: CDN (Cloudflare). Tú: mantén dispositivos actualizados para no ser parte de la botnet.',
        mood: 'pensando',
      );
    }

    if (_match(t, ['owasp', 'vulnerabilidad web', 'top 10'])) {
      return ChatResponse(
        text:
            'OWASP Top 10 = las 10 vulnerabilidades web más comunes: Broken Access Control, Injection, Cryptographic Failures... Es la checklist mínima de cualquier dev web serio.',
        mood: 'pensando',
      );
    }

    // Ciencia de datos
    if (_match(t, ['datos', 'dataset', 'pandas', 'csv', 'estadística'])) {
      return ChatResponse(
        text:
            'Ciencia de datos = extraer patrones de datasets. Pipeline: recopilar → limpiar → explorar → modelar → evaluar. Un buen dataset vale más que un algoritmo complejo.',
        mood: 'idle',
      );
    }

    if (_match(t, ['machine learning', 'ml', 'modelo', 'entrenar', 'overfitting'])) {
      return ChatResponse(
        text:
            'ML aprende patrones de ejemplos. Overfitting = memoriza el entrenamiento pero falla en datos nuevos. Solución: más datos, regularización, validación cruzada.',
        mood: 'pensando',
      );
    }

    // IA
    if (_match(t, ['ia', 'inteligencia artificial', 'chatgpt', 'gpt', 'llm', 'gemini'])) {
      return ChatResponse(
        text:
            'Los LLM predicen el siguiente token basándose en billones de textos. No "piensan": calculan probabilidades. Úsalos como copiloto, verifica datos sensibles y cita fuentes.',
        mood: 'pensando',
      );
    }

    if (_match(t, ['prompt', 'prompting', 'ingeniería de prompts'])) {
      return ChatResponse(
        text:
            'Buen prompt = contexto + rol + formato + ejemplo. Ej: "Actúa como profesor de ciber. Explica phishing en 3 bullets para un adolescente."',
        mood: 'idle',
      );
    }

    // Tips y curiosidades
    if (_match(t, ['tip', 'consejo', 'recomienda', 'dame un tip'])) {
      return ChatResponse(text: _randomTip(), mood: 'feliz');
    }

    if (_match(t, ['dato curioso', 'curiosidad', 'sorpréndeme'])) {
      return ChatResponse(text: _randomCuriosity(), mood: 'feliz');
    }

    // Minijuegos y app
    if (_match(t, ['minijuego', 'juego', 'jugar', 'defend'])) {
      return ChatResponse(
        text:
            'Tienes 5 minijuegos: Phishing, Contraseñas, Defend the Network, Binary Blitz y SQL Spotter. Ve a Retos en la barra inferior o los tiles del Home.',
        mood: 'feliz',
      );
    }

    if (_match(t, ['campaña', 'dataverse', 'misión', 'mundo'])) {
      return ChatResponse(
        text:
            'La Campaña DataVerse tiene 4 mundos narrativos con misiones que te llevan a artículos y experimentos. Se desbloquea en nivel 5.',
        mood: 'idle',
      );
    }

    if (_match(t, ['laboratorio', 'lab', 'experimento', 'python'])) {
      return ChatResponse(
        text:
            'El Lab tiene 8 experimentos: Playground Python, Cifrado César, Hash, Clasificador, Regresión, Frecuencia, Romper César y Mini chatbot. ¡Pruébalos todos!',
        mood: 'idle',
      );
    }

    // Entrenar / enseñar
    if (_match(t, ['enséñame', 'enseñame', 'aprende', 'recuerda que', 'memoriza'])) {
      return ChatResponse(
        text:
            'Puedes enseñarme cosas diciendo por ejemplo:\n• "Mi color favorito es azul"\n• "Me llamo Carlos"\n• "Mi meta es ser pentester"\nLuego pregúntame "¿Qué sabes de mí?"',
        mood: 'feliz',
      );
    }

    // Respuesta por tipo de pet
    if (t.length < 4) {
      return ChatResponse(
          text: '¿Puedes contarme un poco más?', mood: 'pensando');
    }

    return ChatResponse(
      text: _tipoFallback(petTipo, t),
      mood: 'pensando',
      suggestions: quickPrompts(nivel).take(3).toList(),
    );
  }

  static bool _match(String t, List<String> keys) =>
      keys.any((k) => t.contains(k));

  static String _greet(String tipo, int nivel) {
    final base = _pick(AppCopy.chatBienvenida,
        fallback: '¡Hola! Sistemas online.');
    final extra = switch (tipo) {
      'lumis' => ' Hoy podemos explorar lenguaje y texto.',
      'pixo' => ' Mis sensores visuales detectan mucha curiosidad en ti.',
      'numo' => ' Tengo gráficos listos para analizar contigo.',
      _ => '',
    };
    return '$base$extra (Nivel $nivel)';
  }

  static String _identity(String tipo, int nivel) {
    final name = switch (tipo) {
      'lumis' => 'LUMIS, especialista en lenguaje y redes semánticas',
      'pixo' => 'PIXO, ojo cibernético entrenado en visión y seguridad',
      'numo' => 'NUMO, analista de datos y patrones numéricos',
      _ => 'tu DataPet',
    };
    return 'Soy $name. Nivel $nivel. Aprendo contigo cada día leyendo, jugando y experimentando en AIDEN.';
  }

  static String _encourage(int nivel) {
    if (nivel < 3) return '¡Sigue leyendo artículos para subir de nivel!';
    if (nivel < 7) return 'Ya desbloqueaste funciones avanzadas. Impresionante.';
    return 'Eres un experto en formación. Orgulloso de ti.';
  }

  static String _tipoFallback(String tipo, String t) {
    return switch (tipo) {
      'lumis' =>
        'Interesante pregunta sobre "$t". Desde el lenguaje, todo empieza con cómo representamos la información. ¿Quieres que te sugiera un artículo?',
      'pixo' =>
        'Analizo "$t" como una amenaza potencial o oportunidad de aprendizaje. Revisa la biblioteca de Ciberseguridad.',
      'numo' =>
        'Procesando "$t"... Los datos sugieren que un experimento en el Lab te ayudaría. ¿Probamos regresión o frecuencia?',
      _ => _pick(AppCopy.chatNoEntiendo,
          fallback:
              'No tengo certeza sobre eso. Prueba preguntarme sobre phishing, SQL, IA, contraseñas o di "recuerda que..." para enseñarme algo.'),
    };
  }

  static String _randomTip() {
    const tips = [
      'Activa 2FA en tu email antes que en cualquier otra app.',
      'Usa frases de paso de 4+ palabras aleatorias en lugar de Password1!',
      'En WiFi público, asume que alguien te está leyendo.',
      'Actualiza el firmware de tu router: es el dispositivo más olvidado.',
      'Lee URLs de derecha a izquierda: el dominio real está justo antes del primer /.',
      'Un dataset sucio produce un modelo inútil. Limpia antes de entrenar.',
      'Nunca pegues código de ChatGPT en producción sin revisarlo.',
    ];
    return tips[_r.nextInt(tips.length)];
  }

  static String _randomCuriosity() {
    const facts = [
      'El 95% de las brechas empiezan por error humano, no por hackers geniales.',
      'La contraseña "123456" aparece en más de 23 millones de fugas.',
      'Stuxnet fue el primer malware que destruyó hardware físico (centrífugas).',
      'GPT-3 tiene 175 mil millones de parámetros; GPT-4 muchos más.',
      'Mirai botnet usó cámaras con contraseña "admin" para tumbar internet.',
    ];
    return facts[_r.nextInt(facts.length)];
  }

  static String _pick(List<String> list, {required String fallback}) {
    if (list.isEmpty) return fallback;
    return list[_r.nextInt(list.length)];
  }
}

class ChatResponse {
  final String text;
  final String mood;
  final List<String> suggestions;
  final bool xpHint;

  const ChatResponse({
    required this.text,
    this.mood = 'idle',
    this.suggestions = const [],
    this.xpHint = false,
  });
}
