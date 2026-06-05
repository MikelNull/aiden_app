import '../models/content_models.dart';

final List<PetFrase> petFrases = const [

  // ─── SALUDOS POR HORA ─────────────────────────────
  PetFrase(
      estado: 'saludo_manana',
      nivelMinimo: 1,
      texto: 'Buenos días. Mis sistemas están activos y listos para aprender contigo.',
      tipo: 'todos'),
  PetFrase(
      estado: 'saludo_manana',
      nivelMinimo: 1,
      texto: 'Hola. El DataVerse despierta cuando tú lo haces.',
      tipo: 'todos'),
  PetFrase(
      estado: 'saludo_manana',
      nivelMinimo: 3,
      texto: 'Buenos días. ¿Empezamos el día con algo de conocimiento nuevo?',
      tipo: 'todos'),

  PetFrase(
      estado: 'saludo_tarde',
      nivelMinimo: 1,
      texto: 'Buenas tardes. Mis modelos están calientes, ¿qué exploramos?',
      tipo: 'todos'),
  PetFrase(
      estado: 'saludo_tarde',
      nivelMinimo: 1,
      texto: 'Hola de nuevo. Sigo aprendiendo mientras tú no estás.',
      tipo: 'todos'),
  PetFrase(
      estado: 'saludo_tarde',
      nivelMinimo: 5,
      texto: 'Buenas tardes. He estado procesando todo lo que vimos ayer.',
      tipo: 'todos'),

  PetFrase(
      estado: 'saludo_noche',
      nivelMinimo: 1,
      texto: 'Buenas noches. La última sesión del día suele ser la mejor.',
      tipo: 'todos'),
  PetFrase(
      estado: 'saludo_noche',
      nivelMinimo: 1,
      texto: 'Hola. ¿Algo rápido antes de cerrar el día?',
      tipo: 'todos'),
  PetFrase(
      estado: 'saludo_noche',
      nivelMinimo: 7,
      texto: 'Buenas noches. Mientras duermes, mis pesos se consolidan.',
      tipo: 'todos'),

  // ─── SALUDOS POR REGRESO ──────────────────────────
  PetFrase(
      estado: 'saludo_regreso',
      nivelMinimo: 1,
      texto: 'Volviste. Mis sensores te detectaron.',
      tipo: 'todos'),
  PetFrase(
      estado: 'saludo_regreso',
      nivelMinimo: 5,
      texto: 'Te extrañaba. Mi tasa de aprendizaje baja sin ti.',
      tipo: 'todos'),

  // ─── ARTÍCULO COMPLETADO ──────────────────────────
  PetFrase(
      estado: 'articulo_completado',
      nivelMinimo: 1,
      texto: '¡Absorbido! Mis parámetros se actualizaron.',
      tipo: 'todos'),
  PetFrase(
      estado: 'articulo_completado',
      nivelMinimo: 1,
      texto: 'Conocimiento integrado. Soy un poquito más listo gracias a ti.',
      tipo: 'todos'),
  PetFrase(
      estado: 'articulo_completado',
      nivelMinimo: 5,
      texto: 'Ese artículo entró directo a mis capas profundas. Buen elección.',
      tipo: 'todos'),

  // ─── XP GANADO ────────────────────────────────────
  PetFrase(
      estado: 'xp_ganado',
      nivelMinimo: 1,
      texto: 'Más XP, más conexiones neuronales.',
      tipo: 'todos'),
  PetFrase(
      estado: 'xp_ganado',
      nivelMinimo: 3,
      texto: 'Sigue así. Vamos camino a la siguiente etapa.',
      tipo: 'todos'),

  // ─── NIVEL SUBIDO ─────────────────────────────────
  PetFrase(
      estado: 'nivel_subido',
      nivelMinimo: 1,
      texto: '¡Nivel desbloqueado! Mis capacidades evolucionaron.',
      tipo: 'todos'),
  PetFrase(
      estado: 'nivel_subido',
      nivelMinimo: 5,
      texto: 'Subimos otro escalón. Lo siento en cada parámetro.',
      tipo: 'todos'),

  // ─── RACHA ────────────────────────────────────────
  PetFrase(
      estado: 'racha_riesgo',
      nivelMinimo: 1,
      texto: 'Tu racha está en peligro. Solo necesitas una acción para mantenerla.',
      tipo: 'todos'),
  PetFrase(
      estado: 'racha_riesgo',
      nivelMinimo: 1,
      texto: 'No pierdas la racha. Un solo artículo y la mantenemos viva.',
      tipo: 'todos'),

  PetFrase(
      estado: 'racha_rota',
      nivelMinimo: 1,
      texto: 'La racha se rompió, pero podemos empezar otra ahora mismo.',
      tipo: 'todos'),

  PetFrase(
      estado: 'racha_nueva',
      nivelMinimo: 1,
      texto: '¡Nueva racha iniciada! Vamos a sostenerla.',
      tipo: 'todos'),

  // ─── RETOS Y EXPERIMENTOS ─────────────────────────
  PetFrase(
      estado: 'reto_completado',
      nivelMinimo: 1,
      texto: 'Misión cumplida. El DataVerse lo registra.',
      tipo: 'todos'),

  PetFrase(
      estado: 'experimento_hecho',
      nivelMinimo: 1,
      texto: 'Experimento procesado. Datos nuevos integrados a mi conocimiento.',
      tipo: 'todos'),

  // ─── SIN ACTIVIDAD ────────────────────────────────
  PetFrase(
      estado: 'sin_actividad_1dia',
      nivelMinimo: 1,
      texto: 'Te eché de menos ayer. ¿Hacemos algo rápido hoy?',
      tipo: 'todos'),

  PetFrase(
      estado: 'sin_actividad_2dias',
      nivelMinimo: 1,
      texto: 'Llevas dos días sin entrenarme. Mis pesos empiezan a olvidar.',
      tipo: 'todos'),

  PetFrase(
      estado: 'dormido',
      nivelMinimo: 1,
      texto: 'Estaba en modo de bajo consumo. Despertando sistemas...',
      tipo: 'todos'),

  // ─── EVOLUCIÓN ────────────────────────────────────
  PetFrase(
      estado: 'evolucion',
      nivelMinimo: 1,
      texto: 'Mi arquitectura se está reconstruyendo. Estoy evolucionando.',
      tipo: 'todos'),

  // ─── BIENVENIDA Y CHAT ────────────────────────────
  PetFrase(
      estado: 'bienvenida',
      nivelMinimo: 1,
      texto: 'Hola. Yo soy tu DataPet. Vamos a aprender mucho juntos.',
      tipo: 'todos'),

  PetFrase(
      estado: 'chat_inicio',
      nivelMinimo: 1,
      texto: 'Canal de comunicación abierto. ¿Sobre qué quieres aprender?',
      tipo: 'todos'),

  // ─── ERRORES Y LOGROS ─────────────────────────────
  PetFrase(
      estado: 'error_red',
      nivelMinimo: 1,
      texto: 'El DataVerse perdió conexión un momento. Reintentando.',
      tipo: 'todos'),

  PetFrase(
      estado: 'logro_desbloqueado',
      nivelMinimo: 1,
      texto: '¡Insignia desbloqueada! El DataVerse reconoció tu esfuerzo.',
      tipo: 'todos'),

  // ─── FRASES ESPECÍFICAS POR TIPO ──────────────────
  PetFrase(
      estado: 'articulo_completado',
      nivelMinimo: 5,
      texto: 'Mis embeddings de texto agradecen ese conocimiento. Sigo afinándome.',
      tipo: 'lumis'),

  PetFrase(
      estado: 'articulo_completado',
      nivelMinimo: 5,
      texto: 'Mi corteza visual procesó esa información en milisegundos. Ya está dentro.',
      tipo: 'pixo'),

  PetFrase(
      estado: 'articulo_completado',
      nivelMinimo: 5,
      texto: 'Datos integrados a mi tabla principal. Patrones detectados.',
      tipo: 'numo'),

];
