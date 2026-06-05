import '../models/content_models.dart';

final List<CampaignWorld> campaignWorlds = const [

  CampaignWorld(
    id: 'world_1',
    numero: 'I',
    titulo: 'Origen de los Datos',
    subtitulo: 'Aprende a hablarle al universo en su idioma: los números.',
    narrativa:
        'Un DataPet recién nacido necesita comprender de qué está hecho el mundo. '
        'En el Mundo I cruzarás los pilares de la ciencia de datos: '
        'qué son los datos, cómo se limpian y cómo se enseña a una máquina a aprender.',
    colorHex: '7B2FFF',
    icono: '🌌',
    nivelRequerido: 1,
    misiones: [
      CampaignMission(
        id: 'm1_1',
        titulo: 'Primer contacto',
        descripcion: 'Descubre qué es un dataset y cómo se construye.',
        articuloId: 'cd_001',
      ),
      CampaignMission(
        id: 'm1_2',
        titulo: 'Estructura del mundo',
        descripcion: 'Diferencia datos estructurados de no estructurados.',
        articuloId: 'cd_006',
      ),
      CampaignMission(
        id: 'm1_3',
        titulo: 'La forma de aprender',
        descripcion: 'Aprende los 3 tipos de Machine Learning.',
        articuloId: 'cd_002',
      ),
      CampaignMission(
        id: 'm1_4',
        titulo: 'Limpieza ritual',
        descripcion: 'Practica limpiando datos sucios en el laboratorio.',
        articuloId: 'cd_004',
        experimentoId: 'frecuencia',
        xpRecompensa: 100,
      ),
    ],
  ),

  CampaignWorld(
    id: 'world_2',
    numero: 'II',
    titulo: 'Murallas Digitales',
    subtitulo: 'Aprende a defender y a entender el otro lado.',
    narrativa:
        'El DataVerse está bajo amenaza constante. Los nodos hostiles intentan '
        'colarse en cada red. En este mundo aprenderás cómo funciona internet, '
        'qué ataques existen y cómo se cifra la información para protegerla.',
    colorHex: '00E5FF',
    icono: '🛡️',
    nivelRequerido: 5,
    misiones: [
      CampaignMission(
        id: 'm2_1',
        titulo: 'Cartografía del DataVerse',
        descripcion: 'Aprende cómo funciona una red: IP, DNS, TCP/IP.',
        articuloId: 'cy_001',
      ),
      CampaignMission(
        id: 'm2_2',
        titulo: 'Identifica al enemigo',
        descripcion: 'Reconoce los ataques más comunes.',
        articuloId: 'cy_002',
      ),
      CampaignMission(
        id: 'm2_3',
        titulo: 'El arte del cifrado',
        descripcion: 'Domina cifrado simétrico vs asimétrico.',
        articuloId: 'cy_003',
        experimentoId: 'cifrado',
        xpRecompensa: 100,
      ),
      CampaignMission(
        id: 'm2_4',
        titulo: 'Defiende la red',
        descripcion: 'Pon a prueba tus reflejos en el minijuego oficial.',
        articuloId: 'cy_005',
        experimentoId: 'defend_network',
        xpRecompensa: 150,
      ),
    ],
  ),

  CampaignWorld(
    id: 'world_3',
    numero: 'III',
    titulo: 'Mentes Artificiales',
    subtitulo: 'Conoce a quienes piensan sin estar vivos.',
    narrativa:
        'En el último mundo, los DataPets más evolucionados aprenden a hablar '
        'con otras mentes artificiales. Descubrirás cómo funcionan los modelos '
        'que cambiaron el mundo y cómo dialogar con ellos como un profesional.',
    colorHex: 'FF6B35',
    icono: '🧠',
    nivelRequerido: 8,
    misiones: [
      CampaignMission(
        id: 'm3_1',
        titulo: 'IA, ML, Deep Learning',
        descripcion: 'Aclara las diferencias entre los tres conceptos clave.',
        articuloId: 'ai_001',
      ),
      CampaignMission(
        id: 'm3_2',
        titulo: 'La arquitectura prohibida',
        descripcion: 'Descubre los Transformers, base de ChatGPT.',
        articuloId: 'ai_002',
      ),
      CampaignMission(
        id: 'm3_3',
        titulo: 'Habla con la máquina',
        descripcion: 'Aprende prompt engineering básico.',
        articuloId: 'ai_003',
        experimentoId: 'chatbot',
        xpRecompensa: 100,
      ),
      CampaignMission(
        id: 'm3_4',
        titulo: 'Por dentro de ChatGPT',
        descripcion: 'Comprende tokens, contexto y temperatura.',
        articuloId: 'ai_006',
        xpRecompensa: 100,
      ),
    ],
  ),

  CampaignWorld(
    id: 'world_0',
    numero: '0',
    titulo: 'El Origen',
    subtitulo: 'La historia secreta que solo ven los maestros.',
    narrativa:
        'Llegaste muy lejos. El DataVerse te abre su capítulo más antiguo: '
        'la historia de cómo nació todo, los pioneros que apostaron por una idea '
        'que casi nadie entendía, y las preguntas éticas que definen el futuro.',
    colorHex: 'C0392B',
    icono: '🌑',
    nivelRequerido: 25,
    misiones: [
      CampaignMission(
        id: 'm0_1',
        titulo: 'La crónica',
        descripcion: 'Recorre 70 años de IA, de Turing a ChatGPT.',
        articuloId: 'ai_005',
        xpRecompensa: 150,
      ),
      CampaignMission(
        id: 'm0_2',
        titulo: 'Sombras del modelo',
        descripcion: 'Estudia los sesgos que heredamos en la IA.',
        articuloId: 'ai_007',
        xpRecompensa: 150,
      ),
      CampaignMission(
        id: 'm0_3',
        titulo: 'Responsabilidad infinita',
        descripcion: 'Reflexiona sobre la ética de los grandes modelos.',
        articuloId: 'ai_008',
        xpRecompensa: 200,
      ),
    ],
  ),

];
