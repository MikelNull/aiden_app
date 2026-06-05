import '../models/content_models.dart';

final List<GlosarioItem> allTerminos = [

  // ─── CIENCIA DE DATOS ─────────────────────────────
  GlosarioItem(
    id: 'gl_001',
    termino: 'Dataset',
    terminoIngles: 'Dataset',
    definicionCorta: 'Colección estructurada de datos para entrenar o evaluar un modelo.',
    definicionCompleta:
        'Conjunto organizado de datos relacionados, normalmente en filas y columnas, que se usa como materia prima para entrenar modelos de machine learning o realizar análisis estadístico.',
    analogia:
        'Es como una libreta de notas muy ordenada: cada fila es un caso y cada columna una característica.',
    ejemplo:
        'Una tabla con 1.000 correos clasificados como "spam" o "no spam" es un dataset para entrenar un filtro de spam.',
    nivelRequerido: 1,
    categoria: 'ciencia_datos',
    articulosRelacionados: ['cd_001', 'cd_004'],
    estaDesbloqueado: true,
  ),

  GlosarioItem(
    id: 'gl_002',
    termino: 'Algoritmo',
    terminoIngles: 'Algorithm',
    definicionCorta: 'Secuencia ordenada de pasos para resolver un problema.',
    definicionCompleta:
        'Conjunto finito y bien definido de instrucciones que toman una entrada y producen una salida en un número finito de pasos. Toda la programación se basa en algoritmos.',
    analogia: 'Es una receta de cocina: pasos exactos para llegar a un resultado predecible.',
    ejemplo:
        'Una receta para hacer pan, el método para resolver una ecuación o el cálculo de la ruta más corta en Google Maps son algoritmos.',
    nivelRequerido: 1,
    categoria: 'ciencia_datos',
    articulosRelacionados: ['cd_002'],
    estaDesbloqueado: true,
  ),

  GlosarioItem(
    id: 'gl_003',
    termino: 'Machine Learning',
    terminoIngles: 'Machine Learning',
    definicionCorta: 'Sistemas que aprenden patrones a partir de datos sin ser programados explícitamente.',
    definicionCompleta:
        'Rama de la inteligencia artificial donde los modelos mejoran su desempeño con experiencia. En lugar de escribir reglas para cada caso, se les muestra ejemplos y descubren patrones por sí mismos.',
    analogia:
        'Es como un niño aprendiendo a reconocer perros: nadie le da una definición exacta, ve muchos ejemplos y eventualmente los reconoce.',
    ejemplo:
        'El filtro anti-spam de Gmail no fue programado caso por caso: aprendió de millones de correos etiquetados.',
    nivelRequerido: 1,
    categoria: 'ciencia_datos',
    articulosRelacionados: ['cd_002', 'ai_001'],
    estaDesbloqueado: true,
  ),

  GlosarioItem(
    id: 'gl_004',
    termino: 'Modelo',
    terminoIngles: 'Model',
    definicionCorta: 'Representación matemática aprendida a partir de datos para hacer predicciones.',
    definicionCompleta:
        'Resultado del proceso de entrenamiento: un conjunto de parámetros ajustados que mapea entradas a salidas. Un modelo entrenado puede predecir, clasificar o generar contenido nuevo.',
    analogia:
        'Es como una calculadora muy especializada: le metes datos y te da una respuesta, pero solo sabe responder al tipo de pregunta para el que fue entrenada.',
    ejemplo:
        'El modelo de reconocimiento facial de tu teléfono se entrenó con miles de fotos tuyas para reconocerte.',
    nivelRequerido: 1,
    categoria: 'ciencia_datos',
    articulosRelacionados: ['cd_005'],
    estaDesbloqueado: true,
  ),

  GlosarioItem(
    id: 'gl_005',
    termino: 'Overfitting',
    terminoIngles: 'Overfitting',
    definicionCorta: 'Cuando un modelo memoriza los datos de entrenamiento y falla con datos nuevos.',
    definicionCompleta:
        'Sobreajuste: el modelo aprende perfectamente los ejemplos vistos, incluyendo el ruido, pero pierde la capacidad de generalizar. Tiene 100% de acierto en entrenamiento y 50% en producción.',
    analogia:
        'Es como un estudiante que memoriza el libro entero pero no entiende los conceptos: aprueba el examen con esas preguntas exactas y reprueba cualquier variación.',
    ejemplo:
        'Un modelo de precios de casas que predice perfecto las 100 casas del dataset, pero falla en casas reales nuevas.',
    nivelRequerido: 2,
    categoria: 'ciencia_datos',
    articulosRelacionados: ['cd_005'],
  ),

  GlosarioItem(
    id: 'gl_006',
    termino: 'Red Neuronal',
    terminoIngles: 'Neural Network',
    definicionCorta: 'Modelo inspirado en el cerebro, formado por neuronas conectadas en capas.',
    definicionCompleta:
        'Estructura de capas de unidades llamadas neuronas que procesan información mediante pesos ajustables. Cuando tiene muchas capas se llama red profunda (deep neural network).',
    analogia:
        'Es como una cadena de revisores donde cada uno aporta una opinión: la primera capa ve detalles básicos, la siguiente los combina, y al final emerge una decisión.',
    ejemplo:
        'Las redes neuronales son la base de ChatGPT, los traductores automáticos y el reconocimiento facial moderno.',
    nivelRequerido: 2,
    categoria: 'ciencia_datos',
    articulosRelacionados: ['cd_003'],
  ),

  GlosarioItem(
    id: 'gl_007',
    termino: 'Big Data',
    terminoIngles: 'Big Data',
    definicionCorta: 'Volúmenes de datos tan grandes o complejos que las herramientas tradicionales no los manejan.',
    definicionCompleta:
        'Conjuntos de datos masivos que se caracterizan por las "3 V": volumen (terabytes o más), velocidad (generados rápidamente) y variedad (estructurados y no estructurados). Requieren herramientas especiales como Spark, Hadoop o BigQuery.',
    analogia:
        'Si los datos tradicionales son un río, Big Data es el océano: las herramientas para nadar en uno no sirven para el otro.',
    ejemplo:
        'Los datos de transacciones de Visa, los logs de Facebook o los sensores de un avión moderno son Big Data.',
    nivelRequerido: 2,
    categoria: 'ciencia_datos',
    articulosRelacionados: ['cd_006'],
  ),

  GlosarioItem(
    id: 'gl_008',
    termino: 'Python',
    terminoIngles: 'Python',
    definicionCorta: 'Lenguaje de programación líder en ciencia de datos e IA.',
    definicionCompleta:
        'Lenguaje de propósito general con sintaxis legible, gran ecosistema de librerías científicas (NumPy, pandas, scikit-learn, TensorFlow) y comunidad enorme. Es el idioma estándar para hacer machine learning en 2024.',
    analogia: 'Es el español de la programación científica: lo entiende casi todo el mundo del campo.',
    ejemplo:
        'Casi todos los modelos de IA modernos, incluyendo los de OpenAI, se programan principalmente en Python.',
    nivelRequerido: 1,
    categoria: 'ciencia_datos',
    articulosRelacionados: ['cd_005'],
    estaDesbloqueado: true,
  ),

  GlosarioItem(
    id: 'gl_009',
    termino: 'Feature',
    terminoIngles: 'Feature',
    definicionCorta: 'Atributo o característica medible de un dato que se usa para predecir algo.',
    definicionCompleta:
        'Variable de entrada que el modelo usa para hacer predicciones. Elegir las features adecuadas (feature engineering) suele ser más importante que elegir el algoritmo.',
    analogia: 'En un examen médico, la edad, el peso y la presión son las features que el doctor analiza.',
    ejemplo:
        'Para predecir el precio de un coche, las features pueden ser: marca, año, kilometraje, color y tipo de combustible.',
    nivelRequerido: 2,
    categoria: 'ciencia_datos',
    articulosRelacionados: ['cd_004'],
  ),

  GlosarioItem(
    id: 'gl_010',
    termino: 'Pandas',
    terminoIngles: 'Pandas',
    definicionCorta: 'Librería de Python para trabajar con datos tabulares de forma cómoda.',
    definicionCompleta:
        'Herramienta esencial en ciencia de datos: permite cargar, filtrar, transformar y agregar datos en estructuras llamadas DataFrames, similares a tablas de Excel pero programables.',
    analogia: 'Es Excel para programadores: hojas de cálculo manejadas con código.',
    ejemplo:
        'pd.read_csv("ventas.csv") carga un archivo de ventas y df.groupby("mes").sum() suma las ventas por mes.',
    nivelRequerido: 2,
    categoria: 'ciencia_datos',
    articulosRelacionados: ['cd_005'],
  ),

  // ─── CIBERSEGURIDAD ──────────────────────────────
  GlosarioItem(
    id: 'gl_011',
    termino: 'Firewall',
    terminoIngles: 'Firewall',
    definicionCorta: 'Sistema que filtra tráfico de red según reglas para bloquear conexiones no permitidas.',
    definicionCompleta:
        'Barrera de seguridad entre redes (típicamente entre una red interna y internet) que examina paquetes entrantes y salientes, bloqueando o permitiendo según reglas definidas. Puede ser hardware o software.',
    analogia:
        'Es como un guardia de seguridad en la entrada de un edificio: revisa quién entra y quién sale, y aplica una lista de permisos.',
    ejemplo:
        'El firewall de Windows bloquea conexiones entrantes no solicitadas para que aplicaciones externas no accedan a tu PC.',
    nivelRequerido: 1,
    categoria: 'ciberseguridad',
    articulosRelacionados: ['cy_001'],
    estaDesbloqueado: true,
  ),

  GlosarioItem(
    id: 'gl_012',
    termino: 'Phishing',
    terminoIngles: 'Phishing',
    definicionCorta: 'Engaño para robar credenciales o información usando correos o webs falsos.',
    definicionCompleta:
        'Ataque que se hace pasar por una entidad confiable (banco, empresa, jefe) para que la víctima entregue datos sensibles o haga clic en enlaces maliciosos. Es la causa de la mayoría de brechas de seguridad.',
    analogia:
        'Es como un estafador que llama por teléfono haciéndose pasar por tu banco para sacarte el número de tarjeta.',
    ejemplo:
        'Un correo que parece de PayPal diciendo "verifica tu cuenta o será suspendida" con un enlace a una web falsa.',
    nivelRequerido: 1,
    categoria: 'ciberseguridad',
    articulosRelacionados: ['cy_002', 'cy_005'],
    estaDesbloqueado: true,
  ),

  GlosarioItem(
    id: 'gl_013',
    termino: 'Malware',
    terminoIngles: 'Malware',
    definicionCorta: 'Software diseñado para causar daño o acceso no autorizado a un sistema.',
    definicionCompleta:
        'Contracción de "malicious software". Incluye virus, troyanos, gusanos, spyware, ransomware y keyloggers. Cada uno tiene un objetivo distinto: espiar, robar, cifrar, destruir o controlar.',
    analogia: 'Es como una plaga: una vez dentro, se reproduce y daña sin que tú lo notes.',
    ejemplo:
        'El troyano Emotet infectó millones de equipos en 2018-2021 y se considera uno de los malwares más peligrosos de la historia reciente.',
    nivelRequerido: 1,
    categoria: 'ciberseguridad',
    articulosRelacionados: ['cy_002'],
    estaDesbloqueado: true,
  ),

  GlosarioItem(
    id: 'gl_014',
    termino: 'Ransomware',
    terminoIngles: 'Ransomware',
    definicionCorta: 'Malware que cifra tus archivos y exige rescate para devolverlos.',
    definicionCompleta:
        'Tipo de malware que cifra los datos de la víctima y exige un pago (normalmente en criptomonedas) a cambio de la clave para descifrarlos. Pagar no garantiza la recuperación, y financia a los criminales.',
    analogia:
        'Es como un secuestrador digital: te toma rehén tus archivos y pide rescate.',
    ejemplo:
        'WannaCry (2017) infectó 200.000 equipos en 150 países, incluyendo hospitales del Reino Unido, en un solo fin de semana.',
    nivelRequerido: 2,
    categoria: 'ciberseguridad',
    articulosRelacionados: ['cy_002'],
  ),

  GlosarioItem(
    id: 'gl_015',
    termino: 'VPN',
    terminoIngles: 'Virtual Private Network',
    definicionCorta: 'Túnel cifrado que protege tu tráfico de internet.',
    definicionCompleta:
        'Red Privada Virtual: cifra toda tu conexión y la enruta a través de un servidor intermedio, ocultando tu IP real y protegiendo el tráfico de miradas indiscretas en la red local.',
    analogia: 'Es como un túnel privado dentro de una autopista pública: nadie ve lo que llevas dentro.',
    ejemplo:
        'Conectarte a una VPN antes de usar el WiFi de un café evita que alguien en la misma red pueda interceptar tu información.',
    nivelRequerido: 1,
    categoria: 'ciberseguridad',
    articulosRelacionados: ['cy_001'],
    estaDesbloqueado: true,
  ),

  GlosarioItem(
    id: 'gl_016',
    termino: 'Hash',
    terminoIngles: 'Hash',
    definicionCorta: 'Huella digital única de un dato, irreversible y de tamaño fijo.',
    definicionCompleta:
        'Función matemática que convierte cualquier entrada en una cadena fija de letras y números. Sirve para verificar integridad y almacenar contraseñas sin guardarlas en claro.',
    analogia:
        'Es como una huella dactilar: dos archivos distintos producen huellas distintas, pero el archivo no se puede reconstruir desde la huella.',
    ejemplo:
        'Tu contraseña no se guarda como "1234" sino como su hash. Cuando inicias sesión, el sistema compara hashes.',
    nivelRequerido: 2,
    categoria: 'ciberseguridad',
    articulosRelacionados: ['cy_003'],
  ),

  GlosarioItem(
    id: 'gl_017',
    termino: 'Cifrado',
    terminoIngles: 'Encryption',
    definicionCorta: 'Proceso de convertir información en código ilegible sin la clave correcta.',
    definicionCompleta:
        'Técnica para proteger la confidencialidad de los datos: el texto original se transforma en texto cifrado que solo puede descifrarse con la clave adecuada. Es la base de la privacidad digital.',
    analogia:
        'Es como cerrar una caja fuerte: solo quien tenga la llave correcta puede abrirla.',
    ejemplo:
        'WhatsApp cifra de extremo a extremo: ni siquiera WhatsApp puede leer tus mensajes en tránsito.',
    nivelRequerido: 1,
    categoria: 'ciberseguridad',
    articulosRelacionados: ['cy_003'],
    estaDesbloqueado: true,
  ),

  GlosarioItem(
    id: 'gl_018',
    termino: '2FA',
    terminoIngles: 'Two-Factor Authentication',
    definicionCorta: 'Autenticación que requiere dos pruebas distintas de identidad.',
    definicionCompleta:
        'Doble factor de autenticación: además de la contraseña pide un segundo factor (código por SMS, app autenticadora o llave física). Hace que robar solo la contraseña sea insuficiente.',
    analogia:
        'Es como una caja fuerte que necesita una llave Y una huella digital: si te roban una, todavía falta la otra.',
    ejemplo:
        'Cuando entras a tu correo desde un dispositivo nuevo y te piden un código de 6 dígitos, eso es 2FA.',
    nivelRequerido: 1,
    categoria: 'ciberseguridad',
    articulosRelacionados: ['cy_002'],
    estaDesbloqueado: true,
  ),

  GlosarioItem(
    id: 'gl_019',
    termino: 'Pentest',
    terminoIngles: 'Penetration Test',
    definicionCorta: 'Ataque autorizado a un sistema para encontrar vulnerabilidades antes que un criminal.',
    definicionCompleta:
        'Prueba de penetración: un hacker ético contratado simula un ataque real para identificar debilidades en sistemas, redes o aplicaciones. Termina con un informe detallado de hallazgos y recomendaciones.',
    analogia:
        'Es como contratar a un ladrón profesional para que intente robarte: te dice exactamente por dónde podría entrar para que cambies las cerraduras.',
    ejemplo:
        'Antes de lanzar una app bancaria, las empresas serias contratan pentesters para que la ataquen durante semanas.',
    nivelRequerido: 2,
    categoria: 'ciberseguridad',
    articulosRelacionados: ['cy_006'],
  ),

  GlosarioItem(
    id: 'gl_020',
    termino: 'Zero Day',
    terminoIngles: 'Zero-Day Vulnerability',
    definicionCorta: 'Vulnerabilidad recién descubierta para la que aún no existe parche.',
    definicionCompleta:
        'Fallo de seguridad desconocido por el fabricante. "Zero-day" porque desde que se descubre, el fabricante tiene cero días para reaccionar antes de que un atacante la explote. Son las más peligrosas y caras del mercado negro.',
    analogia:
        'Es como descubrir que la cerradura de tu puerta tiene un defecto que nadie conocía: hasta que la cambies, estás vulnerable.',
    ejemplo:
        'El ataque a Sony Pictures en 2014 usó vulnerabilidades zero-day para robar terabytes de datos internos.',
    nivelRequerido: 3,
    categoria: 'ciberseguridad',
    articulosRelacionados: ['cy_006'],
  ),

  // ─── AGENTES IA ─────────────────────────────────
  GlosarioItem(
    id: 'gl_021',
    termino: 'LLM',
    terminoIngles: 'Large Language Model',
    definicionCorta: 'Modelo de IA entrenado con enormes cantidades de texto para generar lenguaje.',
    definicionCompleta:
        'Gran Modelo de Lenguaje: red neuronal con miles de millones de parámetros, entrenada con casi todo el texto disponible en internet. Genera texto coherente, responde preguntas y resuelve tareas variadas.',
    analogia:
        'Es como alguien que leyó internet entero y aprendió a continuar cualquier conversación de forma plausible.',
    ejemplo: 'GPT-4, Claude, Gemini, Llama y Mistral son LLMs famosos.',
    nivelRequerido: 1,
    categoria: 'agentes_ia',
    articulosRelacionados: ['ai_006', 'ai_002'],
    estaDesbloqueado: true,
  ),

  GlosarioItem(
    id: 'gl_022',
    termino: 'Token',
    terminoIngles: 'Token',
    definicionCorta: 'Unidad mínima de texto con la que trabajan los LLMs.',
    definicionCompleta:
        'Pieza de texto en la que se divide una frase: puede ser una palabra, parte de palabra o signo. Los modelos generan y consumen tokens, no palabras. En español, 1 palabra equivale aproximadamente a 1.3 tokens.',
    analogia: 'Son las piezas de Lego con las que el modelo construye las respuestas.',
    ejemplo:
        '"Aprender" puede ser 1 token, "antidisestablishmentarianism" puede ser 5 tokens.',
    nivelRequerido: 2,
    categoria: 'agentes_ia',
    articulosRelacionados: ['ai_006'],
  ),

  GlosarioItem(
    id: 'gl_023',
    termino: 'Prompt',
    terminoIngles: 'Prompt',
    definicionCorta: 'Texto de instrucciones que se le da a un modelo de IA para que genere una respuesta.',
    definicionCompleta:
        'Entrada que enviamos al modelo: puede ser una pregunta, instrucción, contexto o conversación completa. La calidad del prompt define en gran parte la calidad de la respuesta.',
    analogia:
        'Es como darle instrucciones a un asistente brillante pero literal: cuanto más claro y específico, mejor responde.',
    ejemplo:
        '"Eres profesor de matemáticas. Explica la integral a un estudiante de prepa con un ejemplo simple."',
    nivelRequerido: 1,
    categoria: 'agentes_ia',
    articulosRelacionados: ['ai_003', 'ai_004'],
    estaDesbloqueado: true,
  ),

  GlosarioItem(
    id: 'gl_024',
    termino: 'Transformer',
    terminoIngles: 'Transformer',
    definicionCorta: 'Arquitectura de red neuronal que revolucionó el procesamiento de lenguaje natural.',
    definicionCompleta:
        'Diseño introducido en 2017 que procesa secuencias completas en paralelo usando el mecanismo de atención. Es la base de prácticamente todos los LLMs modernos.',
    analogia:
        'Es como pasar de leer una palabra a la vez a tener una vista panorámica de toda la frase y entender qué se refiere a qué.',
    ejemplo: 'GPT, BERT, T5 y Claude son todos modelos basados en arquitectura Transformer.',
    nivelRequerido: 3,
    categoria: 'agentes_ia',
    articulosRelacionados: ['ai_002', 'cd_003'],
  ),

  GlosarioItem(
    id: 'gl_025',
    termino: 'Temperatura',
    terminoIngles: 'Temperature',
    definicionCorta: 'Parámetro que controla la creatividad o predictibilidad de un LLM.',
    definicionCompleta:
        'Valor entre 0 y 2 que ajusta la aleatoriedad de las respuestas. Temperatura baja (0-0.3): consistente y predecible. Alta (1.5-2): creativa pero menos coherente.',
    analogia:
        'Es como ajustar cuán arriesgado quieres que sea el modelo al elegir cada palabra: cerca de cero juega seguro, cerca de dos improvisa más.',
    ejemplo:
        'Para escribir código usa temperatura 0. Para hacer poesía o lluvia de ideas, sube a 0.9 o más.',
    nivelRequerido: 2,
    categoria: 'agentes_ia',
    articulosRelacionados: ['ai_006'],
  ),

  GlosarioItem(
    id: 'gl_026',
    termino: 'Alucinación',
    terminoIngles: 'Hallucination',
    definicionCorta: 'Cuando un LLM inventa información que suena correcta pero es falsa.',
    definicionCompleta:
        'Fenómeno por el cual un modelo de lenguaje genera respuestas plausibles pero incorrectas, citando fuentes que no existen o inventando datos. Es una limitación fundamental que requiere verificación humana.',
    analogia:
        'Es como un orador muy seguro de sí mismo que improvisa datos cuando no los sabe: suena convincente pero puede ser pura invención.',
    ejemplo:
        'Pedirle a un LLM una cita académica y que devuelva un paper con autor, revista y año que no existen.',
    nivelRequerido: 2,
    categoria: 'agentes_ia',
    articulosRelacionados: ['ai_004', 'ai_006'],
  ),

  GlosarioItem(
    id: 'gl_027',
    termino: 'Fine-tuning',
    terminoIngles: 'Fine-tuning',
    definicionCorta: 'Reentrenar un modelo pre-existente con datos específicos para una tarea concreta.',
    definicionCompleta:
        'Proceso para adaptar un modelo grande ya entrenado a un dominio específico (médico, legal, atención al cliente de una empresa) usando un dataset propio y mucho menos cómputo que entrenar desde cero.',
    analogia:
        'Es como tomar un médico generalista y darle un curso intensivo en cardiología para que se especialice.',
    ejemplo:
        'Un banco puede hacer fine-tuning de un LLM con sus manuales internos para crear un asistente experto en sus productos.',
    nivelRequerido: 3,
    categoria: 'agentes_ia',
    articulosRelacionados: ['ai_006'],
  ),

  GlosarioItem(
    id: 'gl_028',
    termino: 'RAG',
    terminoIngles: 'Retrieval-Augmented Generation',
    definicionCorta: 'Combinar un LLM con una base de datos para que responda con información actualizada y precisa.',
    definicionCompleta:
        'Generación Aumentada con Recuperación: el sistema busca documentos relevantes en una base externa y se los pasa al LLM como contexto antes de responder. Reduce alucinaciones y permite responder sobre información privada o reciente.',
    analogia:
        'Es como darle al modelo acceso a una biblioteca para consultar antes de responder, en lugar de confiar solo en lo que recuerda.',
    ejemplo:
        'Un chatbot de soporte que busca primero en la documentación de la empresa y luego usa un LLM para redactar la respuesta.',
    nivelRequerido: 3,
    categoria: 'agentes_ia',
    articulosRelacionados: ['ai_006'],
  ),

  GlosarioItem(
    id: 'gl_029',
    termino: 'API',
    terminoIngles: 'Application Programming Interface',
    definicionCorta: 'Forma estandarizada de que dos programas se comuniquen entre sí.',
    definicionCompleta:
        'Interfaz de Programación: conjunto de reglas que permite que aplicaciones intercambien información. La API de OpenAI permite a cualquier app pedirle respuestas a GPT-4 con una solicitud HTTP.',
    analogia:
        'Es como el menú de un restaurante: define qué puedes pedir y cómo, sin necesidad de entrar a la cocina.',
    ejemplo:
        'Cuando ChatGPT se integra en una app, esa app usa la API de OpenAI por debajo.',
    nivelRequerido: 1,
    categoria: 'agentes_ia',
    articulosRelacionados: ['ai_004'],
    estaDesbloqueado: true,
  ),

  GlosarioItem(
    id: 'gl_030',
    termino: 'AGI',
    terminoIngles: 'Artificial General Intelligence',
    definicionCorta: 'IA con capacidad cognitiva equivalente o superior a la humana en cualquier tarea.',
    definicionCompleta:
        'Inteligencia Artificial General: hipotético sistema que iguala a un humano en cualquier tarea intelectual. No existe todavía. Es el objetivo declarado de empresas como OpenAI, DeepMind y Anthropic.',
    analogia:
        'Si los LLMs actuales son sabios en lenguaje pero limitados en otras áreas, la AGI sería un humano completo capaz de aprender cualquier cosa.',
    ejemplo:
        'Una AGI podría aprender a operar a corazón abierto, escribir una sinfonía y resolver matemática avanzada sin reentrenamiento específico.',
    nivelRequerido: 3,
    categoria: 'agentes_ia',
    articulosRelacionados: ['ai_005', 'ai_008'],
  ),

];
