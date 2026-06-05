class AppCopy {

  // ── ERRORES DE AUTENTICACIÓN ──────────────────────
  static String errorRed =
    'El DataVerse está temporalmente desconectado. '
    'Verifica tu conexión a internet.';

  static String errorAuth =
    'Credenciales no reconocidas. '
    '¿Seguro que eres tú?';

  static String errorPasswordDebil =
    'Contraseña muy débil. '
    'Un hacker básico la rompería en segundos. '
    'Usa mínimo 6 caracteres.';

  static String errorEmailExistente =
    'Este correo ya tiene una cuenta en el DataVerse. '
    'Prueba iniciando sesión.';

  static String errorEmailInvalido =
    'Ese correo no parece válido. '
    'Necesitamos uno real para proteger tu cuenta.';

  static String errorGenerico =
    'Algo salió mal en el DataVerse. '
    'Intenta de nuevo en un momento.';

  // ── ESTADOS VACÍOS ────────────────────────────────
  static String sinFavoritos =
    'Nada guardado aún.\n'
    'Toca el corazón en cualquier artículo '
    'y lo recordaré para ti.';

  static String sinNotas =
    'Aquí vivirán tus apuntes.\n'
    'Todo lo que me enseñes, lo recuerdo.';

  static String sinInsignias =
    'Tus primeras insignias te esperan.\n'
    'Solo tienes que empezar.';

  static String sinRetos =
    'No hay retos activos ahora mismo.\n'
    'Vuelve pronto, siempre hay algo nuevo.';

  static String sinActividad =
    'Sin actividad esta semana.\n'
    'Esta semana estuve dormido. '
    'Despiértame con algo nuevo.';

  static String sinArticulos =
    'No encontré artículos con esa búsqueda.\n'
    'Prueba con otras palabras clave.';

  static String sinConexion =
    'Sin conexión al DataVerse.\n'
    'Mostrando contenido descargado.';

  // ── CONFIRMACIONES ────────────────────────────────
  static String cerrarSesion =
    '¿Seguro que quieres salir?\n'
    'Tu DataPet se quedará esperando...';

  static String eliminarNota =
    'Esto borrará este recuerdo para siempre.\n'
    '¿Continuar?';

  static String resetProgreso =
    'Esto borrará todo tu progreso, XP e insignias.\n'
    'Tu DataPet tendrá que empezar desde cero.\n'
    '¿Estás completamente seguro?';

  // ── ÉXITOS ────────────────────────────────────────
  static String articuloCompleto =
    '¡Absorbido! Mis parámetros se actualizaron.';

  static String nivelSubido =
    '¡Nueva arquitectura desbloqueada! '
    'Mis capacidades evolucionaron.';

  static String retoCumplido =
    '¡Misión completada! '
    'El DataVerse registró tu logro.';

  static String insigniaDesbloqueada =
    '¡Nueva insignia desbloqueada! '
    'El DataVerse reconoció tu esfuerzo.';

  static String notaGuardada =
    '¡Guardado! Lo recordaré siempre.';

  static String favoritoAgregado =
    'Guardado en tus favoritos. '
    'Aquí estará cuando lo necesites.';

  static String favoritoEliminado =
    'Eliminado de favoritos.';

  // ── ONBOARDING ────────────────────────────────────
  static String onbTitulo1 = 'Algo está despertando';
  static String onbDesc1 =
    'En el DataVerse, una criatura digital '
    'nace de los datos. Tu misión: '
    'descubrirla y ayudarla a crecer.';

  static String onbTitulo2 = 'Tú la entrenas, ella aprende';
  static String onbDesc2 =
    'Cada artículo que lees, cada experimento '
    'que haces, alimenta su inteligencia. '
    'Aprende junto a tu DataPet.';

  static String onbTitulo3 = 'Datos. Redes. Inteligencia.';
  static String onbDesc3 =
    'Domina Ciencia de Datos, Ciberseguridad '
    'e IA mientras tu DataPet evoluciona '
    'hacia su forma final.';

  static String onbBoton1 = 'Siguiente';
  static String onbBoton2 = 'Siguiente';
  static String onbBoton3 = 'Comenzar aventura';
  static String onbSaltar = 'Saltar';

  // ── CHAT DEL PET ──────────────────────────────────
  static List<String> chatBienvenida = [
    '¡Canal de comunicación abierto! '
    '¿Sobre qué quieres aprender hoy?',
    '¡Hola! Estoy listo para responder '
    'tus preguntas sobre datos, redes o IA.',
    'Sistema de diálogo activo. '
    '¿Qué quieres explorar conmigo?',
  ];

  static List<String> chatNoEntiendo = [
    'No encontré esa información en mis datos. '
    '¿Puedes reformular la pregunta?',
    'Mi modelo aún no cubre ese tema. '
    'Intenta preguntarme sobre datos, '
    'ciberseguridad o IA.',
    'Interesante pregunta, pero está fuera '
    'de mi contexto de entrenamiento. '
    '¿Pruebas con otro tema?',
  ];

  static List<String> chatDespedida = [
    'Sesión cerrada. '
    'Seguiré aprendiendo mientras no estás.',
    'Hasta luego. '
    'Mi modelo quedará en espera.',
    'Desconectando. '
    'Regresa cuando quieras aprender más.',
  ];

  // ── REGISTRO / LOGIN ──────────────────────────────
  static String bienvenidoTitulo = 'Bienvenido a';
  static String bienvenidoSubtitulo =
    'Entra al DataVerse y entrena '
    'tu compañero IA';

  static String tabCrearCuenta = 'Crear cuenta';
  static String tabIniciarSesion = 'Iniciar sesión';

  static String placeholderNombre = 'Tu nombre en el DataVerse';
  static String placeholderEmail = 'Correo electrónico';
  static String placeholderPassword = 'Contraseña (mín. 6 caracteres)';

  static String botonCrearCuenta = 'Crear cuenta';
  static String botonIniciarSesion = 'Iniciar sesión';
  static String botonGoogle = 'Continuar con Google';

  // ── HOME ──────────────────────────────────────────
  static String saludo = 'Hola';
  static String botonEntrenar = 'Entrenar ahora';
  static String retaSemanal = 'Reto semanal';
  static String continuarAprendiendo = 'Continuar aprendiendo';
  static String recomendadoParaTi = 'Recomendado para ti';
  static String tuProgresoSemana = 'Tu progreso esta semana';
  static String yaEjercitaste = 'Ya entrenaste hoy';

  // ── BIBLIOTECA ────────────────────────────────────
  static String bibliotecaTitulo = 'Biblioteca AIDEN';
  static String buscarPlaceholder = 'Buscar en el DataVerse...';

  static String tabTodos = 'Todos';
  static String tabDatos = 'Datos';
  static String tabCiber = 'Ciber';
  static String tabIA = 'IA';
  static String tabFavoritos = 'Favoritos';
  static String tabPaths = 'Paths';
  static String tabPioneros = 'Pioneros';

  static String nivelBasico = 'Básico';
  static String nivelIntermedio = 'Intermedio';
  static String nivelAvanzado = 'Avanzado';

  static String botonMarcarCompleto = 'Marcar como completado';
  static String botonSaltarQuiz = 'Saltar quiz';
  static String tiempoLectura = 'min de lectura';

  // ── LABORATORIO ───────────────────────────────────
  static String labTitulo = 'Laboratorio';
  static String labSubtitulo =
    'Experimenta con herramientas reales';
  static String labExperimentos = 'Experimentos';
  static String labHerramientas = 'Herramientas';
  static String labModoCientifico = 'Modo Científico';

  static String cifrarBoton = 'Cifrar';
  static String descifrarBoton = 'Descifrar';
  static String textoCifradoPlaceholder = 'Texto a cifrar...';
  static String resultadoCifrado = 'Resultado:';

  // ── RETOS ─────────────────────────────────────────
  static String retosTitulo = 'Retos';
  static String retoActivo = 'Reto semanal activo';
  static String botonParticipar = 'Participar';
  static String retosAnteriores = 'Retos completados';
  static String proximosRetos = 'Próximos retos';

  // ── PERFIL ────────────────────────────────────────
  static String perfilTitulo = 'Perfil';
  static String xpTotal = 'XP Total';
  static String rachaActual = 'Racha';
  static String articulosLeidos = 'Artículos';
  static String misInsignias = 'Mis insignias';
  static String misPaths = 'Mis paths';
  static String misNotas = 'Mis notas';
  static String botonCerrarSesion = 'Cerrar sesión';
  static String botonCompartirPet = 'Compartir mi pet';

  // ── CONFIGURACIÓN ─────────────────────────────────
  static String configTitulo = 'Configuración';
  static String configCuenta = 'Cuenta';
  static String configPersonalizacion = 'Personalización';
  static String configNotificaciones = 'Notificaciones';
  static String configAccesibilidad = 'Accesibilidad';
  static String configSobre = 'Sobre AIDEN';

  static String configReducirAnimaciones = 'Reducir animaciones';
  static String configReducirAnimacionesDesc =
    'Mejora el rendimiento en dispositivos lentos';

  static String configSonidos = 'Sonidos';
  static String configSonidosDesc = 'Efectos de sonido en la app';

  static String configHaptico = 'Vibración háptica';
  static String configHapticoDesc = 'Feedback táctil en acciones';

  static String configTema = 'Tema visual';
  static String configTemaDataverse = 'DataVerse Dark';
  static String configTemaMatrix = 'Matrix';
  static String configTemaSynthwave = 'Synthwave';

  static String configVersion = 'Versión 1.0.0';
  static String configDesarrollador =
    'Desarrollado por Miguel Alejandro Chávez Gonzaga';
  static String configEscuela = 'CETIS 131 — 6A Programación';
  static String configDescripcion =
    'AIDEN es una app educativa gamificada para '
    'aprender Ciencia de Datos, Ciberseguridad '
    'e Inteligencia Artificial.';

  // ── GLOSARIO ──────────────────────────────────────
  static String glosarioTitulo = 'Glosario';
  static String glosarioSubtitulo =
    'Términos que has desbloqueado';
  static String terminoBloqueado =
    'Sigue aprendiendo para desbloquear este término';
  static String verEnArticulo = 'Ver artículo relacionado';

  // ── QUIZ ──────────────────────────────────────────
  static String quizTitulo = '¿Qué aprendiste?';
  static String quizSubtitulo = '3 preguntas rápidas';
  static String quizCorrecto = '¡Correcto!';
  static String quizIncorrecto = 'No era esa, pero aprendiste algo.';
  static String quizResultado = 'Resultado:';
  static String quizBotonSiguiente = 'Siguiente pregunta';
  static String quizBotonTerminar = 'Ver resultado';
  static String quizBotonContinuar = 'Continuar';

  // ── LEARNING PATHS ────────────────────────────────
  static String pathsTitulo = 'Learning Paths';
  static String pathsSubtitulo =
    'Rutas curadas para dominar un tema';
  static String pathProgreso = 'Progreso:';
  static String pathCompletado = '¡Path completado!';
  static String pathCertificado = 'Ver certificado';
  static String pathEmpezar = 'Empezar path';
  static String pathContinuar = 'Continuar';

  // ── EVOLUCIÓN ─────────────────────────────────────
  static String evolucionTitulo = '¡EVOLUCIONÓ!';
  static String evolucionSubtitulo = 'Etapa desbloqueada';
  static String evolucionBoton = '¡Increíble!';

  // ── NOTIFICACIONES ────────────────────────────────
  static String notifRecordatorio =
    'Tu DataPet extraña aprender contigo';
  static String notifRachaRiesgo =
    'Tu racha está en peligro. '
    'Solo necesitas 1 acción.';
  static String notifRetoNuevo =
    'Nuevo reto disponible esta semana';
  static String notifEvolucion =
    'Tu DataPet está listo para evolucionar';
}
