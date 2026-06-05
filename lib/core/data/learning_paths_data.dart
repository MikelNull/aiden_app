import '../models/content_models.dart';

final List<LearningPath> learningPaths = [

  const LearningPath(
    id: 'path_001',
    titulo: 'Fundamentos de Ciencia de Datos',
    descripcion:
      'De cero a tu primer modelo predictivo. '
      'Aprende qué son los datos, cómo limpiarlos, '
      'qué es machine learning y construye tu '
      'primer predictor en Python.',
    categoria: 'ciencia_datos',
    tiempoTotalMin: 28,
    colorHex: '7B2FFF',
    icono: '📊',
    certificadoTitulo:
      'Fundamentos de Ciencia de Datos',
    articulosEnOrden: [
      'cd_001',
      'cd_006',
      'cd_002',
      'cd_004',
      'cd_005',
    ],
  ),

  const LearningPath(
    id: 'path_002',
    titulo: 'Ciberseguridad desde Cero',
    descripcion:
      'Entiende cómo funciona internet, '
      'qué tipos de ataques existen, '
      'cómo protegerte y da tus primeros '
      'pasos en ethical hacking.',
    categoria: 'ciberseguridad',
    tiempoTotalMin: 29,
    colorHex: '00E5FF',
    icono: '🔐',
    certificadoTitulo:
      'Ciberseguridad Fundamentals',
    articulosEnOrden: [
      'cy_001',
      'cy_002',
      'cy_003',
      'cy_005',
      'cy_006',
    ],
  ),

  const LearningPath(
    id: 'path_003',
    titulo: 'Inteligencia Artificial Explicada',
    descripcion:
      'Desde qué diferencia a la IA del ML, '
      'cómo funciona ChatGPT por dentro, '
      'hasta cómo hablarle efectivamente '
      'a una IA con prompt engineering.',
    categoria: 'agentes_ia',
    tiempoTotalMin: 27,
    colorHex: 'FF6B35',
    icono: '🤖',
    certificadoTitulo:
      'Inteligencia Artificial Fundamentals',
    articulosEnOrden: [
      'ai_001',
      'ai_002',
      'ai_006',
      'ai_004',
      'ai_003',
    ],
  ),

  const LearningPath(
    id: 'path_004',
    titulo: 'Historia y Ética de la IA',
    descripcion:
      'Las personas que construyeron el mundo '
      'digital: Turing, los sesgos en IA, '
      'cómo crecieron los LLMs y qué '
      'responsabilidades vienen con el poder.',
    categoria: 'agentes_ia',
    tiempoTotalMin: 23,
    colorHex: 'C0392B',
    icono: '📚',
    certificadoTitulo:
      'Historia y Ética de la IA',
    articulosEnOrden: [
      'ai_005',
      'ai_007',
      'ai_008',
    ],
  ),

  const LearningPath(
    id: 'path_005',
    titulo: 'Deep Learning y Redes Neuronales',
    descripcion:
      'Entiende cómo aprende una red neuronal, '
      'qué es la arquitectura Transformer, '
      'y por qué el deep learning cambió '
      'todo lo que sabíamos sobre IA.',
    categoria: 'ciencia_datos',
    tiempoTotalMin: 22,
    colorHex: '8E44AD',
    icono: '🧠',
    certificadoTitulo:
      'Deep Learning Fundamentals',
    articulosEnOrden: [
      'cd_003',
      'ai_006',
      'ai_002',
    ],
  ),

];
