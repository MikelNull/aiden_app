import '../models/content_models.dart';

final List<DatoDelDia> datosDiarios = const [

  DatoDelDia(
    dia: 1,
    texto:
        'El primer "bug" de computadora fue literal: una polilla atrapada en un relé del Mark II en 1947. Grace Hopper la pegó en su cuaderno y desde entonces se llaman bugs.',
    categoria: 'ciencia_datos',
    emoji: '🦋',
    articuloRelacionado: 'cd_001',
  ),
  DatoDelDia(
    dia: 2,
    texto:
        'El dataset MNIST de dígitos manuscritos lleva siendo el "Hola Mundo" del machine learning desde 1998 y aún se usa hoy para enseñar a programar redes neuronales.',
    categoria: 'ciencia_datos',
    emoji: '📊',
    articuloRelacionado: 'cd_001',
  ),
  DatoDelDia(
    dia: 3,
    texto:
        'El ataque WannaCry de 2017 infectó 200.000 computadoras en 150 países durante un solo fin de semana, incluyendo hospitales del Reino Unido.',
    categoria: 'ciberseguridad',
    emoji: '🦠',
    articuloRelacionado: 'cy_002',
  ),
  DatoDelDia(
    dia: 4,
    texto:
        'GPT-4 tiene aproximadamente 1.7 billones de parámetros. Si imprimieras todos sus pesos en papel, ocuparían un edificio entero.',
    categoria: 'agentes_ia',
    emoji: '🧠',
    articuloRelacionado: 'cd_003',
  ),
  DatoDelDia(
    dia: 5,
    texto:
        'Kevin Mitnick, el hacker más buscado de los 90, conseguía acceso principalmente por teléfono haciéndose pasar por empleados, no rompiendo código.',
    categoria: 'ciberseguridad',
    emoji: '📞',
    articuloRelacionado: 'cy_005',
  ),
  DatoDelDia(
    dia: 6,
    texto:
        'Romper por fuerza bruta una clave AES-256 con una computadora moderna tardaría más que la edad actual del universo.',
    categoria: 'ciberseguridad',
    emoji: '🔐',
    articuloRelacionado: 'cy_003',
  ),
  DatoDelDia(
    dia: 7,
    texto:
        'Cuando escribes "google.com" tu computadora intercambia más de 20 paquetes con servidores en milisegundos antes de mostrarte la primera letra.',
    categoria: 'ciberseguridad',
    emoji: '🌐',
    articuloRelacionado: 'cy_001',
  ),
  DatoDelDia(
    dia: 8,
    texto:
        'AlphaGo venció al campeón mundial Lee Sedol en 2016 jugando millones de partidas contra sí misma. Eso es aprendizaje por refuerzo en estado puro.',
    categoria: 'ciencia_datos',
    emoji: '🎯',
    articuloRelacionado: 'cd_002',
  ),
  DatoDelDia(
    dia: 9,
    texto:
        'El paper "Attention is all you need" de 2017 introdujo los Transformers. Sin él, no existirían ChatGPT, Claude ni Gemini.',
    categoria: 'agentes_ia',
    emoji: '📄',
    articuloRelacionado: 'ai_002',
  ),
  DatoDelDia(
    dia: 10,
    texto:
        'Ada Lovelace escribió el primer algoritmo de la historia en 1843, un siglo antes de que existiera ninguna computadora real.',
    categoria: 'agentes_ia',
    emoji: '👩‍💻',
    articuloRelacionado: 'ai_005',
  ),
  DatoDelDia(
    dia: 11,
    texto:
        'Se estima que el 80% de los datos generados en internet son no estructurados: videos, audios, fotos y texto libre.',
    categoria: 'ciencia_datos',
    emoji: '📈',
    articuloRelacionado: 'cd_006',
  ),
  DatoDelDia(
    dia: 12,
    texto:
        'Geoffrey Hinton trabajó 40 años en redes neuronales cuando casi nadie creía en ellas. En 2018 ganó el Premio Turing por ese trabajo.',
    categoria: 'ciencia_datos',
    emoji: '🏆',
    articuloRelacionado: 'cd_003',
  ),
  DatoDelDia(
    dia: 13,
    texto:
        'El término "Inteligencia Artificial" se acuñó en 1956 durante una conferencia académica en Dartmouth. Llevaba ya 70 años circulando antes del boom moderno.',
    categoria: 'agentes_ia',
    emoji: '📚',
    articuloRelacionado: 'ai_005',
  ),
  DatoDelDia(
    dia: 14,
    texto:
        'Alan Turing descifró Enigma durante la Segunda Guerra Mundial. Los historiadores estiman que acortó el conflicto entre 2 y 4 años.',
    categoria: 'agentes_ia',
    emoji: '🔍',
    articuloRelacionado: 'ai_005',
  ),
  DatoDelDia(
    dia: 15,
    texto:
        'El 90% de los ciberataques empiezan con un correo de phishing. Aprender a detectarlos es la habilidad de seguridad más rentable.',
    categoria: 'ciberseguridad',
    emoji: '🎣',
    articuloRelacionado: 'cy_002',
  ),
  DatoDelDia(
    dia: 16,
    texto:
        'Los científicos de datos dedican hasta el 80% de su tiempo a limpiar y preparar datos. Solo el 20% se va en hacer modelos.',
    categoria: 'ciencia_datos',
    emoji: '🧹',
    articuloRelacionado: 'cd_004',
  ),
  DatoDelDia(
    dia: 17,
    texto:
        'Yann LeCun inventó las redes convolucionales en los años 80. Hoy son la base de todo reconocimiento de imágenes moderno.',
    categoria: 'ciencia_datos',
    emoji: '👁️',
    articuloRelacionado: 'cd_003',
  ),
  DatoDelDia(
    dia: 18,
    texto:
        'Grace Hopper inventó el primer compilador en 1952 cuando sus colegas le decían que era imposible: "las computadoras solo hacen aritmética".',
    categoria: 'agentes_ia',
    emoji: '💾',
    articuloRelacionado: 'ai_005',
  ),
  DatoDelDia(
    dia: 19,
    texto:
        'Un sistema de IA de selección de personal de Amazon fue abandonado porque penalizaba currículums con la palabra "femenino". Aprendió los sesgos históricos.',
    categoria: 'agentes_ia',
    emoji: '⚖️',
    articuloRelacionado: 'ai_007',
  ),
  DatoDelDia(
    dia: 20,
    texto:
        'Claude Shannon demostró en 1948 que toda información puede codificarse en bits. Su paper es considerado el más importante del siglo XX en ingeniería.',
    categoria: 'ciberseguridad',
    emoji: '📡',
    articuloRelacionado: 'cy_003',
  ),
  DatoDelDia(
    dia: 21,
    texto:
        'El primer "hacker" no era criminal: en los años 60 del MIT, "hacker" era una persona ingeniosa que resolvía problemas técnicos de forma creativa.',
    categoria: 'ciberseguridad',
    emoji: '💡',
    articuloRelacionado: 'cy_006',
  ),
  DatoDelDia(
    dia: 22,
    texto:
        'En 2023 surgieron empleos llamados "Prompt Engineer" con sueldos de seis cifras, sin que existiera carrera universitaria para esa profesión.',
    categoria: 'agentes_ia',
    emoji: '✍️',
    articuloRelacionado: 'ai_003',
  ),
  DatoDelDia(
    dia: 23,
    texto:
        'La primera red interconectada de computadoras (ARPANET) envió su primer mensaje en 1969: solo lograron transmitir "LO" antes de que el sistema se cayera.',
    categoria: 'ciberseguridad',
    emoji: '📨',
    articuloRelacionado: 'cy_001',
  ),
  DatoDelDia(
    dia: 24,
    texto:
        'AlphaFold predijo la estructura de 200 millones de proteínas en 2022. Antes, secuenciar una sola podía costar años de trabajo de laboratorio.',
    categoria: 'agentes_ia',
    emoji: '🧬',
  ),
  DatoDelDia(
    dia: 25,
    texto:
        'En 2012, AlexNet ganó el reto ImageNet por márgenes históricos. Ese momento marcó el inicio del boom moderno del deep learning.',
    categoria: 'ciencia_datos',
    emoji: '🚀',
    articuloRelacionado: 'cd_003',
  ),
  DatoDelDia(
    dia: 26,
    texto:
        'La primera vulnerabilidad zero-day documentada se vendió en 2007 por 75.000 dólares. Hoy, una de iOS puede costar más de 2 millones.',
    categoria: 'ciberseguridad',
    emoji: '💰',
    articuloRelacionado: 'cy_006',
  ),
  DatoDelDia(
    dia: 27,
    texto:
        'Google procesa más de 8.500 millones de búsquedas al día. Cada una pasa por sistemas de machine learning para ordenar resultados.',
    categoria: 'ciencia_datos',
    emoji: '🔎',
  ),
  DatoDelDia(
    dia: 28,
    texto:
        'GPT-3 fue entrenado leyendo casi todo internet escrito en inglés hasta 2021. El costo de cómputo se estima en 4.6 millones de dólares solo para entrenarlo una vez.',
    categoria: 'agentes_ia',
    emoji: '⚡',
    articuloRelacionado: 'ai_006',
  ),
  DatoDelDia(
    dia: 29,
    texto:
        'El primer caso documentado de ransomware fue en 1989: el "AIDS Trojan" se distribuyó en disquetes en una conferencia médica.',
    categoria: 'ciberseguridad',
    emoji: '💿',
    articuloRelacionado: 'cy_002',
  ),
  DatoDelDia(
    dia: 30,
    texto:
        'Yoshua Bengio dejó proyectos millonarios para dedicarse a investigar seguridad en IA. Premio Turing 2018, una de las voces más respetadas en ética.',
    categoria: 'agentes_ia',
    emoji: '🛡️',
    articuloRelacionado: 'ai_008',
  ),
  DatoDelDia(
    dia: 31,
    texto:
        'Los emojis en Unicode comenzaron en los años 90 en Japón. Hoy más de 3.600 emojis estandarizados forman parte del mismo sistema de texto que usas todos los días.',
    categoria: 'ciencia_datos',
    emoji: '😀',
  ),

];
