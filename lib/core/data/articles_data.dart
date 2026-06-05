import '../models/content_models.dart';

final List<ArticleModel> allArticles = [

  // ═════════════════════════════ CIENCIA DE DATOS ═════════════════════════════

  ArticleModel(
    id: 'cd_001',
    titulo: '¿Qué es un Dataset?',
    categoria: 'ciencia_datos',
    nivel: 'basico',
    tiempoLecturaMin: 5,
    colorHex: '7B2FFF',
    resumen:
        'Los datasets son la materia prima de la ciencia de datos. Aprende qué son, cómo se construyen y por qué su calidad lo es todo.',
    curiosidad:
        'El dataset MNIST, con 60.000 dígitos manuscritos, es el "Hola Mundo" del machine learning desde 1998 y todavía se usa hoy.',
    tags: ['datos', 'fundamentos', 'datasets'],
    articulosRelacionados: ['cd_006', 'cd_002', 'cd_004'],
    contenido:
        'Un dataset es una colección estructurada de datos relacionados, normalmente organizada en filas y columnas. Cada fila representa un registro (un ejemplo, una observación) y cada columna representa una característica o atributo. Es la materia prima de la ciencia de datos: sin datos no hay aprendizaje, sin aprendizaje no hay modelo.\n\n'
        '## Cómo se construye un dataset\n\n'
        'Imagina que quieres predecir si lloverá mañana. Necesitas datos: temperatura, humedad, presión y dirección del viento durante muchos días. Cada día se convierte en una fila y cada medición en una columna. Al final agregas una columna llamada "llovió" con sí o no. Ese es tu dataset.\n\n'
        '## Tipos comunes\n\n'
        '- **Estructurados**: filas y columnas claras como Excel, CSV o bases de datos.\n'
        '- **No estructurados**: imágenes, audio, video y texto libre.\n'
        '- **Semi-estructurados**: JSON o XML donde hay etiquetas pero la forma es flexible.\n\n'
        '## Por qué importa la calidad\n\n'
        'La calidad del dataset determina la calidad del modelo. Datos sucios, sesgados o pequeños producen modelos poco confiables. Por eso los científicos de datos pasan hasta el 80% de su tiempo limpiando y preparando datos antes de entrenar nada. Si tu dataset solo contiene fotos de gatos blancos, tu modelo nunca aprenderá a reconocer un gato negro.\n\n'
        '## En resumen\n\n'
        'Un dataset es el punto de partida de todo en IA. Aprender a leerlos, limpiarlos y entenderlos es la primera habilidad real de un científico de datos.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué es exactamente un dataset?',
        opciones: [
          'Una colección estructurada de datos relacionados',
          'Cualquier archivo de la computadora',
          'Un tipo de gráfica estadística',
          'Un lenguaje de programación para datos',
        ],
        correcta: 0,
        explicacion:
            'Un dataset organiza datos en filas (registros) y columnas (atributos) para que un modelo pueda aprender de ellos.',
      ),
      QuizPregunta(
        texto: '¿Cuál es un ejemplo de dato NO estructurado?',
        opciones: [
          'Una hoja de Excel con notas',
          'Una imagen JPG de un perro',
          'Una tabla de una base de datos',
          'Un archivo CSV de ventas',
        ],
        correcta: 1,
        explicacion:
            'Las imágenes son datos no estructurados: no encajan en filas y columnas hasta que un modelo las procesa.',
      ),
      QuizPregunta(
        texto: '¿Por qué los científicos de datos invierten tanto tiempo en limpiar datos?',
        opciones: [
          'Porque es divertido',
          'Porque la calidad de los datos define la calidad del modelo',
          'Porque los datos crudos no existen',
          'Porque lo exige la ley',
        ],
        correcta: 1,
        explicacion:
            'Un modelo entrenado con datos sucios o sesgados producirá predicciones poco confiables, sin importar lo sofisticado que sea.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cd_002',
    titulo: 'Tipos de Machine Learning',
    categoria: 'ciencia_datos',
    nivel: 'basico',
    tiempoLecturaMin: 6,
    colorHex: '7B2FFF',
    resumen:
        'Aprendizaje supervisado, no supervisado y por refuerzo: las tres formas en que las máquinas aprenden, explicadas con ejemplos reales.',
    curiosidad:
        'AlphaGo, la IA que venció al campeón mundial de Go en 2016, aprendió jugando contra sí misma millones de veces. Eso es aprendizaje por refuerzo puro.',
    tags: ['machine_learning', 'fundamentos', 'aprendizaje'],
    articulosRelacionados: ['cd_001', 'cd_003', 'ai_001'],
    contenido:
        'Cuando hablamos de "machine learning" nos referimos a algoritmos que mejoran su rendimiento con experiencia. Existen tres formas principales en que una máquina puede aprender, y cada una resuelve problemas diferentes.\n\n'
        '## 1. Aprendizaje supervisado\n\n'
        'Le enseñas al modelo con ejemplos etiquetados: "esta imagen es un gato, esta no es un gato". El modelo aprende patrones y luego predice etiquetas para datos nuevos. Es el más común. Se usa para detectar spam en el correo, diagnosticar enfermedades a partir de radiografías o predecir el precio de una casa.\n\n'
        '## 2. Aprendizaje no supervisado\n\n'
        'No le das etiquetas. El modelo busca patrones por sí mismo, agrupando datos parecidos. Netflix lo usa para descubrir que ciertos usuarios ven películas similares y crea categorías que ningún humano definió. También se usa en biología para agrupar genes con comportamientos parecidos.\n\n'
        '## 3. Aprendizaje por refuerzo\n\n'
        'El modelo aprende por prueba y error en un entorno. Recibe recompensas cuando hace algo bien y penalizaciones cuando falla. Así aprendieron las IA que juegan ajedrez, Go o videojuegos a niveles sobrehumanos. También se usa para entrenar robots a caminar sin que un programador les diga cómo mover cada articulación.\n\n'
        '## ¿Cuál elegir?\n\n'
        'Depende del problema. Si tienes datos etiquetados y quieres predecir algo, supervisado. Si tienes muchos datos sin etiquetar y quieres descubrir patrones, no supervisado. Si tienes un agente que debe tomar decisiones secuenciales en un entorno, refuerzo.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué caracteriza al aprendizaje supervisado?',
        opciones: [
          'Aprende sin ningún dato',
          'Aprende a partir de ejemplos con etiquetas correctas',
          'Aprende solo en simulaciones de videojuegos',
          'No usa matemáticas',
        ],
        correcta: 1,
        explicacion:
            'En el aprendizaje supervisado cada ejemplo viene con la respuesta correcta, y el modelo aprende a generalizarla.',
      ),
      QuizPregunta(
        texto: 'Netflix agrupa usuarios con gustos parecidos sin que nadie le diga las categorías. ¿Qué tipo de aprendizaje es?',
        opciones: [
          'Supervisado',
          'No supervisado',
          'Por refuerzo',
          'Genético',
        ],
        correcta: 1,
        explicacion:
            'El aprendizaje no supervisado descubre estructuras ocultas sin etiquetas previas, perfecto para segmentar usuarios.',
      ),
      QuizPregunta(
        texto: 'AlphaGo aprendió jugando millones de partidas contra sí misma. ¿Qué tipo de aprendizaje usó?',
        opciones: [
          'Supervisado',
          'No supervisado',
          'Por refuerzo',
          'Manual',
        ],
        correcta: 2,
        explicacion:
            'El aprendizaje por refuerzo aprende por prueba y error con recompensas: ganar es la mejor recompensa posible.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cd_003',
    titulo: 'Redes Neuronales desde cero',
    categoria: 'ciencia_datos',
    nivel: 'intermedio',
    tiempoLecturaMin: 7,
    colorHex: '8E44AD',
    resumen:
        'Neuronas, capas, pesos y funciones de activación: cómo una red neuronal aprende, explicado paso a paso para principiantes.',
    curiosidad:
        'GPT-4 tiene aproximadamente 1.7 billones de parámetros (pesos). Si imprimieras todos en papel, ocuparían un edificio entero.',
    tags: ['deep_learning', 'redes_neuronales', 'fundamentos'],
    articulosRelacionados: ['cd_002', 'ai_002', 'ai_006'],
    contenido:
        'Una red neuronal artificial está inspirada (muy lejanamente) en el cerebro. La unidad básica es la neurona artificial: recibe varios números de entrada, los multiplica por pesos, suma todo y aplica una función de activación que decide qué tan "encendida" queda.\n\n'
        '## La neurona en una fórmula\n\n'
        'salida = activación(entrada1 × peso1 + entrada2 × peso2 + ... + sesgo)\n\n'
        'Eso es todo. Una neurona sola es bastante limitada, pero cuando conectas miles en capas, pueden aprender funciones extremadamente complejas.\n\n'
        '## Capas y profundidad\n\n'
        'Una red típica tiene tres tipos de capas:\n\n'
        '- **Entrada**: recibe los datos crudos (por ejemplo, los píxeles de una imagen).\n'
        '- **Ocultas**: procesan y transforman la información. Cuantas más capas ocultas, más "profunda" es la red. De ahí el nombre "deep learning".\n'
        '- **Salida**: produce la predicción final (por ejemplo, la probabilidad de que la imagen sea un gato).\n\n'
        '## ¿Cómo aprende?\n\n'
        'Al inicio los pesos son aleatorios y la red predice basura. Le muestras un ejemplo, calcula su error y ajusta los pesos un poco usando un algoritmo llamado backpropagation. Repites millones de veces con millones de ejemplos. Poco a poco los pesos convergen a valores que minimizan el error global.\n\n'
        '## Por qué cambió todo\n\n'
        'Las redes neuronales existen desde los años 50, pero solo despegaron alrededor de 2012 cuando coincidieron tres factores: datasets enormes (ImageNet), tarjetas gráficas potentes (GPUs) y mejores algoritmos. Hoy son la base de casi todo lo que llamamos IA moderna: ChatGPT, traducción automática, reconocimiento facial y coches autónomos.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué hace una neurona artificial?',
        opciones: [
          'Imprime documentos',
          'Multiplica entradas por pesos, las suma y aplica una activación',
          'Solo guarda datos',
          'Genera números aleatorios',
        ],
        correcta: 1,
        explicacion:
            'Esa es la receta básica: combinación lineal de entradas más una función no lineal de activación.',
      ),
      QuizPregunta(
        texto: '¿Qué significa "deep" en deep learning?',
        opciones: [
          'Que el código es difícil',
          'Que la red tiene muchas capas ocultas',
          'Que entiende emociones',
          'Que usa internet',
        ],
        correcta: 1,
        explicacion:
            'Cuantas más capas ocultas tiene una red, más "profunda" es y más patrones complejos puede aprender.',
      ),
      QuizPregunta(
        texto: '¿Cómo ajusta una red sus pesos durante el entrenamiento?',
        opciones: [
          'Adivinando al azar cada vez',
          'Con backpropagation: calcula el error y propaga el ajuste hacia atrás',
          'Borrando todo y empezando de cero',
          'Pidiéndole permiso al usuario',
        ],
        correcta: 1,
        explicacion:
            'Backpropagation distribuye el error entre todas las capas y ajusta cada peso en la dirección correcta.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cd_004',
    titulo: 'Limpieza de Datos: el trabajo invisible',
    categoria: 'ciencia_datos',
    nivel: 'basico',
    tiempoLecturaMin: 5,
    colorHex: '7B2FFF',
    resumen:
        'El 80% del tiempo de un científico de datos se va en limpiar datos. Aprende qué problemas comunes hay y cómo se resuelven.',
    curiosidad:
        'Un dataset famoso de cáncer de piel resultó tener una regla escondida: las imágenes con tumores malignos casi siempre tenían una regla médica visible al lado. El modelo aprendió a detectar reglas, no cáncer.',
    tags: ['datos', 'limpieza', 'preparacion'],
    articulosRelacionados: ['cd_001', 'cd_005'],
    contenido:
        'Los datos del mundo real son sucios. Faltan valores, hay duplicados, las fechas están en cinco formatos diferentes, los nombres tienen errores de tipeo y a veces alguien escribió "N/A" en una columna numérica. Si entrenas un modelo sin limpiar nada, aprenderá del ruido, no del patrón.\n\n'
        '## Problemas más comunes\n\n'
        '- **Valores faltantes**: celdas vacías o con "null". Decides si rellenarlas (con la media, la mediana o cero), eliminarlas o tratarlas como una categoría aparte.\n'
        '- **Duplicados**: filas repetidas que inflan ciertos patrones. Se eliminan después de verificar que no son coincidencias legítimas.\n'
        '- **Outliers**: valores muy extremos. Un sueldo de 1.000.000.000 probablemente es un error de tipeo, no un millonario.\n'
        '- **Formatos inconsistentes**: "01/03/2024" vs "2024-03-01" vs "March 1, 2024" deben unificarse.\n'
        '- **Sesgos ocultos**: si tu dataset solo tiene hombres, tu modelo nunca aprenderá nada útil sobre mujeres.\n\n'
        '## El proceso típico\n\n'
        '1. Explorar: mirar los datos, calcular estadísticas básicas y graficar distribuciones.\n'
        '2. Detectar problemas: contar valores faltantes, buscar duplicados, mirar mínimos y máximos extraños.\n'
        '3. Decidir estrategia: cada problema tiene varias soluciones; elige la que tenga sentido para tu objetivo.\n'
        '4. Documentar todo: si transformas datos sin escribir qué hiciste, en un mes ni tú mismo recordarás por qué.\n\n'
        'Limpiar datos no es glamuroso, pero es lo que separa un modelo profesional de uno que solo funciona en un cuaderno de prácticas.',
    quiz: const [
      QuizPregunta(
        texto: '¿Aproximadamente qué porcentaje del tiempo dedica un científico de datos a limpiar y preparar datos?',
        opciones: ['10%', '30%', '50%', '80%'],
        correcta: 3,
        explicacion:
            'La regla del 80/20 aplica aquí: el 80% del esfuerzo se va en datos y solo el 20% en modelar.',
      ),
      QuizPregunta(
        texto: 'En una columna de sueldos aparece un valor de 1.000.000.000. ¿Qué problema es?',
        opciones: [
          'Un valor faltante',
          'Un outlier (valor atípico extremo)',
          'Un duplicado',
          'Un valor categórico',
        ],
        correcta: 1,
        explicacion:
            'Los outliers extremos suelen ser errores de captura. Hay que decidir si son reales o eliminarlos.',
      ),
      QuizPregunta(
        texto: 'Tu dataset solo tiene fotos de personas claras. ¿Qué problema introduces?',
        opciones: [
          'Ninguno, los datos están limpios',
          'Sesgo de representación que afectará a otros grupos',
          'El modelo será más rápido',
          'Necesitas más imágenes únicamente',
        ],
        correcta: 1,
        explicacion:
            'Un dataset no representativo crea modelos que fallan en los grupos no incluidos. Es un error ético y técnico.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cd_005',
    titulo: 'Tu primer modelo predictivo en Python',
    categoria: 'ciencia_datos',
    nivel: 'intermedio',
    tiempoLecturaMin: 6,
    colorHex: '7B2FFF',
    resumen:
        'Recorrido conceptual del flujo completo: cargar datos, dividir entrenamiento/prueba, entrenar un modelo y evaluarlo.',
    curiosidad:
        'scikit-learn, la librería más usada para ML clásico en Python, tiene más de 50.000 estrellas en GitHub y la crearon investigadores franceses como proyecto académico en 2007.',
    tags: ['python', 'modelo', 'sklearn'],
    articulosRelacionados: ['cd_001', 'cd_004'],
    contenido:
        'Construir un modelo predictivo se parece más a una receta que a un acto de magia. Aunque cada problema cambia los ingredientes, los pasos básicos siempre son los mismos. Imagina que tienes un dataset de casas con su tamaño, ubicación y precio, y quieres predecir el precio de una casa nueva.\n\n'
        '## Paso 1: separar entradas y salida\n\n'
        'Tus columnas de entrada (X) son tamaño, ubicación y número de habitaciones. Tu salida (y) es el precio. Si mezclas la salida con las entradas, el modelo hará trampa: aprenderá la respuesta directamente.\n\n'
        '## Paso 2: dividir en entrenamiento y prueba\n\n'
        'Reservas el 70-80% de los datos para entrenar y dejas el resto para evaluar. Si evalúas con los mismos datos que usaste para entrenar, tendrás resultados optimistas que no se cumplen en el mundo real.\n\n'
        '## Paso 3: elegir y entrenar un modelo\n\n'
        'Para empezar, una regresión lineal funciona sorprendentemente bien. Le pasas X_train y y_train, y el algoritmo busca la mejor línea recta que conecta entradas con salida.\n\n'
        '## Paso 4: evaluar\n\n'
        'Comparas las predicciones del modelo con los precios reales del conjunto de prueba. Métricas comunes: error medio absoluto (MAE), error cuadrático medio (MSE), R² (qué tan bien explica la variación). Si el error es razonable para tu negocio, sigues. Si no, ajustas datos o pruebas otro modelo.\n\n'
        '## Paso 5: iterar\n\n'
        'Ningún modelo es perfecto la primera vez. Cambias hiperparámetros, agregas o quitas variables, pruebas otros algoritmos (árboles, redes neuronales) y repites. El que mejor generalice gana.',
    quiz: const [
      QuizPregunta(
        texto: '¿Por qué dividimos los datos en entrenamiento y prueba?',
        opciones: [
          'Para ahorrar memoria',
          'Para evaluar si el modelo generaliza a datos que no ha visto',
          'Es opcional, no afecta',
          'Para que el modelo entrene más rápido',
        ],
        correcta: 1,
        explicacion:
            'Si evalúas con los mismos datos del entrenamiento, no sabes si el modelo memorizó o aprendió de verdad.',
      ),
      QuizPregunta(
        texto: '¿Qué mide la métrica R² en regresión?',
        opciones: [
          'El tamaño del dataset',
          'Qué tan bien el modelo explica la variación de los datos',
          'La velocidad de entrenamiento',
          'El número de columnas',
        ],
        correcta: 1,
        explicacion:
            'R² va de 0 a 1: cerca de 1 el modelo explica bien la varianza, cerca de 0 explica poco más que la media.',
      ),
      QuizPregunta(
        texto: '¿Cuál es la librería más popular para machine learning clásico en Python?',
        opciones: ['NumPy', 'scikit-learn', 'Django', 'Flask'],
        correcta: 1,
        explicacion:
            'scikit-learn ofrece decenas de algoritmos con la misma API simple: fit() y predict().',
      ),
    ],
  ),

  ArticleModel(
    id: 'cd_006',
    titulo: 'Datos estructurados vs no estructurados',
    categoria: 'ciencia_datos',
    nivel: 'basico',
    tiempoLecturaMin: 4,
    colorHex: '7B2FFF',
    resumen:
        'La mayoría de los datos del mundo no caben en una tabla. Aprende la diferencia y por qué importa para la IA moderna.',
    curiosidad:
        'Se estima que el 80% de los datos generados en internet son no estructurados: videos, audios, fotos y texto libre.',
    tags: ['datos', 'tipos', 'fundamentos'],
    articulosRelacionados: ['cd_001', 'cd_004'],
    contenido:
        'No todos los datos se comportan igual. La forma en que están organizados decide qué herramientas puedes usar y qué tan caro es procesarlos.\n\n'
        '## Datos estructurados\n\n'
        'Son los que encajan en una tabla con filas y columnas: nombre, edad, ciudad, fecha de compra. Viven cómodamente en hojas de Excel y bases de datos SQL. Son fáciles de consultar, filtrar y analizar con herramientas tradicionales. Representan menos del 20% de los datos del mundo, pero son el corazón de los sistemas empresariales.\n\n'
        '## Datos no estructurados\n\n'
        'No siguen un esquema fijo: imágenes, audio, video, correos, redes sociales, documentos. Para que una máquina los entienda hay que extraer características primero: convertir una imagen en una matriz de píxeles, un audio en una onda numérica, un texto en tokens. Es donde el deep learning brilla.\n\n'
        '## Datos semi-estructurados\n\n'
        'Tienen alguna organización pero no encajan en tablas rígidas. JSON, XML y logs son el ejemplo clásico: cada registro puede tener campos diferentes y estructuras anidadas. NoSQL y bases documentales (como MongoDB) están hechas para ellos.\n\n'
        '## ¿Por qué importa esta distinción?\n\n'
        'Decide tu pila tecnológica. Si tus datos son tablas, SQL y pandas te bastan. Si son imágenes, necesitas TensorFlow o PyTorch. Si son una mezcla, tu sistema necesita conectar mundos diferentes. Saber qué tienes evita comprar herramientas que no necesitas o quedarte corto cuando lleguen los videos.',
    quiz: const [
      QuizPregunta(
        texto: '¿Cuál es un ejemplo claro de dato estructurado?',
        opciones: [
          'Un video de YouTube',
          'Una tabla con ventas por mes',
          'Una foto de un atardecer',
          'Un mensaje de voz',
        ],
        correcta: 1,
        explicacion:
            'Las tablas con filas y columnas definidas son el ejemplo perfecto de datos estructurados.',
      ),
      QuizPregunta(
        texto: '¿Qué porcentaje aproximado de los datos del mundo es no estructurado?',
        opciones: ['10%', '40%', '60%', '80%'],
        correcta: 3,
        explicacion:
            'La gran mayoría de los datos que generamos hoy (videos, fotos, mensajes) son no estructurados.',
      ),
      QuizPregunta(
        texto: '¿Qué formato es típico de datos semi-estructurados?',
        opciones: ['CSV', 'JSON', 'JPG', 'MP3'],
        correcta: 1,
        explicacion:
            'JSON permite estructuras flexibles con campos opcionales y objetos anidados, ideal para datos semi-estructurados.',
      ),
    ],
  ),

  // ═════════════════════════════ CIBERSEGURIDAD ═════════════════════════════

  ArticleModel(
    id: 'cy_001',
    titulo: '¿Cómo funciona una red?',
    categoria: 'ciberseguridad',
    nivel: 'basico',
    tiempoLecturaMin: 6,
    colorHex: '00E5FF',
    resumen:
        'IP, DNS, TCP/IP: las piezas básicas que hacen posible que abras una web sin pensarlo, explicadas en simple.',
    curiosidad:
        'Cuando escribes "google.com" tu computadora envía y recibe alrededor de 20 paquetes antes de que veas la primera letra de la página. Todo eso ocurre en milisegundos.',
    tags: ['redes', 'fundamentos', 'internet'],
    articulosRelacionados: ['cy_002', 'cy_003'],
    contenido:
        'Internet es una red de redes. Cada vez que abres una web, decenas de sistemas se comunican entre sí en menos de un segundo. Vale la pena entender cómo, porque casi todos los ataques aprovechan que la gente no lo entiende.\n\n'
        '## Direcciones IP\n\n'
        'Cada dispositivo conectado a internet tiene una dirección IP, como un número de teléfono. Hay dos versiones: IPv4 (192.168.1.1) e IPv6 (mucho más larga porque IPv4 ya se quedó sin direcciones libres). Sin IP no hay forma de saber a quién enviar un paquete.\n\n'
        '## DNS: la guía telefónica\n\n'
        'Nadie recuerda IPs. Por eso existe DNS: cuando escribes "google.com", tu computadora pregunta a un servidor DNS "¿qué IP corresponde a este nombre?" y recibe la respuesta. Si alguien hackea un DNS, puede mandarte a webs falsas que parecen reales.\n\n'
        '## TCP/IP: el protocolo que lo une todo\n\n'
        'TCP/IP define cómo se parten los datos en paquetes, cómo viajan por la red y cómo se reconstruyen al llegar. TCP se asegura de que todos los paquetes lleguen en orden; IP se encarga del enrutamiento entre redes.\n\n'
        '## HTTPS, el candado verde\n\n'
        'Cuando ves "https://" en el navegador, tu conexión está cifrada. Un atacante en la misma red WiFi puede ver que visitaste una web, pero no qué hiciste dentro. Sin HTTPS, un café público es un campo de minas.\n\n'
        '## Por qué importa para tu seguridad\n\n'
        'Saber esto te ayuda a detectar trucos comunes: un correo que diga "haz click en bit.ly/banco-seguro" en lugar del dominio real es sospechoso. Una web sin HTTPS pidiendo tu tarjeta es una trampa. Entender la red es entender los riesgos.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué hace exactamente el DNS?',
        opciones: [
          'Cifra tu conexión',
          'Traduce nombres de dominio a direcciones IP',
          'Acelera tu internet',
          'Bloquea anuncios',
        ],
        correcta: 1,
        explicacion:
            'DNS es la guía telefónica de internet: convierte nombres legibles como google.com en IPs que las máquinas usan.',
      ),
      QuizPregunta(
        texto: '¿Qué garantiza HTTPS sobre tu conexión a un sitio web?',
        opciones: [
          'Que el sitio es honesto',
          'Que tu tráfico va cifrado entre tu navegador y el servidor',
          'Que la página carga más rápido',
          'Que no necesitas contraseña',
        ],
        correcta: 1,
        explicacion:
            'HTTPS cifra la conexión, evitando que terceros en la red lean lo que envías y recibes.',
      ),
      QuizPregunta(
        texto: '¿Por qué se creó IPv6?',
        opciones: [
          'Para que internet fuera más bonito',
          'Porque IPv4 se quedó sin direcciones libres',
          'Para reemplazar el DNS',
          'Para tener emojis en las IPs',
        ],
        correcta: 1,
        explicacion:
            'IPv4 solo permite 4.300 millones de direcciones. Con tantos dispositivos conectados, se necesitaba un espacio mucho mayor.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_002',
    titulo: 'Tipos de ataques más comunes',
    categoria: 'ciberseguridad',
    nivel: 'basico',
    tiempoLecturaMin: 7,
    colorHex: '00E5FF',
    resumen:
        'Phishing, malware, ransomware y casos históricos: aprende a reconocer las amenazas antes de caer en ellas.',
    curiosidad:
        'El ataque de ransomware WannaCry en 2017 infectó 200.000 computadoras en 150 países en un solo fin de semana, incluyendo hospitales del Reino Unido.',
    tags: ['ataques', 'amenazas', 'seguridad'],
    articulosRelacionados: ['cy_001', 'cy_005'],
    contenido:
        'La mayoría de los ataques no usan magia ni explotan bugs futuristas. Usan errores humanos y herramientas que llevan décadas funcionando porque la gente sigue cayendo. Estos son los cuatro grandes que debes reconocer.\n\n'
        '## 1. Phishing\n\n'
        'Un correo, mensaje o web falso que se hace pasar por una entidad real (tu banco, tu jefe, Netflix) para que entregues credenciales o hagas clic en un enlace malicioso. El 90% de los ciberataques empiezan así. Señales típicas: urgencia ("tu cuenta será cerrada"), errores de ortografía y URLs que no coinciden con el dominio real.\n\n'
        '## 2. Malware\n\n'
        'Software malicioso instalado en tu equipo. Puede ser un virus, un troyano (programa útil con sorpresa), un spyware (te espía) o un keylogger (registra lo que tecleas). Suele entrar por descargas piratas, archivos adjuntos de correos sospechosos o USB infectados.\n\n'
        '## 3. Ransomware\n\n'
        'Cifra tus archivos y pide rescate en criptomonedas para devolvértelos. WannaCry, NotPetya y Colonial Pipeline son casos famosos. Ningún experto recomienda pagar: incluso pagando, muchas veces no recuperas los datos y financias al criminal.\n\n'
        '## 4. Ingeniería social\n\n'
        'No hay código, solo manipulación. Un atacante llama haciéndose pasar por soporte técnico y te pide tu contraseña. O envía un USB "perdido" con el logo de tu empresa para que alguien lo conecte por curiosidad. Kevin Mitnick decía que el eslabón más débil siempre son las personas, no los sistemas.\n\n'
        '## Cómo protegerte hoy mismo\n\n'
        '- Activa autenticación en dos pasos en todo lo importante.\n'
        '- Nunca abras adjuntos inesperados, ni siquiera de contactos conocidos.\n'
        '- Verifica URLs antes de hacer clic; si dudas, escribe el dominio manualmente.\n'
        '- Mantén copias de seguridad: tu mejor defensa contra el ransomware es restaurar desde un backup.',
    quiz: const [
      QuizPregunta(
        texto: '¿Aproximadamente qué porcentaje de los ciberataques empiezan por phishing?',
        opciones: ['10%', '30%', '60%', '90%'],
        correcta: 3,
        explicacion:
            'El phishing sigue siendo, por mucho, la puerta de entrada más usada por los atacantes.',
      ),
      QuizPregunta(
        texto: 'Te llega un correo "urgente" del banco con un enlace para "verificar tu cuenta". ¿Qué haces?',
        opciones: [
          'Hacer clic inmediatamente, parece importante',
          'Ignorarlo y entrar manualmente a la web del banco escribiendo el dominio',
          'Reenviarlo a tus amigos por si les sirve',
          'Responder con tus datos para verificar',
        ],
        correcta: 1,
        explicacion:
            'Nunca hagas clic en enlaces de correos sospechosos. Accede siempre escribiendo tú el dominio.',
      ),
      QuizPregunta(
        texto: '¿Qué hace un ransomware?',
        opciones: [
          'Acelera tu computadora',
          'Cifra tus archivos y pide un rescate para devolverlos',
          'Bloquea anuncios',
          'Te enseña a programar',
        ],
        correcta: 1,
        explicacion:
            'El ransomware cifra archivos y exige pago en criptomonedas. La mejor defensa es tener backups offline.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_003',
    titulo: 'Cifrado: claves simétricas y asimétricas',
    categoria: 'ciberseguridad',
    nivel: 'intermedio',
    tiempoLecturaMin: 6,
    colorHex: '00E5FF',
    resumen:
        'WhatsApp, HTTPS, Bitcoin: todos dependen del cifrado. Aprende cómo funciona en simple, sin matemáticas pesadas.',
    curiosidad:
        'Si una computadora moderna intentara romper por fuerza bruta una clave AES-256, tardaría más que la edad actual del universo.',
    tags: ['cifrado', 'seguridad', 'criptografia'],
    articulosRelacionados: ['cy_001', 'cy_002'],
    contenido:
        'Cifrar es convertir información legible en un galimatías que solo puede descifrar quien tenga la clave correcta. Es la base de la privacidad en internet, y existe en dos sabores principales.\n\n'
        '## Cifrado simétrico\n\n'
        'La misma clave cifra y descifra. Imagina una caja fuerte con una sola llave: quien tenga esa llave puede abrirla y cerrarla. AES es el algoritmo simétrico más usado del mundo. Es rapidísimo, ideal para cifrar archivos grandes, discos enteros o conexiones VPN. El problema: ¿cómo le envías la llave a la otra persona sin que alguien la intercepte?\n\n'
        '## Cifrado asimétrico\n\n'
        'Cada usuario tiene dos llaves: una pública (la regalas a todos) y una privada (la guardas con tu vida). Lo cifrado con la llave pública solo se descifra con la privada. Así puedes recibir mensajes secretos sin compartir ningún secreto previo. RSA y curva elíptica son los algoritmos típicos. Son más lentos que AES, pero resuelven el problema del intercambio de claves.\n\n'
        '## Lo mejor de ambos mundos\n\n'
        'HTTPS, WhatsApp y casi toda comunicación segura combina las dos: usa asimétrico para intercambiar una clave temporal, y luego usa esa clave con cifrado simétrico para el resto de la conversación. Veloz y seguro.\n\n'
        '## Firmas digitales\n\n'
        'El cifrado asimétrico también permite firmar: tú cifras un resumen del mensaje con tu llave privada y cualquiera puede verificar con tu llave pública que el mensaje vino realmente de ti y no fue alterado. Es como una firma manuscrita imposible de falsificar.',
    quiz: const [
      QuizPregunta(
        texto: '¿Cuál es la diferencia clave entre cifrado simétrico y asimétrico?',
        opciones: [
          'El simétrico usa una sola clave, el asimétrico usa dos diferentes',
          'El simétrico es más nuevo',
          'El asimétrico no necesita matemáticas',
          'El simétrico no se usa en internet',
        ],
        correcta: 0,
        explicacion:
            'Simétrico: una misma clave cifra y descifra. Asimétrico: pareja pública/privada.',
      ),
      QuizPregunta(
        texto: 'En HTTPS, ¿qué tipo de cifrado se usa en la práctica?',
        opciones: [
          'Solo simétrico',
          'Solo asimétrico',
          'Una combinación: asimétrico para intercambiar la clave, simétrico para los datos',
          'Ninguno, HTTPS no cifra',
        ],
        correcta: 2,
        explicacion:
            'HTTPS aprovecha lo mejor de ambos: asimétrico para el handshake y simétrico para mover datos rápido.',
      ),
      QuizPregunta(
        texto: '¿Qué problema resuelve el cifrado asimétrico que el simétrico no puede?',
        opciones: [
          'Ser más rápido',
          'Intercambiar claves de forma segura entre desconocidos',
          'Funcionar sin internet',
          'No usar matemáticas',
        ],
        correcta: 1,
        explicacion:
            'Con dos llaves separadas puedes recibir mensajes secretos sin haber intercambiado nunca un secreto previo.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_005',
    titulo: 'Ingeniería social: el hackeo humano',
    categoria: 'ciberseguridad',
    nivel: 'basico',
    tiempoLecturaMin: 5,
    colorHex: '00E5FF',
    resumen:
        'Por qué el eslabón más débil no es el firewall, sino la persona detrás del teclado. Aprende a detectar manipulaciones.',
    curiosidad:
        'Kevin Mitnick consiguió acceso a sistemas de Motorola, Nokia y Sun Microsystems mayormente llamando por teléfono haciéndose pasar por empleados, no rompiendo código.',
    tags: ['ingenieria_social', 'phishing', 'seguridad'],
    articulosRelacionados: ['cy_002', 'cy_006'],
    contenido:
        'Las empresas gastan millones en firewalls, antivirus y monitoreo. Pero el atacante moderno casi nunca rompe esos sistemas: convence a alguien con acceso de que le abra la puerta. Eso es ingeniería social.\n\n'
        '## Técnicas clásicas\n\n'
        '- **Pretexting**: el atacante inventa una historia creíble. "Soy de soporte, estoy verificando una incidencia con tu cuenta."\n'
        '- **Phishing dirigido (spear phishing)**: en lugar de un correo masivo, investiga a una persona específica y le envía un mensaje hiperpersonalizado.\n'
        '- **Baiting**: deja USB infectados en lugares clave (parking, baños) con etiquetas tentadoras como "Salarios 2024". La curiosidad humana hace el resto.\n'
        '- **Tailgating**: literalmente seguir a alguien con tarjeta de acceso a una zona restringida actuando como compañero apurado.\n\n'
        '## Por qué funciona tan bien\n\n'
        'El cerebro humano está cableado para confiar y para responder bajo urgencia. Un atacante combina autoridad ("soy del director"), urgencia ("necesito esto YA") y plausibilidad ("ya hablé con tu jefe"). En segundos, una persona razonable hace algo que no haría con calma.\n\n'
        '## Cómo defenderte\n\n'
        '- Verifica por un canal diferente: si te llaman pidiendo algo raro, cuelga y llama tú al número oficial.\n'
        '- Cuestiona la urgencia: ningún proceso legítimo te obliga a saltarte verificaciones.\n'
        '- No conectes USBs encontrados, jamás.\n'
        '- En empresas: entrena a la gente con simulacros reales. Saber que existe el riesgo cambia el comportamiento.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué es la ingeniería social en ciberseguridad?',
        opciones: [
          'Diseñar redes sociales',
          'Manipular a personas para que entreguen acceso o información',
          'Programar inteligencia artificial',
          'Hackear únicamente con código',
        ],
        correcta: 1,
        explicacion:
            'La ingeniería social explota la psicología humana en lugar de vulnerabilidades técnicas.',
      ),
      QuizPregunta(
        texto: 'Encuentras un USB en el parking de tu trabajo con la etiqueta "Confidencial". ¿Qué haces?',
        opciones: [
          'Conectarlo inmediatamente para ver qué hay',
          'No conectarlo y reportarlo a seguridad',
          'Conectarlo en un equipo personal',
          'Compartirlo con compañeros para ver',
        ],
        correcta: 1,
        explicacion:
            'El baiting con USBs infectados es una técnica real y común. Nunca conectes dispositivos desconocidos.',
      ),
      QuizPregunta(
        texto: '¿Cuál de estas señales sugiere un intento de ingeniería social?',
        opciones: [
          'Una solicitud urgente y por canales no habituales',
          'Un mensaje firmado con el nombre real de un colega',
          'Una reunión agendada con anticipación',
          'Un proceso documentado y normal',
        ],
        correcta: 0,
        explicacion:
            'Urgencia + canal inusual + presión emocional son señales clásicas. Pausa y verifica siempre.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_006',
    titulo: 'Ethical hacking: introducción al pentesting',
    categoria: 'ciberseguridad',
    nivel: 'intermedio',
    tiempoLecturaMin: 6,
    colorHex: '00E5FF',
    resumen:
        'Cómo trabajan los profesionales que rompen sistemas con permiso para encontrar agujeros antes que los criminales.',
    curiosidad:
        'El término "white hat" viene de las películas del oeste: los héroes usaban sombrero blanco, los villanos negro. Hoy describe a los hackers éticos.',
    tags: ['pentesting', 'hacking_etico', 'carrera'],
    articulosRelacionados: ['cy_001', 'cy_005'],
    contenido:
        'Un pentester (penetration tester) es un hacker contratado para atacar sistemas con permiso explícito. Su misión es encontrar vulnerabilidades antes que los criminales y reportarlas para que se arreglen.\n\n'
        '## Las fases de un pentest\n\n'
        '1. **Reconocimiento**: recolectar información pública sobre el objetivo (dominios, IPs, empleados, tecnologías usadas). Se usan herramientas como Shodan, Whois o búsquedas en LinkedIn.\n'
        '2. **Escaneo**: identificar puertos abiertos, servicios activos y versiones de software. Nmap es la herramienta de referencia.\n'
        '3. **Explotación**: aprovechar vulnerabilidades conocidas o configuraciones débiles para conseguir acceso. Metasploit es el framework más usado.\n'
        '4. **Post-explotación**: una vez dentro, ver hasta dónde se puede llegar. ¿Es posible moverse a otros sistemas? ¿Acceder a datos sensibles?\n'
        '5. **Reporte**: documentar todo en detalle con evidencia, criticidad y recomendaciones concretas para corregir.\n\n'
        '## Tipos de pentest\n\n'
        '- **Caja negra**: el pentester no tiene información previa, simula a un atacante externo real.\n'
        '- **Caja gris**: tiene información parcial, como un atacante con acceso a credenciales filtradas.\n'
        '- **Caja blanca**: acceso completo al código y a la arquitectura, busca todos los bugs posibles.\n\n'
        '## Certificaciones reconocidas\n\n'
        'CEH (Certified Ethical Hacker), OSCP (Offensive Security Certified Professional) y eJPT son los puntos de entrada habituales. OSCP es la más respetada por su examen práctico de 24 horas hackeando máquinas reales en un laboratorio.\n\n'
        'El pentester ético gana dinero rompiendo cosas, pero su valor real está en evitar daños mucho mayores.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué diferencia a un pentester de un atacante criminal?',
        opciones: [
          'Las herramientas que usa',
          'El permiso explícito por escrito antes de atacar',
          'El nivel técnico',
          'El idioma del código',
        ],
        correcta: 1,
        explicacion:
            'Sin un contrato firmado o permiso explícito, hackear un sistema es delito. El permiso lo es todo.',
      ),
      QuizPregunta(
        texto: '¿Qué herramienta es la referencia para escaneo de puertos y servicios?',
        opciones: ['Photoshop', 'Nmap', 'Excel', 'Slack'],
        correcta: 1,
        explicacion:
            'Nmap (Network Mapper) lleva más de 25 años siendo el estándar para descubrir qué hay en una red.',
      ),
      QuizPregunta(
        texto: '¿Qué es la fase de "reconocimiento" en un pentest?',
        opciones: [
          'Pedir disculpas si causas daño',
          'Recolectar información pública sobre el objetivo',
          'Borrar evidencia del ataque',
          'Reiniciar el sistema',
        ],
        correcta: 1,
        explicacion:
            'Antes de tocar nada se investiga el objetivo: dominios, tecnologías, empleados públicos en LinkedIn, etc.',
      ),
    ],
  ),

  // ═════════════════════════════ AGENTES IA ═════════════════════════════

  ArticleModel(
    id: 'ai_001',
    titulo: 'IA, Machine Learning y Deep Learning: ¿en qué se diferencian?',
    categoria: 'agentes_ia',
    nivel: 'basico',
    tiempoLecturaMin: 5,
    colorHex: 'FF6B35',
    resumen:
        'Tres términos que parecen sinónimos pero no lo son. Aprende a usar cada uno con precisión.',
    curiosidad:
        'El término "Inteligencia Artificial" se inventó en 1956 en una conferencia académica de Dartmouth. Llevaba ya más de 60 años circulando antes de que ChatGPT lo pusiera de moda.',
    tags: ['ia', 'ml', 'conceptos', 'fundamentos'],
    articulosRelacionados: ['cd_002', 'cd_003', 'ai_002'],
    contenido:
        'En las noticias y en marketing estos tres términos se usan como si fueran intercambiables. No lo son. Entender la diferencia te evita caer en exageraciones de venta.\n\n'
        '## Inteligencia Artificial (IA)\n\n'
        'Es el campo más amplio: cualquier sistema que muestre comportamiento "inteligente". Esto incluye sistemas de reglas básicas, algoritmos de búsqueda como los de un GPS, robots aspirador, autómatas de ajedrez antiguos... y también el machine learning. Una IA no necesariamente aprende: puede ser un conjunto de reglas if/then bien diseñadas.\n\n'
        '## Machine Learning (ML)\n\n'
        'Es una rama de la IA donde el sistema aprende a partir de datos, sin ser programado explícitamente para cada caso. En vez de escribir reglas, le das ejemplos y deja que descubra los patrones. Filtros de spam, recomendaciones de Spotify, predicciones de precios: todo eso es ML clásico.\n\n'
        '## Deep Learning (DL)\n\n'
        'Es una rama del ML que usa redes neuronales con muchas capas (profundas) para aprender representaciones cada vez más abstractas. Es lo que ha hecho posibles los avances modernos en imagen, voz y lenguaje. ChatGPT, traducciones automáticas y reconocimiento facial usan deep learning.\n\n'
        '## Cómo se relacionan\n\n'
        'IA ⊃ Machine Learning ⊃ Deep Learning. Cada uno es subconjunto del anterior. Todo deep learning es ML, todo ML es IA, pero no toda IA es ML y no todo ML es deep learning.\n\n'
        'Quien dice "ChatGPT es IA" tiene razón. Quien dice "todo lo que hace un programa es IA" exagera para vender.',
    quiz: const [
      QuizPregunta(
        texto: '¿Cuál es la relación correcta entre los tres conceptos?',
        opciones: [
          'IA, ML y DL son lo mismo',
          'DL ⊃ ML ⊃ IA',
          'IA ⊃ ML ⊃ DL',
          'No hay relación entre ellos',
        ],
        correcta: 2,
        explicacion:
            'IA es el campo más amplio. ML es parte de IA. DL es parte de ML.',
      ),
      QuizPregunta(
        texto: '¿Qué caracteriza al deep learning frente al ML clásico?',
        opciones: [
          'Que es más rápido',
          'Que usa redes neuronales con muchas capas',
          'Que no necesita datos',
          'Que es gratuito',
        ],
        correcta: 1,
        explicacion:
            'La "profundidad" se refiere al número de capas ocultas en la red neuronal, que permite aprender patrones más abstractos.',
      ),
      QuizPregunta(
        texto: 'Un sistema de reglas if/then sin aprendizaje, ¿es IA?',
        opciones: [
          'No, solo es programación normal',
          'Sí, IA incluye también sistemas basados en reglas',
          'Solo si está en un robot físico',
          'Solo si tiene voz',
        ],
        correcta: 1,
        explicacion:
            'IA es el término general. Los sistemas expertos basados en reglas fueron IA durante décadas, mucho antes del ML moderno.',
      ),
    ],
  ),

  ArticleModel(
    id: 'ai_002',
    titulo: 'Transformers: la arquitectura detrás de ChatGPT',
    categoria: 'agentes_ia',
    nivel: 'avanzado',
    tiempoLecturaMin: 7,
    colorHex: 'FF6B35',
    resumen:
        'El paper "Attention is all you need" de 2017 cambió la IA para siempre. Aprende qué hizo posibles los modelos modernos.',
    curiosidad:
        'El paper original de Transformers se llama "Attention is all you need" porque sus autores demostraron que el mecanismo de atención solo, sin redes recurrentes, bastaba para resolver el problema.',
    tags: ['transformers', 'llm', 'arquitectura', 'avanzado'],
    articulosRelacionados: ['cd_003', 'ai_006', 'ai_001'],
    contenido:
        'Hasta 2017, las IAs que procesaban texto leían palabra por palabra en orden, lo que las hacía lentas y olvidadizas. Entonces Google publicó el paper "Attention is all you need" y todo cambió.\n\n'
        '## El problema que resolvían\n\n'
        'Las redes recurrentes (RNN, LSTM) eran las reinas del lenguaje. Pero tenían dos problemas grandes: no podían paralelizarse (palabra tras palabra) y al llegar al final de un texto largo, ya habían olvidado el inicio.\n\n'
        '## La idea revolucionaria: atención\n\n'
        'En lugar de procesar palabras en orden, el Transformer mira todas las palabras al mismo tiempo y aprende qué palabras se relacionan entre sí. La "atención" es un mecanismo matemático que calcula, para cada palabra, cuánto debe "mirar" a cada otra palabra del texto.\n\n'
        'Cuando lees "el perro corrió hacia su dueño porque estaba feliz", entiendes que "estaba" se refiere al perro (no al dueño) por contexto. El Transformer hace exactamente eso, pero matemáticamente.\n\n'
        '## Multi-head attention\n\n'
        'En realidad, cada Transformer tiene varias "cabezas" de atención simultáneas. Una cabeza puede aprender relaciones gramaticales, otra el contexto temático, otra referencias a entidades. La combinación produce representaciones extremadamente ricas.\n\n'
        '## Por qué cambió todo\n\n'
        'Como todas las palabras se procesan en paralelo, los Transformers escalan muchísimo mejor que las RNN. Puedes entrenarlos con miles de millones de parámetros y miles de millones de palabras. Eso es exactamente lo que permitió GPT-3, GPT-4, Claude, Gemini y prácticamente todos los modelos grandes de lenguaje actuales.\n\n'
        'Sin Transformers no habría boom de IA generativa hoy. Punto.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué problema fundamental resolvieron los Transformers?',
        opciones: [
          'La falta de electricidad',
          'Procesar texto en paralelo y mantener contexto largo',
          'Que las IAs eran muy aburridas',
          'El precio de los servidores',
        ],
        correcta: 1,
        explicacion:
            'Las RNN procesaban palabra a palabra; los Transformers analizan todo el texto a la vez gracias a la atención.',
      ),
      QuizPregunta(
        texto: '¿Qué hace el mecanismo de atención?',
        opciones: [
          'Recuerda los emojis',
          'Calcula qué tan relacionada está cada palabra con las demás',
          'Traduce automáticamente',
          'Convierte texto a imagen',
        ],
        correcta: 1,
        explicacion:
            'La atención pondera la importancia que cada palabra tiene sobre las demás dentro de la secuencia.',
      ),
      QuizPregunta(
        texto: '¿En qué año se publicó el paper que introdujo los Transformers?',
        opciones: ['2010', '2017', '2020', '2023'],
        correcta: 1,
        explicacion:
            '"Attention is all you need" se publicó en 2017 y abrió la puerta a GPT, BERT y todos los modelos modernos.',
      ),
    ],
  ),

  ArticleModel(
    id: 'ai_003',
    titulo: 'Prompt Engineering básico',
    categoria: 'agentes_ia',
    nivel: 'basico',
    tiempoLecturaMin: 6,
    colorHex: 'FF6B35',
    resumen:
        'Cómo hablarle a una IA para obtener respuestas útiles. Técnicas reales con ejemplos prácticos.',
    curiosidad:
        'En 2023 surgieron empleos con sueldos de seis cifras solo por escribir prompts. "Prompt Engineer" se convirtió en una profesión sin que existiera carrera para estudiarla.',
    tags: ['prompt', 'llm', 'practica'],
    articulosRelacionados: ['ai_004', 'ai_006'],
    contenido:
        'Un modelo de lenguaje es como un asistente extremadamente capaz pero que solo hace exactamente lo que le pides. Un buen prompt cambia respuestas mediocres por respuestas excelentes.\n\n'
        '## Las 4 reglas que más importan\n\n'
        '**1. Sé específico**\n\n'
        '- Malo: "Escribe sobre marketing."\n'
        '- Bueno: "Escribe un email de 100 palabras para un dueño de cafetería pequeña explicándole 3 ideas concretas para llenar su local los lunes por la noche."\n\n'
        '**2. Da contexto y rol**\n\n'
        '- Malo: "Explícame redes neuronales."\n'
        '- Bueno: "Eres un profesor de prepa que explica con analogías. Explícame redes neuronales en 5 párrafos a un estudiante que nunca ha programado."\n\n'
        '**3. Da ejemplos (few-shot)**\n\n'
        'Mostrar 2-3 ejemplos del estilo que quieres es mucho más efectivo que describirlo. "Clasifica estas frases como POSITIVAS o NEGATIVAS. Ejemplo: \'El servicio fue excelente\' → POSITIVA. Ejemplo: \'Tardaron una hora\' → NEGATIVA."\n\n'
        '**4. Pide formato explícito**\n\n'
        '"Devuélveme la respuesta como una tabla en markdown con 3 columnas: ventaja, desventaja, ejemplo." Sin esto, recibirás texto plano que es difícil de usar.\n\n'
        '## Técnicas avanzadas que valen la pena\n\n'
        '- **Chain of thought**: pídele que razone paso a paso ("explica tu razonamiento antes de la respuesta final"). Mejora muchísimo problemas matemáticos y lógicos.\n'
        '- **Iteración**: si la primera respuesta no es perfecta, no empieces de cero. Dile "esto está casi bien, pero hazlo más corto y elimina los ejemplos genéricos".\n'
        '- **Restricciones explícitas**: "No uses lenguaje técnico. Máximo 200 palabras. No menciones la palabra IA."\n\n'
        'Hablar bien con una IA es una habilidad que se aprende con práctica. Cada hora invertida te ahorra muchas más después.',
    quiz: const [
      QuizPregunta(
        texto: '¿Cuál de estos es un mejor prompt?',
        opciones: [
          '"Escribe algo sobre programación."',
          '"Eres profesor. Explica qué es una variable a un niño de 10 años en 3 oraciones con un ejemplo cotidiano."',
          '"Programación, por favor."',
          '"Hola IA, ¿qué tal?"',
        ],
        correcta: 1,
        explicacion:
            'Rol + objetivo claro + audiencia + restricciones específicas. Casi siempre da mejores resultados.',
      ),
      QuizPregunta(
        texto: '¿Qué técnica consiste en pedirle a la IA que razone paso a paso?',
        opciones: [
          'Brain storming',
          'Chain of thought (cadena de pensamiento)',
          'Hot encoding',
          'Lazy evaluation',
        ],
        correcta: 1,
        explicacion:
            'Chain of thought mejora notablemente problemas matemáticos, lógicos o de razonamiento complejo.',
      ),
      QuizPregunta(
        texto: '¿Qué es un prompt "few-shot"?',
        opciones: [
          'Un prompt muy corto',
          'Un prompt que incluye varios ejemplos del resultado deseado',
          'Un prompt en otro idioma',
          'Un prompt sin signos de puntuación',
        ],
        correcta: 1,
        explicacion:
            'Few-shot le muestra al modelo el patrón con 2-3 ejemplos antes de pedirle la respuesta nueva.',
      ),
    ],
  ),

  ArticleModel(
    id: 'ai_004',
    titulo: 'Cómo hablarle efectivamente a una IA',
    categoria: 'agentes_ia',
    nivel: 'basico',
    tiempoLecturaMin: 5,
    colorHex: 'FF6B35',
    resumen:
        'Más allá de los prompts: las costumbres de quienes sacan partido real a ChatGPT, Claude o Gemini todos los días.',
    curiosidad:
        'Los modelos grandes responden con una "temperatura" entre 0 y 2: a 0 son predecibles y secos, a 1.5 son creativos pero más erráticos. La mayoría usa 0.7 por defecto.',
    tags: ['llm', 'productividad', 'practica'],
    articulosRelacionados: ['ai_003', 'ai_006'],
    contenido:
        'Una IA no es un buscador ni un humano. Tiene reglas propias y, cuando las entiendes, deja de ser un truco de feria y se convierte en una herramienta de trabajo seria.\n\n'
        '## Trata a la IA como a un nuevo empleado brillante pero sin memoria\n\n'
        'Es muy inteligente, sabe muchísimo, pero no recuerda lo que hablaste ayer ni conoce tu negocio. Cada conversación nueva empieza desde cero. Dale el contexto cada vez, no asumas que sabe quién eres ni qué hiciste antes.\n\n'
        '## Itera, no rezes\n\n'
        'La primera respuesta casi nunca es perfecta. En lugar de rendirte o pegarle un prompt enorme intentando cubrir todo, conversa: "esto está bien, pero el tono es muy formal", "elimina el segundo párrafo", "pon ejemplos del sector salud en vez de banca". Cada turno mejora el resultado.\n\n'
        '## Verifica siempre datos críticos\n\n'
        'Los modelos a veces inventan ("alucinaciones") con total seguridad. Si lo que pides es importante (fechas, citas, números, leyes), pídele las fuentes y compruébalas. Para escribir un email no pasa nada, para un dictamen médico es inaceptable.\n\n'
        '## Usa la IA para pensar, no para reemplazar\n\n'
        'Los mejores resultados vienen cuando la IA es tu asistente, no tu sustituto. Pídele 5 ángulos diferentes de un problema, no la respuesta única. Pídele que te critique tu propio borrador. Pídele que juegue el rol de un cliente difícil para preparar una reunión.\n\n'
        '## Lo que NO debes hacer\n\n'
        '- Compartir información confidencial real (datos de clientes, contraseñas, números de tarjeta) en chats sin garantías de privacidad.\n'
        '- Copiar y pegar la respuesta sin leerla, especialmente código.\n'
        '- Asumir que es objetiva: los modelos heredan sesgos de los datos con los que fueron entrenados.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué es una "alucinación" en el contexto de IA?',
        opciones: [
          'Cuando la IA se apaga sola',
          'Cuando inventa información que suena correcta pero no lo es',
          'Cuando habla en otro idioma',
          'Cuando se conecta a internet',
        ],
        correcta: 1,
        explicacion:
            'Los LLMs generan texto plausible aunque sea falso. Verificar datos importantes es responsabilidad del usuario.',
      ),
      QuizPregunta(
        texto: '¿Cuál es la mejor forma de mejorar una respuesta poco satisfactoria?',
        opciones: [
          'Empezar una conversación nueva desde cero',
          'Iterar: dar feedback específico sobre qué cambiar',
          'Repetir el mismo prompt más veces',
          'Gritarle en mayúsculas',
        ],
        correcta: 1,
        explicacion:
            'Conversar y refinar paso a paso da mejores resultados que reescribir el prompt original infinitas veces.',
      ),
      QuizPregunta(
        texto: '¿Qué debes evitar al usar una IA pública?',
        opciones: [
          'Pedir explicaciones largas',
          'Compartir información confidencial sin garantías de privacidad',
          'Hacer preguntas en español',
          'Pedir ejemplos',
        ],
        correcta: 1,
        explicacion:
            'Datos sensibles, credenciales o información de clientes nunca deben copiarse a un chat sin contrato adecuado.',
      ),
    ],
  ),

  ArticleModel(
    id: 'ai_005',
    titulo: 'Historia de la IA: de Turing a ChatGPT',
    categoria: 'agentes_ia',
    nivel: 'basico',
    tiempoLecturaMin: 7,
    colorHex: 'C0392B',
    resumen:
        'Un recorrido por los 70 años que llevaron de las máquinas teóricas a los chatbots que escriben mejor que muchos humanos.',
    curiosidad:
        'En los años 80, los expertos predijeron que las IAs alcanzarían inteligencia general en 10 años. Llevamos 40 años repitiendo esa predicción.',
    tags: ['historia', 'turing', 'ia'],
    articulosRelacionados: ['ai_007', 'ai_008'],
    contenido:
        'La historia de la IA es una montaña rusa de promesas exageradas, decepciones y avances reales. Conocerla ayuda a entender por qué hoy estamos en un boom, y por qué los inviernos pueden volver.\n\n'
        '## 1936-1956: las semillas\n\n'
        'Alan Turing define qué puede computarse. En 1950 propone el famoso "Test de Turing": si una máquina puede engañar a un humano por escrito, debe considerarse inteligente. En 1956, en Dartmouth, John McCarthy acuña el término "Inteligencia Artificial" y arranca el campo oficialmente.\n\n'
        '## 1956-1974: optimismo desbordado\n\n'
        'Los primeros programas resuelven problemas matemáticos y juegan a las damas. Los investigadores prometen que en una década habrá robots iguales a humanos. Los gobiernos invierten millones.\n\n'
        '## 1974-1980: el primer invierno\n\n'
        'Las promesas no se cumplen. Los sistemas no escalan. Los presupuestos se cortan. La IA pasa de moda. Es el primer "AI winter".\n\n'
        '## 1980-1987: sistemas expertos\n\n'
        'Vuelve la inversión con sistemas basados en reglas para dominios específicos (diagnóstico médico, configuración de hardware). Funcionan, pero son frágiles y caros de mantener.\n\n'
        '## 1987-1993: segundo invierno\n\n'
        'El hype baja otra vez. Las redes neuronales casi se abandonan; pocos siguen creyendo en ellas.\n\n'
        '## 1997: Deep Blue vence a Kasparov\n\n'
        'La computadora de IBM gana al campeón mundial de ajedrez. Es un hito mediático.\n\n'
        '## 2012: AlexNet despierta al deep learning\n\n'
        'Una red neuronal profunda gana el reto ImageNet por margen amplio. Comienza la era moderna del deep learning, impulsada por GPUs baratas y datasets masivos.\n\n'
        '## 2017-presente: Transformers y LLMs\n\n'
        '2017 trae el paper de Transformers. 2018: GPT-1. 2020: GPT-3 sorprende al mundo. 2022: ChatGPT lo lleva al público. 2023-2024: GPT-4, Claude, Gemini compiten cara a cara.\n\n'
        'La IA llevaba décadas avanzando en silencio. El momento ChatGPT no fue magia: fue 70 años de trabajo apilado.',
    quiz: const [
      QuizPregunta(
        texto: '¿En qué año se acuñó oficialmente el término "Inteligencia Artificial"?',
        opciones: ['1936', '1956', '1980', '2012'],
        correcta: 1,
        explicacion:
            'John McCarthy lo acuñó en la conferencia de Dartmouth en 1956, considerada el nacimiento del campo.',
      ),
      QuizPregunta(
        texto: '¿Qué fue un "AI winter"?',
        opciones: [
          'Un congreso en invierno',
          'Un periodo de bajo financiamiento y desilusión con la IA',
          'Un tipo de algoritmo',
          'Una IA que se congelaba',
        ],
        correcta: 1,
        explicacion:
            'Hubo dos grandes inviernos de IA cuando las expectativas no se cumplieron y la inversión se desplomó.',
      ),
      QuizPregunta(
        texto: '¿Qué evento marcó el inicio de la era moderna del deep learning?',
        opciones: [
          'Deep Blue vs Kasparov (1997)',
          'AlexNet ganando ImageNet (2012)',
          'El primer iPhone (2007)',
          'El lanzamiento de Windows 95',
        ],
        correcta: 1,
        explicacion:
            'AlexNet demostró en 2012 que las redes profundas podían superar a métodos clásicos por amplio margen.',
      ),
    ],
  ),

  ArticleModel(
    id: 'ai_006',
    titulo: '¿Cómo funciona ChatGPT?',
    categoria: 'agentes_ia',
    nivel: 'intermedio',
    tiempoLecturaMin: 7,
    colorHex: 'FF6B35',
    resumen:
        'Tokens, contexto, temperatura y predicción de la siguiente palabra: cómo realmente funciona un modelo de lenguaje moderno.',
    curiosidad:
        'ChatGPT no entiende el mundo. Solo predice qué token (trozo de texto) es más probable que venga después del anterior. Lo sorprendente es que con suficiente escala, esa predicción imita la comprensión.',
    tags: ['chatgpt', 'llm', 'tokens', 'fundamentos'],
    articulosRelacionados: ['ai_002', 'ai_003', 'cd_003'],
    contenido:
        'ChatGPT parece magia, pero por dentro hace algo conceptualmente simple: predice el siguiente trozo de texto, una y otra vez, hasta formar una respuesta completa.\n\n'
        '## Los tokens, no las palabras\n\n'
        'El modelo no trabaja con palabras enteras sino con tokens: piezas que pueden ser palabras, partes de palabras o signos. "Aprender" puede ser un solo token, "antidisestablishmentarianism" puede ser cinco. En español, alrededor de 1 palabra equivale a 1.3 tokens en promedio.\n\n'
        '## El contexto: lo que recuerda\n\n'
        'Cada modelo tiene una "ventana de contexto": el máximo de tokens que puede mantener en mente. GPT-3.5 tenía 4.000 tokens, GPT-4 tiene hasta 128.000. Si tu conversación supera ese límite, las primeras partes empiezan a olvidarse.\n\n'
        '## La predicción token a token\n\n'
        'Cuando pides una respuesta, el modelo calcula la probabilidad de cada token posible siguiente, elige uno, lo añade, vuelve a calcular el siguiente, y así hasta terminar. Por eso a veces ves el texto "fluir" letra a letra: realmente se está generando en ese momento.\n\n'
        '## La temperatura\n\n'
        'Es un parámetro que controla cuán predecible o creativo es el modelo:\n\n'
        '- Temperatura 0: siempre elige el token más probable. Respuestas casi idénticas si repites la pregunta.\n'
        '- Temperatura 1: balance habitual entre coherencia y variedad.\n'
        '- Temperatura 2: muy creativo y más errático, útil para escritura artística pero peligroso para tareas precisas.\n\n'
        '## Entrenamiento en dos fases\n\n'
        '1. **Pre-entrenamiento**: el modelo lee millones de páginas web, libros y código. Aprende patrones generales del lenguaje. Cuesta millones de dólares en cómputo.\n'
        '2. **Fine-tuning con feedback humano (RLHF)**: humanos evalúan respuestas y enseñan al modelo a ser útil, seguro y educado. Esto es lo que diferencia a un modelo "base" de un chatbot pulido.\n\n'
        'Cuando entiendes esto, dejas de ver a ChatGPT como mágico y empiezas a usarlo como herramienta.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué hace exactamente ChatGPT al generar texto?',
        opciones: [
          'Busca la respuesta en Google y la reescribe',
          'Predice el siguiente token más probable, una y otra vez',
          'Lee tu mente',
          'Consulta una base de datos de respuestas pre-escritas',
        ],
        correcta: 1,
        explicacion:
            'Es un predictor secuencial: cada token se elige basándose en los tokens previos.',
      ),
      QuizPregunta(
        texto: '¿Qué controla el parámetro "temperatura"?',
        opciones: [
          'La velocidad de respuesta',
          'El nivel de creatividad/variabilidad de las respuestas',
          'El idioma de salida',
          'El precio por consulta',
        ],
        correcta: 1,
        explicacion:
            'Temperatura baja → respuestas predecibles. Alta → más creativas pero menos consistentes.',
      ),
      QuizPregunta(
        texto: '¿Qué es la "ventana de contexto" de un modelo?',
        opciones: [
          'La pantalla del navegador',
          'La cantidad máxima de tokens que puede mantener en memoria',
          'El tiempo que tarda en responder',
          'El número de usuarios simultáneos',
        ],
        correcta: 1,
        explicacion:
            'Si tu conversación supera la ventana, las partes más viejas empiezan a olvidarse y el modelo pierde contexto.',
      ),
    ],
  ),

  ArticleModel(
    id: 'ai_007',
    titulo: 'Sesgos en IA: por qué importan',
    categoria: 'agentes_ia',
    nivel: 'intermedio',
    tiempoLecturaMin: 6,
    colorHex: 'C0392B',
    resumen:
        'Los modelos heredan los sesgos de sus datos. Aprende cómo se cuelan, qué daño causan y cómo se intenta mitigarlos.',
    curiosidad:
        'Un sistema de IA usado en EEUU para predecir reincidencia criminal etiquetaba como "alto riesgo" a personas negras al doble que a blancas con historiales similares. Se llamaba COMPAS y se usó en cortes reales.',
    tags: ['etica', 'sesgo', 'ia'],
    articulosRelacionados: ['ai_005', 'ai_008'],
    contenido:
        'Una IA no es objetiva por arte de magia. Aprende de los datos que le damos, y si esos datos reflejan los prejuicios de la sociedad, el modelo los reproducirá y amplificará.\n\n'
        '## De dónde vienen los sesgos\n\n'
        '- **Sesgo de muestra**: si el dataset solo tiene fotos de hombres blancos, el modelo fallará con personas distintas. Sistemas tempranos de reconocimiento facial tenían tasas de error 10 veces más altas con mujeres negras que con hombres blancos.\n'
        '- **Sesgo histórico**: los datos del pasado reflejan injusticias. Si una empresa históricamente contrató más hombres, un modelo entrenado con esos datos rechazará currículums femeninos.\n'
        '- **Sesgo de etiquetado**: las personas que etiquetan datos también tienen prejuicios, y eso se cuela.\n'
        '- **Sesgo algorítmico**: a veces el algoritmo en sí amplifica patrones minoritarios.\n\n'
        '## Casos reales que cambiaron la conversación\n\n'
        '- Amazon abandonó un sistema de IA para selección de personal porque penalizaba currículums con la palabra "femenino" o nombres de universidades para mujeres.\n'
        '- Sistemas de Google Photos clasificaron a personas negras como "gorilas" en 2015. Tardaron años en resolverlo.\n'
        '- En Holanda, un algoritmo gubernamental acusó falsamente a miles de familias inmigrantes de fraude en subsidios, dejándolas en la ruina. Provocó la caída del gobierno en 2021.\n\n'
        '## Cómo se intenta combatir\n\n'
        '- Equipos diversos diseñando y revisando los sistemas.\n'
        '- Auditorías regulares de los modelos en producción.\n'
        '- Datasets balanceados y representativos.\n'
        '- Transparencia sobre los datos usados y los límites del modelo.\n'
        '- Regulación: la Unión Europea aprobó en 2024 el AI Act, que clasifica IAs por nivel de riesgo y exige controles.\n\n'
        'Una IA sesgada que se usa a gran escala puede causar más daño que cualquier humano sesgado. Por eso este tema importa.',
    quiz: const [
      QuizPregunta(
        texto: '¿Por qué una IA puede ser sesgada?',
        opciones: [
          'Porque tiene voluntad propia',
          'Porque aprende de datos que reflejan los sesgos del mundo real',
          'Porque la programan con odio',
          'Porque le pagan poco',
        ],
        correcta: 1,
        explicacion:
            'El sesgo viene principalmente de los datos. Si los datos son sesgados, el modelo los aprenderá.',
      ),
      QuizPregunta(
        texto: '¿Qué pasó con el sistema de selección de personal de Amazon?',
        opciones: [
          'Funcionó perfecto',
          'Fue abandonado porque discriminaba a mujeres',
          'Lo compró Google',
          'Es el más usado del mundo',
        ],
        correcta: 1,
        explicacion:
            'Como históricamente Amazon había contratado más hombres, el modelo aprendió a penalizar señales asociadas a mujeres.',
      ),
      QuizPregunta(
        texto: '¿Qué es el "AI Act" europeo?',
        opciones: [
          'Una película',
          'Una ley que regula la IA por nivel de riesgo',
          'Un curso online',
          'Un evento anual',
        ],
        correcta: 1,
        explicacion:
            'El AI Act, aprobado en 2024, exige más transparencia y controles a los sistemas de IA según su riesgo.',
      ),
    ],
  ),

  ArticleModel(
    id: 'ai_008',
    titulo: 'Ética de los LLMs: privacidad, derechos y responsabilidad',
    categoria: 'agentes_ia',
    nivel: 'intermedio',
    tiempoLecturaMin: 6,
    colorHex: 'C0392B',
    resumen:
        'Los grandes modelos de lenguaje abren preguntas nuevas: ¿quién es dueño del texto generado? ¿Es legal entrenar con libros con derechos?',
    curiosidad:
        'En 2023, el New York Times demandó a OpenAI por usar millones de sus artículos para entrenar GPT sin permiso. El caso podría reescribir las reglas de copyright para IA.',
    tags: ['etica', 'llm', 'legal'],
    articulosRelacionados: ['ai_005', 'ai_007'],
    contenido:
        'Los LLMs nos sorprendieron tan rápido que las leyes y las costumbres no han alcanzado a ponerse al día. Hay debates abiertos que definirán cómo será la IA en los próximos años.\n\n'
        '## ¿Quién es dueño de lo que genera una IA?\n\n'
        'No hay respuesta clara. En EEUU, la Oficina de Copyright decidió que el material generado por IA sin intervención humana significativa no puede registrarse como propiedad intelectual. Pero si tú escribes el prompt, editas y combinas, el panorama cambia. Cada país sigue debatiendo.\n\n'
        '## ¿Es legal entrenar con todo lo de internet?\n\n'
        'Los grandes modelos aprendieron leyendo libros, artículos periodísticos, foros y código sin pedir permiso a sus autores. Autores, ilustradores, programadores y medios han demandado. Las cortes deciden si eso es uso legítimo o robo masivo. Las respuestas aún se están escribiendo.\n\n'
        '## Privacidad\n\n'
        'Lo que escribes en un chat puede ser usado para entrenar futuras versiones del modelo, dependiendo del servicio. ChatGPT permite desactivarlo. Empresas serias usan APIs con cláusulas contractuales que prohíben esa reutilización. Para datos sensibles esto no es opcional.\n\n'
        '## Daños sociales reales\n\n'
        '- Generación masiva de desinformación creíble.\n'
        '- Suplantación de voz, imagen y video (deepfakes).\n'
        '- Pérdida de empleos en sectores creativos sin transición clara.\n'
        '- Concentración de poder en pocas empresas que pueden permitirse entrenar modelos enormes.\n\n'
        '## Lo que puedes hacer hoy\n\n'
        '- Verifica antes de compartir contenido que pueda haber sido generado por IA.\n'
        '- Atribuye explícitamente cuando uses material generado.\n'
        '- No subas datos sensibles de terceros a servicios públicos.\n'
        '- Opina y participa: estas leyes se están escribiendo ahora, y la voz pública pesa.\n\n'
        'La tecnología no es neutral. Sus efectos dependen de las decisiones que tomemos colectivamente sobre ella.',
    quiz: const [
      QuizPregunta(
        texto: '¿Quién es legalmente dueño del texto que genera una IA, según la Oficina de Copyright de EEUU?',
        opciones: [
          'La empresa que creó la IA',
          'No hay copyright si no hubo intervención humana significativa',
          'El gobierno',
          'Cualquiera que lo copie primero',
        ],
        correcta: 1,
        explicacion:
            'En EEUU, material generado puramente por IA no es registrable. La intervención humana creativa cambia el panorama.',
      ),
      QuizPregunta(
        texto: '¿Qué demandó el New York Times a OpenAI en 2023?',
        opciones: [
          'Por hacer un chatbot lento',
          'Por usar millones de sus artículos para entrenar GPT sin permiso',
          'Por copiar su logo',
          'Por contratar a su personal',
        ],
        correcta: 1,
        explicacion:
            'El caso es un precedente clave para definir si entrenar con material con copyright es uso legítimo o infracción.',
      ),
      QuizPregunta(
        texto: '¿Qué precaución debes tomar con datos sensibles y servicios públicos de IA?',
        opciones: [
          'Compartir todo libremente',
          'No subir datos confidenciales sin garantías contractuales de privacidad',
          'Borrar la conversación después',
          'Cambiar de IA cada semana',
        ],
        correcta: 1,
        explicacion:
            'Sin cláusulas claras, lo que escribes puede usarse para entrenar futuros modelos. Para datos sensibles es crítico verificar.',
      ),
    ],
  ),

  // ═════════════════════════════ CIBER PROFUNDO ═════════════════════════════

  ArticleModel(
    id: 'cy_004',
    titulo: 'Contraseñas: por qué la tuya probablemente es mala',
    categoria: 'ciberseguridad',
    nivel: 'basico',
    tiempoLecturaMin: 5,
    colorHex: '00E5FF',
    resumen:
        'Las contraseñas son el primer eslabón roto. Aprende qué hace fuerte una contraseña, qué herramientas usar y por qué tu memoria ya no alcanza.',
    curiosidad:
        'La contraseña "123456" sigue siendo la más usada del mundo. Aparece en más de 23 millones de fugas de datos. Una computadora moderna la rompe en menos de 1 segundo.',
    tags: ['contrasenas', 'autenticacion', 'seguridad'],
    articulosRelacionados: ['cy_002', 'cy_013'],
    contenido:
        'Si reutilizas la misma contraseña en varios sitios, con que solo uno sea hackeado, los atacantes prueban automáticamente esas credenciales en docenas de servicios más. Se llama credential stuffing y es masivo.\n\n'
        '## Qué hace fuerte una contraseña\n\n'
        '- **Longitud**: 12 caracteres es el mínimo decente hoy. Cada carácter extra multiplica el tiempo de crackeo.\n'
        '- **Aleatoriedad**: una frase memorable como "MiPerroSeLlamaLuna2020" se descifra mucho más rápido que algo aleatorio como "k\$9!Lp@2Xn#4".\n'
        '- **Únicas por sitio**: nunca repitas contraseñas entre tu banco y un foro casual.\n\n'
        '## Frase de paso o gestor: elige una\n\n'
        'Hay dos estrategias válidas:\n\n'
        '1. **Frases largas memorizables** ("CaballoCorreEnMontañaConRayos1812"): difíciles de romper por fuerza bruta, fáciles de recordar.\n'
        '2. **Gestor de contraseñas** (Bitwarden, 1Password, KeePass): genera contraseñas aleatorias de 20+ caracteres y las recuerda por ti. Solo tienes que recordar UNA contraseña maestra muy fuerte.\n\n'
        'La opción 2 escala mejor: hoy promedias 100+ cuentas online. Memorizarlas es imposible.\n\n'
        '## Lo que NO funciona\n\n'
        '- Cambiar tu contraseña cada 3 meses (los expertos hoy lo desaconsejan: induce a usar variaciones débiles).\n'
        '- Pedir caracteres especiales obligatorios (genera "Password1!" en lugar de seguridad real).\n'
        '- Confiar solo en preguntas de seguridad (tu primera mascota suele estar en Facebook).\n\n'
        '## Verifica si te hackearon\n\n'
        'Entra a haveibeenpwned.com con tu email. Te dice en qué brechas históricas apareció tu correo y qué datos se filtraron. Si algo aparece: cambia esa contraseña YA, sobre todo si la reusas.',
    quiz: const [
      QuizPregunta(
        texto: '¿Cuál es la mínima longitud de contraseña recomendada hoy?',
        opciones: ['6', '8', '12', '20'],
        correcta: 2,
        explicacion:
            '12 caracteres es el mínimo decente. Cada carácter extra multiplica exponencialmente el tiempo de fuerza bruta.',
      ),
      QuizPregunta(
        texto: '¿Qué es credential stuffing?',
        opciones: [
          'Una receta de cocina',
          'Reutilizar credenciales filtradas para probar en otros servicios',
          'Crear contraseñas largas',
          'Cifrar las contraseñas',
        ],
        correcta: 1,
        explicacion:
            'Los atacantes prueban credenciales filtradas en otros servicios. Si reutilizas, multiplicas el daño de cada fuga.',
      ),
      QuizPregunta(
        texto: '¿Cuál es la mejor estrategia para gestionar muchas contraseñas?',
        opciones: [
          'Recordarlas todas en tu cabeza',
          'Apuntarlas en un papel pegado al monitor',
          'Usar un gestor de contraseñas con clave maestra fuerte',
          'Usar la misma para todo',
        ],
        correcta: 2,
        explicacion:
            'Un gestor genera contraseñas aleatorias únicas y las recuerda. Solo memorizas una clave maestra.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_007',
    titulo: 'SQL Injection: el bug que aún hackea bancos',
    categoria: 'ciberseguridad',
    nivel: 'intermedio',
    tiempoLecturaMin: 6,
    colorHex: '00E5FF',
    resumen:
        'Lleva 25 años en el OWASP Top 10 y sigue rompiendo aplicaciones reales. Aprende cómo funciona y cómo se evita.',
    curiosidad:
        'En 2008, Heartland Payment Systems perdió 130 millones de tarjetas de crédito por una inyección SQL. Costó más de 140 millones de dólares en multas y arreglos.',
    tags: ['sql', 'inyeccion', 'web', 'owasp'],
    articulosRelacionados: ['cy_002', 'cy_011'],
    contenido:
        'Una inyección SQL ocurre cuando una aplicación construye consultas a la base de datos pegando texto del usuario directamente, sin escapar comillas ni separar datos de instrucciones.\n\n'
        '## El ataque clásico en 1 línea\n\n'
        'Imagina un login que hace: `SELECT * FROM users WHERE name=\'{user}\' AND pass=\'{pass}\'`. Si el atacante escribe como usuario `admin\' --`, la consulta resulta `SELECT * FROM users WHERE name=\'admin\' -- AND pass=\'...\'`. El `--` comenta el resto y entra sin contraseña.\n\n'
        '## Lo que pueden hacer\n\n'
        '- Saltarse autenticación.\n'
        '- Leer toda la base de datos: usuarios, contraseñas, tarjetas.\n'
        '- Borrar tablas.\n'
        '- En casos graves, ejecutar comandos del sistema operativo del servidor.\n\n'
        '## Cómo se previene de verdad\n\n'
        '1. **Consultas parametrizadas (prepared statements)**: la base de datos recibe la consulta y los datos por separado. La variable nunca se interpreta como código SQL.\n'
        '2. **ORM moderno** (Sequelize, SQLAlchemy, Hibernate): cuando lo usas correctamente, parametriza por ti.\n'
        '3. **Principio de mínimo privilegio**: la cuenta de la app no debería poder borrar tablas. Solo lectura/escritura de las tablas que necesita.\n'
        '4. **WAF (Web Application Firewall)** como Cloudflare: filtra patrones sospechosos antes de llegar a tu app.\n\n'
        '## Cómo probarlo éticamente\n\n'
        'DVWA, sqlmap (con permiso) y plataformas como TryHackMe tienen labs específicos. Nunca pruebes en sistemas que no son tuyos: es delito.',
    quiz: const [
      QuizPregunta(
        texto: '¿Cuál es la defensa más efectiva contra SQL Injection?',
        opciones: [
          'Esconder los mensajes de error',
          'Usar consultas parametrizadas (prepared statements)',
          'Cambiar de motor de base de datos',
          'Bloquear el carácter "a"',
        ],
        correcta: 1,
        explicacion:
            'Las consultas parametrizadas separan código de datos, eliminando la causa raíz.',
      ),
      QuizPregunta(
        texto: 'En la cadena `admin\' -- `, ¿qué hace el `--`?',
        opciones: [
          'Resta valores',
          'Comenta el resto de la consulta SQL',
          'Cambia mayúsculas',
          'Hace ping al servidor',
        ],
        correcta: 1,
        explicacion:
            'En SQL, `--` inicia un comentario. Todo lo que sigue se ignora, saltándose validaciones.',
      ),
      QuizPregunta(
        texto: '¿Qué principio recomienda dar a la app de base de datos los menores permisos posibles?',
        opciones: [
          'Principio de máximo privilegio',
          'Principio de mínimo privilegio',
          'Principio de privacidad',
          'Principio de Pareto',
        ],
        correcta: 1,
        explicacion:
            'Mínimo privilegio: si la cuenta no puede hacer DROP, ningún ataque puede borrar tablas.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_008',
    titulo: 'XSS y CSRF: ataques en tu navegador',
    categoria: 'ciberseguridad',
    nivel: 'intermedio',
    tiempoLecturaMin: 6,
    colorHex: '00E5FF',
    resumen:
        'Dos ataques web clásicos que aprovechan que el navegador confía demasiado. Aprende cómo funcionan y cómo se mitigan.',
    curiosidad:
        'En 2010, un gusano XSS llamado Samy se propagó por MySpace y en 20 horas infectó a más de 1 millón de perfiles. Su autor recibió libertad condicional y prohibición de tocar computadoras por años.',
    tags: ['xss', 'csrf', 'web', 'navegador'],
    articulosRelacionados: ['cy_007', 'cy_011'],
    contenido:
        'XSS y CSRF parecen primos hermanos pero atacan cosas distintas. Conocer ambos es esencial para cualquiera que construya o use webs.\n\n'
        '## XSS — Cross-Site Scripting\n\n'
        'Un atacante logra que tu navegador ejecute JavaScript malicioso desde un sitio legítimo. Tres variantes:\n\n'
        '- **Reflejado**: el código viene en la URL y el sitio lo devuelve en la respuesta sin sanitizar.\n'
        '- **Almacenado** (el peor): el código se guarda en la base de datos del sitio (por ejemplo, en un comentario) y se ejecuta cada vez que alguien lo ve.\n'
        '- **DOM-based**: ocurre puramente en el navegador, sin que el servidor lo note.\n\n'
        'Lo que pueden hacer: robar tus cookies de sesión, suplantarte, instalar keyloggers en la página, redirigirte a phishing.\n\n'
        '## CSRF — Cross-Site Request Forgery\n\n'
        'El atacante te engaña para que tu navegador envíe una petición autenticada que no querías. Ejemplo: estás logueado en tu banco. Visitas una web maliciosa. La web hace que tu navegador envíe automáticamente `POST /transferir?cuenta=atacante&monto=1000` al banco. Como tienes la cookie de sesión, el banco lo acepta.\n\n'
        '## Cómo se previenen\n\n'
        '**Contra XSS**:\n'
        '- Sanitizar y escapar TODA entrada de usuario antes de mostrarla.\n'
        '- Cabeceras CSP (Content Security Policy) que limitan qué scripts puede ejecutar tu página.\n'
        '- Cookies con flag `HttpOnly` para que JavaScript no pueda leerlas.\n\n'
        '**Contra CSRF**:\n'
        '- Tokens CSRF únicos por sesión que cada formulario debe enviar.\n'
        '- Cookies con `SameSite=Strict` (las cookies no se envían en peticiones desde otros dominios).\n'
        '- Verificación de cabecera `Origin` y `Referer`.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué tipo de XSS es el más peligroso?',
        opciones: ['Reflejado', 'Almacenado', 'DOM-based', 'Cifrado'],
        correcta: 1,
        explicacion:
            'El XSS almacenado se ejecuta para cada visitante porque vive en la base de datos del sitio.',
      ),
      QuizPregunta(
        texto: '¿Qué es CSRF en esencia?',
        opciones: [
          'Engañar al navegador para hacer peticiones autenticadas que el usuario no quiere',
          'Robar contraseñas por la calle',
          'Cifrado simétrico avanzado',
          'Un protocolo de chat',
        ],
        correcta: 0,
        explicacion:
            'CSRF abusa de la confianza del sitio en tu sesión activa.',
      ),
      QuizPregunta(
        texto: '¿Qué flag de cookie evita que JavaScript la lea?',
        opciones: ['Secure', 'HttpOnly', 'Path', 'Domain'],
        correcta: 1,
        explicacion:
            'HttpOnly bloquea el acceso desde JavaScript, mitigando el robo de sesiones por XSS.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_009',
    titulo: 'DDoS: cuando te tiran a base de tráfico',
    categoria: 'ciberseguridad',
    nivel: 'basico',
    tiempoLecturaMin: 5,
    colorHex: '00E5FF',
    resumen:
        'Distributed Denial of Service: cómo miles de máquinas pueden tumbar a una empresa entera y qué se hace al respecto.',
    curiosidad:
        'El ataque DDoS más grande registrado pico arriba de 3.47 Tbps en 2021 contra Azure. Esa cantidad de tráfico equivale aproximadamente a 350 películas en 4K transmitiéndose por segundo.',
    tags: ['ddos', 'red', 'disponibilidad'],
    articulosRelacionados: ['cy_001', 'cy_002'],
    contenido:
        'Un ataque DDoS no roba ni cifra datos: simplemente satura un servicio con tantísimo tráfico que los usuarios legítimos no pueden usarlo. El daño es indisponibilidad, no robo.\n\n'
        '## Cómo se monta\n\n'
        'El atacante controla una **botnet**: miles o millones de dispositivos infectados (PCs, routers, cámaras IP, IoT). Todos atacan al mismo objetivo al mismo tiempo. La víctima no puede simplemente bloquear "la IP del atacante" porque hay millones.\n\n'
        '## Tipos principales\n\n'
        '- **Volumétricos**: saturan el ancho de banda con tráfico basura (UDP flood, ICMP flood).\n'
        '- **De protocolo**: agotan recursos del servidor con peticiones malformadas (SYN flood).\n'
        '- **De aplicación**: hacen peticiones legítimas pero muy costosas (búsquedas pesadas, descargas grandes) para colapsar la app sin saturar la red.\n\n'
        '## Por qué importa\n\n'
        'Una hora caído de una tienda online puede costar millones. Un DDoS contra un banco minutos antes de un anuncio importante puede mover mercados. Es por eso que existen industrias enteras dedicadas a mitigarlo.\n\n'
        '## Cómo se defienden las empresas serias\n\n'
        '- **CDN con anti-DDoS** (Cloudflare, Akamai, AWS Shield): absorben el tráfico antes de que llegue a tu servidor.\n'
        '- **Rate limiting**: limitar cuántas peticiones puede hacer una IP por segundo.\n'
        '- **Listas negras dinámicas**: aprender los patrones del ataque y bloquearlos.\n'
        '- **Capacidad horizontal**: escalar servidores automáticamente cuando el tráfico sube.\n\n'
        'Un usuario común no monta defensa contra DDoS — eso es trabajo del proveedor de hosting. Lo importante es **no formar parte de la botnet**: mantén tus dispositivos actualizados y no instales software pirata.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué busca conseguir un ataque DDoS?',
        opciones: [
          'Robar contraseñas',
          'Cifrar archivos',
          'Hacer un servicio indisponible saturándolo',
          'Defraudar tarjetas',
        ],
        correcta: 2,
        explicacion:
            'DDoS = denegación de servicio distribuida. El objetivo es tirar el servicio, no robar.',
      ),
      QuizPregunta(
        texto: '¿Qué es una botnet?',
        opciones: [
          'Una red social de robots',
          'Una red de dispositivos infectados controlados remotamente',
          'Un tipo de antivirus',
          'Una plataforma de chat',
        ],
        correcta: 1,
        explicacion:
            'Las botnets agrupan miles de dispositivos comprometidos para lanzar ataques coordinados.',
      ),
      QuizPregunta(
        texto: '¿Cuál es una defensa típica contra DDoS volumétrico?',
        opciones: [
          'Apagar el servidor',
          'Usar una CDN con protección anti-DDoS (Cloudflare, Akamai)',
          'Cambiar contraseñas',
          'Reiniciar el módem',
        ],
        correcta: 1,
        explicacion:
            'Las CDN absorben el tráfico malicioso antes de que llegue al servidor real.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_010',
    titulo: 'Man-in-the-Middle: el peligro del WiFi público',
    categoria: 'ciberseguridad',
    nivel: 'basico',
    tiempoLecturaMin: 5,
    colorHex: '00E5FF',
    resumen:
        'Por qué conectarte al WiFi del café sin protección puede costarte tus cuentas. Aprende cómo funciona el MITM y cómo evitarlo.',
    curiosidad:
        'Un experimento famoso en una cafetería de Ámsterdam consiguió, en 20 minutos, las contraseñas de 20 personas que se conectaron al WiFi malicioso "Free WiFi". Ninguna sospechó.',
    tags: ['mitm', 'wifi', 'red', 'privacidad'],
    articulosRelacionados: ['cy_001', 'cy_003'],
    contenido:
        'En un ataque Man-in-the-Middle (MITM), el atacante se sitúa entre tú y el servidor al que quieres conectarte. Puede leer, modificar e incluso suplantar lo que envías o recibes.\n\n'
        '## Escenarios típicos\n\n'
        '- **WiFi público abierto**: cualquiera en la misma red puede ver el tráfico no cifrado.\n'
        '- **Evil twin**: el atacante crea un punto de acceso falso con el mismo nombre que el legítimo ("Aeropuerto_Free"). Te conectas y todo tu tráfico pasa por él.\n'
        '- **ARP spoofing**: en una red local, el atacante engaña a tu equipo para que crea que él es el router.\n'
        '- **SSL stripping**: te fuerza a una conexión HTTP en vez de HTTPS para poder leer el contenido.\n\n'
        '## Lo que pueden ver y robar\n\n'
        'Cuentas de email, sesiones de redes sociales, mensajes no cifrados, contraseñas, cookies. Si tu app o sitio no usa HTTPS, todo va en texto plano.\n\n'
        '## Cómo protegerte\n\n'
        '1. **Solo HTTPS**: nunca ingreses contraseñas en sitios sin candado verde. Instala "HTTPS Everywhere" en tu navegador.\n'
        '2. **VPN en redes públicas**: cifra todo tu tráfico entre tu dispositivo y el servidor VPN, haciendo inútil el MITM local.\n'
        '3. **Evita WiFis abiertos para temas sensibles**: si no hay más remedio, no entres al banco. Espera a estar en datos móviles o casa.\n'
        '4. **Verifica certificados**: si tu navegador te muestra alerta de certificado inválido, NO la ignores nunca.\n'
        '5. **Desactiva la conexión automática a WiFis conocidos**: los evil twins copian nombres de redes que tu teléfono recuerda.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué hace un atacante en un MITM?',
        opciones: [
          'Borra archivos del servidor',
          'Se sitúa entre tú y el servidor para leer o modificar el tráfico',
          'Manda spam',
          'Crea cuentas falsas',
        ],
        correcta: 1,
        explicacion:
            'El atacante intercepta la comunicación entre las dos partes legítimas.',
      ),
      QuizPregunta(
        texto: '¿Qué es un "evil twin" en redes WiFi?',
        opciones: [
          'Un gemelo malvado en una serie',
          'Un punto de acceso falso con el mismo nombre que uno legítimo',
          'Dos contraseñas iguales',
          'Un firewall doble',
        ],
        correcta: 1,
        explicacion:
            'El atacante crea una red con el mismo SSID que el WiFi real para que la gente se conecte sin notar.',
      ),
      QuizPregunta(
        texto: '¿Cuál es la defensa más efectiva contra MITM en WiFi público?',
        opciones: [
          'Usar la red de un amigo',
          'Usar una VPN que cifre todo el tráfico',
          'Cerrar la app del banco',
          'Cambiar de navegador',
        ],
        correcta: 1,
        explicacion:
            'La VPN cifra el tráfico desde tu equipo hasta el servidor VPN, haciendo inútil interceptar la red local.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_011',
    titulo: 'OWASP Top 10: la biblia de la seguridad web',
    categoria: 'ciberseguridad',
    nivel: 'avanzado',
    tiempoLecturaMin: 7,
    colorHex: '00E5FF',
    resumen:
        'Lo que cualquier desarrollador o empresa con web debería conocer: las 10 vulnerabilidades más críticas según OWASP, actualizadas en 2021.',
    curiosidad:
        'OWASP (Open Web Application Security Project) es una organización sin ánimo de lucro fundada en 2001. Su Top 10 se actualiza cada 3-4 años y es el estándar de facto que usan reguladores y auditorías en todo el mundo.',
    tags: ['owasp', 'web', 'seguridad'],
    articulosRelacionados: ['cy_007', 'cy_008'],
    contenido:
        'El OWASP Top 10 lista las vulnerabilidades web más críticas que aparecen una y otra vez en aplicaciones reales. Conocerlas es obligatorio si trabajas con software web.\n\n'
        '## Top 10 (versión 2021)\n\n'
        '1. **Broken Access Control**: usuarios acceden a recursos que no deberían ver (cambiar un ID en la URL y ver otra cuenta).\n'
        '2. **Cryptographic Failures**: datos sensibles enviados o guardados sin cifrar.\n'
        '3. **Injection**: SQL, NoSQL, OS, LDAP — todas variantes del mismo error de no separar datos de código.\n'
        '4. **Insecure Design**: el problema está en la arquitectura, no en el código. Por ejemplo, no haber pensado en limitar intentos de recuperación de contraseña.\n'
        '5. **Security Misconfiguration**: dejar configuraciones por defecto, mensajes de error muy verbosos, paneles admin expuestos.\n'
        '6. **Vulnerable and Outdated Components**: usar librerías con CVEs conocidos.\n'
        '7. **Identification and Authentication Failures**: contraseñas débiles, sesiones que no caducan, recuperación insegura.\n'
        '8. **Software and Data Integrity Failures**: cargar actualizaciones sin verificar firmas, deserializar objetos sin validar.\n'
        '9. **Security Logging and Monitoring Failures**: no detectar a tiempo un ataque porque no se registró nada.\n'
        '10. **Server-Side Request Forgery (SSRF)**: el servidor hace peticiones a URLs controladas por el atacante (por ejemplo, leer metadata interna de AWS).\n\n'
        '## Cómo usarlo en la práctica\n\n'
        '- **Como desarrollador**: revisa cada punto contra tu app. Para los que apliquen, busca buenas prácticas en owasp.org.\n'
        '- **Como auditor**: es la checklist mínima que vas a usar.\n'
        '- **Como usuario**: te ayuda a evaluar si las apps que usas son serias. Una empresa que ignora el OWASP Top 10 hoy es como un coche sin cinturones.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué es OWASP?',
        opciones: [
          'Una empresa de antivirus',
          'Una organización sin ánimo de lucro sobre seguridad web',
          'Un sistema operativo',
          'Un tipo de cifrado',
        ],
        correcta: 1,
        explicacion:
            'OWASP genera recursos abiertos de seguridad. Su Top 10 es estándar mundial.',
      ),
      QuizPregunta(
        texto: '¿Cuál de estos NO está en el OWASP Top 10?',
        opciones: [
          'Broken Access Control',
          'Injection',
          'Lentitud de la web',
          'Cryptographic Failures',
        ],
        correcta: 2,
        explicacion:
            'La lentitud no es una vulnerabilidad de seguridad sino un problema de rendimiento.',
      ),
      QuizPregunta(
        texto: '¿Qué es SSRF?',
        opciones: [
          'Un protocolo de red',
          'Server-Side Request Forgery: el servidor hace peticiones a URLs controladas por el atacante',
          'Un antivirus de Microsoft',
          'Un algoritmo de cifrado',
        ],
        correcta: 1,
        explicacion:
            'En SSRF el atacante usa el servidor como puente para acceder a recursos internos.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_012',
    titulo: 'Gestores de contraseñas: por qué los necesitas',
    categoria: 'ciberseguridad',
    nivel: 'basico',
    tiempoLecturaMin: 5,
    colorHex: '00E5FF',
    resumen:
        'Bitwarden, 1Password, KeePass: las 3 opciones serias. Aprende cuál elegir y cómo migrar sin perder tiempo.',
    curiosidad:
        'LastPass, uno de los gestores más populares por años, sufrió en 2022 una brecha donde se filtraron bóvedas cifradas de usuarios. Demostró por qué la elección del gestor importa tanto como usarlo.',
    tags: ['contrasenas', 'gestor', 'herramientas'],
    articulosRelacionados: ['cy_004', 'cy_013'],
    contenido:
        'Un gestor de contraseñas guarda todas tus credenciales cifradas en una bóveda, accesible solo con una clave maestra. Es la única forma realista de tener contraseñas únicas, largas y aleatorias en cada sitio.\n\n'
        '## Las 3 opciones serias en 2024\n\n'
        '**Bitwarden** (recomendado para la mayoría)\n'
        '- Open source, auditado independientemente.\n'
        '- Gratis con sincronización en la nube.\n'
        '- Versión Premium muy barata (10€/año) con 2FA y reportes de seguridad.\n'
        '- Apps para Windows, Mac, Linux, iOS, Android, navegadores.\n\n'
        '**1Password**\n'
        '- Pago (~3€/mes). UI más pulida.\n'
        '- "Travel Mode" oculta credenciales sensibles al cruzar fronteras.\n'
        '- Familias incluidas en el plan.\n\n'
        '**KeePass / KeePassXC**\n'
        '- 100% local: la bóveda es un archivo que tú sincronizas como quieras.\n'
        '- Más técnico de configurar pero máximo control.\n'
        '- Ideal para paranoicos o entornos sin internet.\n\n'
        '## Cómo empezar (10 minutos)\n\n'
        '1. Crea una **clave maestra fuerte** y memorizable. Es la única que vas a recordar; si la pierdes, pierdes todo. Apúntala UNA vez en papel y guárdalo en casa.\n'
        '2. Activa **2FA en el gestor mismo**.\n'
        '3. Cuando entres a un sitio, el gestor te ofrece guardar o generar la contraseña.\n'
        '4. Empieza por los sitios críticos: email principal, banco, redes sociales.\n'
        '5. En las próximas semanas, ve cambiando cada contraseña vieja por una generada por el gestor.\n\n'
        '## Errores comunes a evitar\n\n'
        '- Compartir credenciales por WhatsApp: usa la función de compartir del gestor.\n'
        '- Olvidar la clave maestra sin tener backup: úsala lo bastante seguido para no olvidarla.\n'
        '- No activar 2FA en el gestor: si alguien tiene tu clave maestra, sin 2FA tiene todo.',
    quiz: const [
      QuizPregunta(
        texto: '¿Cuál de estos gestores es completamente open source y gratuito?',
        opciones: ['LastPass', 'Bitwarden', '1Password', 'Dashlane'],
        correcta: 1,
        explicacion:
            'Bitwarden es open source, auditado y gratis para uso individual con todas las funciones esenciales.',
      ),
      QuizPregunta(
        texto: '¿Qué pasa si pierdes tu clave maestra?',
        opciones: [
          'El soporte la recupera',
          'Pierdes acceso a toda tu bóveda',
          'Se reinicia automáticamente',
          'Otro usuario te ayuda',
        ],
        correcta: 1,
        explicacion:
            'La clave maestra es lo que cifra todo. Sin ella, ni el gestor puede descifrar tu bóveda.',
      ),
      QuizPregunta(
        texto: '¿Qué debes hacer SIEMPRE con tu cuenta del gestor?',
        opciones: [
          'Compartirla con un amigo',
          'Activar autenticación en dos pasos (2FA)',
          'Repetir tu clave maestra como PIN del teléfono',
          'Subirla a la nube sin cifrar',
        ],
        correcta: 1,
        explicacion:
            'Sin 2FA, robar la clave maestra da acceso total. Con 2FA, hace falta el segundo factor.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_013',
    titulo: '2FA en profundidad: SMS no es suficiente',
    categoria: 'ciberseguridad',
    nivel: 'intermedio',
    tiempoLecturaMin: 5,
    colorHex: '00E5FF',
    resumen:
        'Por qué el código por SMS es el peor 2FA y qué alternativas reales existen. Aprende a configurar 2FA serio.',
    curiosidad:
        'En 2019, el CEO de Twitter Jack Dorsey vio su propia cuenta hackeada por "SIM swapping": los atacantes convencieron a la operadora de transferir su número a otro SIM, recibieron sus SMS de 2FA y entraron.',
    tags: ['2fa', 'autenticacion', 'mfa'],
    articulosRelacionados: ['cy_004', 'cy_012'],
    contenido:
        'La autenticación de dos factores añade un segundo paso después de tu contraseña. Pero no todos los 2FA son iguales. Hay un ranking claro de seguridad.\n\n'
        '## Ranking de menos a más seguro\n\n'
        '**1. 2FA por SMS (el peor)**\n'
        'Sigue siendo mejor que nada, pero vulnerable a SIM swapping: el atacante convence a tu operadora de transferir tu número a otro SIM y recibe los códigos. También vulnerable a interceptación SS7 (un fallo histórico de protocolo telefónico).\n\n'
        '**2. 2FA por email**\n'
        'Mejor que SMS si tu email está bien protegido. Pero si te roban el email, todo cae.\n\n'
        '**3. App TOTP (Google Authenticator, Authy, Aegis)**\n'
        'Genera códigos de 6 dígitos que cambian cada 30 segundos, calculados localmente con una semilla compartida. No depende de la red, no se puede interceptar. Recomendado para la mayoría.\n\n'
        '**4. Notificaciones push (Microsoft Authenticator, Duo)**\n'
        'El sitio te manda una notificación al teléfono para aprobar/rechazar. Cómodo y seguro si no apruebas por error.\n\n'
        '**5. Llaves físicas FIDO2/U2F (YubiKey, SoloKey, Titan)**\n'
        'El máximo. Una llave USB/NFC que firma criptográficamente el inicio de sesión. Inmune a phishing (la llave verifica el dominio real). Si proteges tu email principal y gestor de contraseñas con esto, eres prácticamente inhackeable por canal remoto.\n\n'
        '## Qué proteger primero\n\n'
        'Por orden de impacto si lo pierdes:\n'
        '1. Email principal (recupera todo lo demás).\n'
        '2. Gestor de contraseñas.\n'
        '3. Cuentas bancarias y de pago.\n'
        '4. Redes sociales con seguidores.\n'
        '5. Cuentas en la nube (Google, Apple, Microsoft).\n\n'
        '## Códigos de respaldo\n\n'
        'Cuando activas 2FA, el sitio te da códigos de respaldo. Guárdalos en tu gestor o impresos en casa. Si pierdes el teléfono y no los tienes, recuperar la cuenta puede tardar semanas o ser imposible.',
    quiz: const [
      QuizPregunta(
        texto: '¿Cuál es el método 2FA MENOS seguro?',
        opciones: [
          'App TOTP',
          'Llave física FIDO2',
          'Código por SMS',
          'Notificación push',
        ],
        correcta: 2,
        explicacion:
            'SMS es vulnerable a SIM swapping y a fallos de la red telefónica.',
      ),
      QuizPregunta(
        texto: '¿Qué hace una llave física FIDO2 que la hace inmune a phishing?',
        opciones: [
          'Verifica criptográficamente el dominio antes de autenticar',
          'Tiene una pantalla pequeña',
          'Es de oro',
          'Se conecta a internet',
        ],
        correcta: 0,
        explicacion:
            'Si el dominio no coincide con el registrado, la llave se niega. Phishing no funciona.',
      ),
      QuizPregunta(
        texto: '¿Cuál cuenta es la MÁS importante de proteger con 2FA fuerte?',
        opciones: [
          'Tu cuenta de juegos',
          'Tu email principal (sirve para recuperar el resto)',
          'Un foro casual',
          'Una app de recetas',
        ],
        correcta: 1,
        explicacion:
            'Quien controla tu email principal puede resetear casi cualquier otra cuenta.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_014',
    titulo: 'VPN: cuándo sí, cuándo no, y mitos comunes',
    categoria: 'ciberseguridad',
    nivel: 'basico',
    tiempoLecturaMin: 5,
    colorHex: '00E5FF',
    resumen:
        'Las VPNs se venden como solución mágica de privacidad. La realidad es más matizada. Aprende qué hacen, qué no, y cuándo importan.',
    curiosidad:
        'El gigante NordVPN tuvo una brecha en 2018 cuando un servidor en Finlandia fue comprometido. Tardaron 18 meses en hacerlo público. Recordatorio: una VPN solo es tan confiable como su empresa.',
    tags: ['vpn', 'privacidad', 'red'],
    articulosRelacionados: ['cy_001', 'cy_010'],
    contenido:
        'Una VPN crea un túnel cifrado entre tu dispositivo y un servidor remoto. Todo tu tráfico sale por ese servidor, haciendo que parezca venir de él, no de ti. Eso es todo lo que hace. Lo demás es marketing.\n\n'
        '## Qué SÍ resuelve una VPN\n\n'
        '- **WiFi público inseguro**: nadie en la red local puede leer tu tráfico.\n'
        '- **Geo-bloqueo**: ver contenido restringido a otro país (Netflix de otra región).\n'
        '- **Ocultar tu IP** del sitio que visitas (el sitio ve la IP del servidor VPN, no la tuya).\n'
        '- **Saltarte filtros de red** corporativos o gubernamentales (con cuidado: puede ser ilegal según país).\n\n'
        '## Qué NO resuelve una VPN\n\n'
        '- **Te identifica igual**: si entras a tu cuenta Google, Google sabe que eres tú aunque uses VPN.\n'
        '- **Cookies y fingerprinting**: tu navegador sigue siendo identificable.\n'
        '- **Malware**: una VPN no es un antivirus.\n'
        '- **Phishing**: si caes en una web falsa, la VPN no te salva.\n'
        '- **Anonimato real**: si necesitas anonimato (periodista, activista), VPN no basta. Necesitas Tor + medidas operativas estrictas.\n\n'
        '## El problema de confianza\n\n'
        'Cuando usas una VPN, **trasladas la confianza** de tu proveedor de internet al proveedor de VPN. Si la VPN registra logs y los entrega a un gobierno, estás peor que sin VPN. Por eso importa la jurisdicción del proveedor y las auditorías independientes.\n\n'
        '## Recomendaciones honestas\n\n'
        '- **Mullvad** o **IVPN**: privacidad seria, pago anónimo, política estricta de no-logs.\n'
        '- **ProtonVPN**: confiable, tiene plan gratuito decente.\n'
        '- Evita las "VPN gratuitas" desconocidas: muchas venden tus datos.\n\n'
        '## Cuándo NO usar VPN\n\n'
        'En tu casa, con conexión confiable, una VPN suele estorbar: ralentiza tu conexión, rompe servicios locales y no añade seguridad real frente al ISP si no te importa que sepa qué webs visitas (que es lo mismo que sabe la VPN ahora).',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué resuelve principalmente una VPN?',
        opciones: [
          'Te hace anónimo en internet',
          'Cifra tu tráfico hasta un servidor remoto y oculta tu IP del sitio',
          'Limpia virus',
          'Mejora tu velocidad de internet',
        ],
        correcta: 1,
        explicacion:
            'La VPN cifra hasta el servidor VPN y enmascara tu IP. No te vuelve anónimo si te logueas en sitios.',
      ),
      QuizPregunta(
        texto: 'Cuando usas VPN, ¿en quién confías ahora con tu tráfico?',
        opciones: [
          'En nadie',
          'En el proveedor de VPN (en lugar del ISP)',
          'En Google',
          'En el banco',
        ],
        correcta: 1,
        explicacion:
            'Trasladas la confianza de tu ISP al proveedor de VPN. Por eso la elección de proveedor es crítica.',
      ),
      QuizPregunta(
        texto: 'Para necesidades de anonimato fuerte (periodismo, activismo), ¿qué se recomienda?',
        opciones: [
          'Solo una VPN gratuita',
          'Una combinación de Tor + medidas operativas estrictas, no solo VPN',
          'Cambiar de WiFi cada hora',
          'Cualquier navegador funciona',
        ],
        correcta: 1,
        explicacion:
            'Tor está diseñado para anonimato. Una VPN ayuda con privacidad pero no es anonimato real.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_015',
    titulo: 'Privacidad: cookies, fingerprinting y tracking',
    categoria: 'ciberseguridad',
    nivel: 'intermedio',
    tiempoLecturaMin: 6,
    colorHex: '00E5FF',
    resumen:
        'Por qué los anuncios te persiguen entre dispositivos. Aprende qué te rastrea, cómo se hace y qué herramientas frenan el seguimiento.',
    curiosidad:
        'La Electronic Frontier Foundation (EFF) tiene una herramienta llamada "Cover Your Tracks" que mide cuán único es tu navegador. La mayoría de la gente descubre que su navegador es más único entre 1 en 200.000.',
    tags: ['privacidad', 'cookies', 'tracking', 'navegador'],
    articulosRelacionados: ['cy_010', 'cy_014'],
    contenido:
        'No es paranoia: hay una industria multimillonaria dedicada a rastrearte por internet. Saben qué webs visitas, qué compras, dónde vives, cuándo duermes. Lo bueno: se puede limitar mucho con herramientas correctas.\n\n'
        '## Cookies: el rastreador clásico\n\n'
        'Una cookie es un archivito que un sitio guarda en tu navegador. Hay 2 tipos clave:\n\n'
        '- **First-party**: del sitio que estás visitando. Esenciales para que recuerden tu login, tu carrito.\n'
        '- **Third-party**: de empresas externas (Google, Meta) que el sitio incluye. Te siguen entre sitios. Las que matan tu privacidad.\n\n'
        '## Fingerprinting: el rastreo sin cookies\n\n'
        'Aunque borres cookies, los sitios pueden identificarte combinando docenas de datos: resolución de pantalla, fuentes instaladas, hora del sistema, idioma, versión exacta de navegador. La combinación es prácticamente única. No necesitan tu nombre — tu huella digital basta.\n\n'
        '## Trackers en apps\n\n'
        'Las apps móviles tienen SDKs de Facebook, Google Analytics, Mixpanel... que reportan todo lo que haces. Una app de linterna no debería pedir tu ubicación; cuando lo hace, casi siempre es para vendérsela a anunciantes.\n\n'
        '## Cómo defenderte (herramientas reales)\n\n'
        '**En el navegador**:\n'
        '- Usa **Firefox** o **Brave** en lugar de Chrome.\n'
        '- Instala **uBlock Origin** (bloqueador de anuncios y trackers serio).\n'
        '- Bloquea cookies de terceros en la configuración.\n'
        '- Modo incógnito ayuda dentro de una sesión, no entre ellas.\n\n'
        '**En el móvil**:\n'
        '- iOS: activa "App Tracking Transparency" y dile NO a todo.\n'
        '- Android: revisa permisos con frecuencia, elimina apps que pidan acceso innecesario.\n'
        '- Usa **DuckDuckGo App Tracking Protection** para bloquear trackers en otras apps.\n\n'
        '**Como hábito**:\n'
        '- Tu email principal es público: úsalo solo para servicios importantes.\n'
        '- Crea alias (SimpleLogin, AnonAddy) para suscripciones casuales.\n'
        '- Revisa qué empresas tienen permiso en tu cuenta Google/Facebook/Apple. Vas a eliminar muchísimas.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué cookies son las que más te rastrean entre sitios?',
        opciones: [
          'First-party',
          'Third-party (de terceros)',
          'De sesión',
          'De idioma',
        ],
        correcta: 1,
        explicacion:
            'Las de terceros (Google, Meta) son las que crean perfiles de tu navegación entre sitios.',
      ),
      QuizPregunta(
        texto: '¿Qué es fingerprinting del navegador?',
        opciones: [
          'Una autenticación biométrica',
          'Identificarte combinando datos de tu navegador y sistema, sin cookies',
          'Un emoji nuevo',
          'Un protocolo de red',
        ],
        correcta: 1,
        explicacion:
            'Combinando fuentes, resolución, idioma, versiones... tu navegador es casi único aunque borres cookies.',
      ),
      QuizPregunta(
        texto: '¿Qué extensión es referencia para bloquear trackers en el navegador?',
        opciones: [
          'Photoshop',
          'uBlock Origin',
          'Spotify',
          'TikTok',
        ],
        correcta: 1,
        explicacion:
            'uBlock Origin es la herramienta open source más respetada y eficaz para bloqueo.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_016',
    titulo: 'WiFi: cómo se ataca y cómo asegurarlo',
    categoria: 'ciberseguridad',
    nivel: 'intermedio',
    tiempoLecturaMin: 6,
    colorHex: '00E5FF',
    resumen:
        'WPA, WPA2, WPA3: qué significan y por qué tu router doméstico puede estar mal configurado. Ataques reales y defensas concretas.',
    curiosidad:
        'En 2017 se descubrió KRACK, un ataque que rompía completamente WPA2, considerado seguro hasta entonces. Millones de routers quedaron vulnerables durante meses antes de los parches. WPA3 nació parcialmente como respuesta.',
    tags: ['wifi', 'red', 'router'],
    articulosRelacionados: ['cy_010', 'cy_001'],
    contenido:
        'El WiFi es el primer punto de entrada a tu red local. Si está mal protegido, todo lo que tienes conectado queda expuesto: tu PC, móvil, cámaras IP, smart TV, asistentes de voz.\n\n'
        '## Generaciones de WiFi seguro\n\n'
        '- **WEP** (1999): completamente roto. Si tu router aún lo ofrece, no lo uses.\n'
        '- **WPA** (2003): roto desde hace años.\n'
        '- **WPA2** (2004): aún común, vulnerable a KRACK (parcheable) y a ataques de diccionario contra contraseñas débiles.\n'
        '- **WPA3** (2018): estándar actual. Más resistente a fuerza bruta y a ataques de canal lateral.\n\n'
        '## Ataques típicos contra WiFi\n\n'
        '**1. Captura de handshake + crackeo offline**\n'
        'El atacante captura el handshake cuando un dispositivo se conecta. Luego prueba contraseñas en su PC sin tocar tu red. Una contraseña de 8 caracteres "qwerty12" se rompe en minutos.\n\n'
        '**2. Deauth attack**\n'
        'Manda paquetes para echar dispositivos legítimos de la red, forzándolos a reconectarse (y capturando el handshake de nuevo).\n\n'
        '**3. Evil twin**\n'
        'Crea un AP falso con tu mismo SSID. Cuando alguien se conecta, intercepta su tráfico.\n\n'
        '**4. WPS exploit**\n'
        'WPS, el botón mágico para conectar dispositivos sin contraseña, tiene vulnerabilidades conocidas (Pixie Dust). Desactívalo siempre.\n\n'
        '## Cómo asegurar tu WiFi en casa (10 minutos)\n\n'
        '1. Entra a la configuración del router (suele ser 192.168.1.1 en el navegador).\n'
        '2. Cambia la contraseña de admin del router (la del WiFi y la del panel admin son distintas).\n'
        '3. Activa **WPA3** si tu router lo soporta. Si no, WPA2-AES (no TKIP).\n'
        '4. Pon una contraseña WiFi **larga y aleatoria**, mínimo 16 caracteres. No reuses contraseñas.\n'
        '5. **Desactiva WPS**.\n'
        '6. Actualiza el firmware del router. Muchos llevan años sin actualizar.\n'
        '7. Si tienes muchos invitados, crea una **red de invitados** aislada de la principal.\n'
        '8. Cambia el SSID por defecto a algo neutro (no incluyas tu apellido o marca del router).',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué estándar WiFi es el más seguro actualmente?',
        opciones: ['WEP', 'WPA', 'WPA2', 'WPA3'],
        correcta: 3,
        explicacion:
            'WPA3 es el estándar actual con mejoras frente a fuerza bruta y ataques laterales.',
      ),
      QuizPregunta(
        texto: '¿Qué función conviene desactivar siempre en el router doméstico?',
        opciones: ['DHCP', 'WPS', 'WiFi', 'DNS'],
        correcta: 1,
        explicacion:
            'WPS tiene vulnerabilidades conocidas y rara vez aporta valor real.',
      ),
      QuizPregunta(
        texto: '¿Qué hace un ataque de deauth?',
        opciones: [
          'Echar dispositivos legítimos de la red para forzarles a reconectarse',
          'Aumentar la velocidad',
          'Cifrar la red',
          'Crear nuevos usuarios',
        ],
        correcta: 0,
        explicacion:
            'El deauth se usa para capturar el handshake de reconexión y atacar la contraseña offline.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_017',
    titulo: 'Caso real: Stuxnet, el malware que destruyó centrífugas',
    categoria: 'ciberseguridad',
    nivel: 'avanzado',
    tiempoLecturaMin: 7,
    colorHex: 'C0392B',
    resumen:
        'En 2010 se descubrió un malware tan sofisticado que cambió la guerra moderna. Stuxnet demostró que el código puede destruir hardware.',
    curiosidad:
        'Stuxnet usaba 4 zero-days simultáneos para propagarse, algo nunca antes visto. Cada zero-day vale cientos de miles de dólares en el mercado negro. Usar 4 en un solo malware solo es viable para un estado-nación.',
    tags: ['malware', 'caso_real', 'stuxnet', 'historia'],
    articulosRelacionados: ['cy_002', 'cy_021'],
    contenido:
        'Stuxnet es probablemente el malware más estudiado y famoso de la historia. Fue descubierto en 2010 después de meses operando en silencio dentro de las instalaciones nucleares iraníes de Natanz.\n\n'
        '## Qué hacía exactamente\n\n'
        'Stuxnet buscaba específicamente PLCs Siemens S7-300/400 que controlaban centrífugas de enriquecimiento de uranio. Cuando encontraba la configuración exacta de Natanz, reprogramaba los PLCs para hacer girar las centrífugas a velocidades anormales (más rápido y más lento), destruyéndolas físicamente. Al mismo tiempo, mostraba a los operadores valores normales en sus pantallas. Sabotaje fantasma.\n\n'
        '## Por qué fue revolucionario\n\n'
        '1. **Primera arma cibernética que causó daño físico real**: redefinió qué significa "ataque cibernético".\n'
        '2. **Uso de 4 zero-days simultáneos**: nunca antes visto, solo posible para un actor con recursos de estado-nación.\n'
        '3. **Propagación específica**: ignoraba sistemas que no fueran Natanz. Casi quirúrgico.\n'
        '4. **Firmas digitales robadas**: usaba certificados de empresas legítimas (JMicron, Realtek) para parecer software confiable.\n\n'
        '## Cómo llegó allí\n\n'
        'Las instalaciones de Natanz estaban "air-gapped" (sin conexión a internet). Stuxnet probablemente entró vía USB infectado introducido por un técnico (sin saberlo). Una vez dentro, se propagaba lateralmente buscando su objetivo.\n\n'
        '## Quién lo creó\n\n'
        'Nunca confirmado oficialmente, pero múltiples filtraciones (Stuxnet leaks, NSA leaks) apuntan a una operación conjunta de EEUU e Israel llamada "Olympic Games", iniciada bajo la administración Bush y continuada por Obama. Objetivo: retrasar el programa nuclear iraní sin un ataque militar.\n\n'
        '## Lecciones que dejó\n\n'
        '- Los sistemas industriales (ICS/SCADA) son objetivos críticos y suelen estar mal protegidos.\n'
        '- Air-gapping no es invulnerable: los humanos somos el vector.\n'
        '- Las ciberarmas son ahora parte del arsenal de los estados.\n'
        '- Una vez liberadas, se estudian y pueden replicarse. Stuxnet inspiró malware posterior como Duqu, Flame y Industroyer.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué destruía Stuxnet específicamente?',
        opciones: [
          'Cuentas bancarias',
          'Centrífugas de enriquecimiento de uranio en Irán',
          'Servidores de correo',
          'Bases de datos comerciales',
        ],
        correcta: 1,
        explicacion:
            'Reprogramaba PLCs Siemens para destruir físicamente las centrífugas de Natanz.',
      ),
      QuizPregunta(
        texto: '¿Por qué fue histórico el uso de 4 zero-days en Stuxnet?',
        opciones: [
          'Era barato',
          'Solo un actor con recursos de estado-nación puede permitírselo',
          'Era casualidad',
          'Es ilegal usarlos',
        ],
        correcta: 1,
        explicacion:
            'Cada zero-day vale cientos de miles; usar 4 en una operación es un indicador clarísimo de actor estatal.',
      ),
      QuizPregunta(
        texto: '¿Cómo logró Stuxnet llegar a un sistema sin internet (air-gapped)?',
        opciones: [
          'Por radio',
          'Por satélite',
          'Probablemente vía USB infectado introducido por un técnico',
          'No llegó',
        ],
        correcta: 2,
        explicacion:
            'El factor humano + USB es el vector clásico para saltar el aire entre redes.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_018',
    titulo: 'Casos reales: Equifax 2017 y SolarWinds 2020',
    categoria: 'ciberseguridad',
    nivel: 'intermedio',
    tiempoLecturaMin: 7,
    colorHex: 'C0392B',
    resumen:
        'Dos de las brechas más impactantes de la última década, explicadas con detalle. Lo que pasó, qué fallaron y qué aprendimos.',
    curiosidad:
        'En el caso Equifax, los atacantes tuvieron acceso a la red durante 76 días sin ser detectados. Durante ese tiempo extrajeron datos lentamente para no levantar alarmas.',
    tags: ['caso_real', 'historia', 'brechas'],
    articulosRelacionados: ['cy_011', 'cy_002'],
    contenido:
        '## EQUIFAX 2017 — 147 millones de personas\n\n'
        'Equifax era uno de los 3 grandes bureaus de crédito de EEUU. Tenían datos completos (nombre, fecha de nacimiento, SSN, dirección, historial crediticio) de casi todos los adultos del país.\n\n'
        '**Cómo entraron**:\n'
        'Apache Struts, un framework web popular, tenía la vulnerabilidad CVE-2017-5638. Apache lanzó el parche el 7 de marzo. Equifax tenía Struts en su web de disputas y NO aplicó el parche. El 13 de marzo (6 días después), los atacantes empezaron a explotar la vulnerabilidad. Estuvieron dentro hasta el 30 de julio.\n\n'
        '**Por qué fue tan grave**:\n'
        '- 76 días sin detección. Sin segmentación de red, sin monitorización seria.\n'
        '- Datos sensibles guardados en texto plano y accesibles desde la web pública.\n'
        '- Tras descubrir la brecha el 29 de julio, tardaron 6 SEMANAS en informar al público.\n'
        '- 3 ejecutivos vendieron acciones por 1.8 millones justo después de saberlo, antes del anuncio público.\n\n'
        '**Coste final**: más de 1.400 millones de dólares en multas y arreglos.\n\n'
        '**Lección**: parches, segmentación, monitorización, planes de respuesta a incidentes.\n\n'
        '## SOLARWINDS 2020 — supply chain attack\n\n'
        'SolarWinds vende Orion, software de gestión de red usado por 18.000 empresas y gobiernos, incluyendo el Pentágono, el FBI, Microsoft, Cisco.\n\n'
        '**Cómo entraron**:\n'
        'Atacantes (atribuidos al grupo ruso APT29 / Cozy Bear) comprometieron el proceso de build de SolarWinds. Inyectaron código malicioso DIRECTAMENTE en una actualización legítima de Orion, firmada con el certificado real de SolarWinds. La actualización se distribuyó a todos los clientes vía el mecanismo oficial. Tipo: supply chain attack.\n\n'
        '**Por qué fue tan grave**:\n'
        '- Ninguna defensa tradicional lo detecta: la actualización viene de SolarWinds, firmada, por canales legítimos.\n'
        '- Estuvieron meses dentro de las redes víctimas sin ser detectados.\n'
        '- Comprometieron correos del Departamento del Tesoro de EEUU, del NIH, de Microsoft y otros.\n'
        '- Lo descubrió FireEye (otra víctima) cuando notó actividad rara en su propia red, no SolarWinds.\n\n'
        '**Lección**: la cadena de suministro de software es un vector crítico. Hoy se invierte fuerte en SBOM (Software Bill of Materials) y en verificación reproducible de builds.\n\n'
        '## Patrones que se repiten\n\n'
        'En casi todas las brechas grandes hay 3 ingredientes: software desactualizado, falta de monitorización interna, y respuesta lenta cuando se descubre el problema. Las defensas existen — el problema casi siempre es organizacional, no técnico.',
    quiz: const [
      QuizPregunta(
        texto: '¿Cuál fue la causa raíz del hackeo a Equifax en 2017?',
        opciones: [
          'No aplicar un parche público de Apache Struts',
          'Un atacante con identidad falsa',
          'Que la web era muy bonita',
          'Falta de internet',
        ],
        correcta: 0,
        explicacion:
            'Equifax no aplicó un parche público. Los atacantes lo explotaron días después.',
      ),
      QuizPregunta(
        texto: '¿Qué tipo de ataque fue SolarWinds 2020?',
        opciones: [
          'Phishing masivo',
          'Supply chain attack: código malicioso inyectado en una actualización legítima',
          'DDoS',
          'Ataque físico',
        ],
        correcta: 1,
        explicacion:
            'Atacaron la cadena de suministro. La actualización venía firmada y por canales oficiales.',
      ),
      QuizPregunta(
        texto: '¿Cuál es el patrón común en estas brechas grandes?',
        opciones: [
          'Hackers genios usando 0-days exóticos',
          'Software desactualizado + poca monitorización + respuesta lenta',
          'Mala suerte',
          'Falta de presupuesto solo',
        ],
        correcta: 1,
        explicacion:
            'Casi siempre son fallos básicos de higiene de seguridad y organización, no genio del atacante.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_019',
    titulo: 'Phishing avanzado: spear, whaling y vishing',
    categoria: 'ciberseguridad',
    nivel: 'intermedio',
    tiempoLecturaMin: 5,
    colorHex: '00E5FF',
    resumen:
        'El phishing dirigido a un objetivo concreto es 10 veces más efectivo. Aprende sus variantes y cómo defenderte.',
    curiosidad:
        'En 2016, el director financiero de FACC, una empresa aeroespacial austriaca, fue engañado por un whaling tan sofisticado que transfirió 42 millones de euros a cuentas de atacantes. Lo despidieron. Recuperaron solo una pequeña parte.',
    tags: ['phishing', 'spear', 'whaling', 'ingenieria_social'],
    articulosRelacionados: ['cy_002', 'cy_005'],
    contenido:
        'El phishing masivo (Netflix, banco) funciona por números: mandas millones de correos y caen pocos. El phishing dirigido es otro deporte: el atacante invierte horas o días investigando a UNA víctima y crea un mensaje hiperpersonalizado.\n\n'
        '## Variantes principales\n\n'
        '**Spear phishing**\n'
        'Dirigido a una persona o equipo específico. El atacante usa información real (nombre del jefe, proyecto en curso, viaje agendado) para que el mensaje parezca legítimo. Tasa de éxito alta.\n\n'
        '**Whaling**\n'
        'Spear phishing dirigido a "peces gordos": CEOs, CFOs, ejecutivos. La recompensa es mayor (autorizan transferencias grandes) y el daño es enorme. Los atacantes investigan en LinkedIn, prensa y redes sociales por semanas.\n\n'
        '**BEC (Business Email Compromise)**\n'
        'El atacante compromete (o suplanta) el correo de un ejecutivo y manda instrucciones a finanzas para transferir dinero a una "nueva cuenta del proveedor". El FBI estima pérdidas globales superiores a 50.000 millones de dólares desde 2013.\n\n'
        '**Vishing (voice phishing)**\n'
        'Llamada telefónica haciéndose pasar por soporte técnico, banco o Hacienda. Con la IA generativa actual, hay casos de **clonación de voz** de familiares pidiendo dinero urgente.\n\n'
        '**Smishing (SMS phishing)**\n'
        'Por SMS. Suele incluir un enlace corto (bit.ly) hacia una web falsa. Muy común suplantando paqueterías ("tu paquete está esperando, paga la aduana").\n\n'
        '## Señales rojas universales\n\n'
        '- Urgencia artificial ("HOY o se cancela").\n'
        '- Solicitud por canal inusual (CEO escribiendo por WhatsApp, no por correo corporativo).\n'
        '- Cambios en datos bancarios o procesos.\n'
        '- Errores sutiles en el dominio del email (microsoft-support.com vs microsoft.com).\n'
        '- Pide que rompas un procedimiento normal.\n\n'
        '## Cómo defender una empresa\n\n'
        '- **Verificación por segundo canal** obligatoria para cualquier transferencia o cambio sensible. Si te llaman, cuelga y vuelve a llamar tú al número oficial.\n'
        '- **DMARC, SPF, DKIM**: protocolos de email que dificultan la suplantación.\n'
        '- **Simulacros de phishing** trimestrales para entrenar al personal.\n'
        '- **Cultura de "no pasa nada por preguntar"**: que nadie tema verificar una solicitud, incluso si dice ser del CEO.',
    quiz: const [
      QuizPregunta(
        texto: '¿En qué se diferencia el spear phishing del phishing común?',
        opciones: [
          'Es masivo y poco específico',
          'Está dirigido a una persona concreta y usa información real sobre ella',
          'Es legal',
          'Es solo por teléfono',
        ],
        correcta: 1,
        explicacion:
            'El spear es altamente personalizado, basado en investigación del objetivo.',
      ),
      QuizPregunta(
        texto: '¿Qué es BEC?',
        opciones: [
          'Un protocolo de red',
          'Business Email Compromise: suplantar/comprometer correo ejecutivo para fraudes financieros',
          'Un tipo de antivirus',
          'Un certificado SSL',
        ],
        correcta: 1,
        explicacion:
            'BEC ha causado pérdidas multimillonarias mediante mensajes que parecen del CEO o un proveedor.',
      ),
      QuizPregunta(
        texto: '¿Cuál es la defensa más simple y efectiva contra solicitudes financieras sospechosas?',
        opciones: [
          'Confiar siempre en el correo',
          'Verificar por un segundo canal (llamada al número oficial, reunión, etc.)',
          'Hacer la transferencia rápido',
          'Bloquear todos los correos',
        ],
        correcta: 1,
        explicacion:
            'La verificación por canal independiente es la barrera más útil contra suplantación.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_020',
    titulo: 'Cómo empezar tu carrera en ciberseguridad',
    categoria: 'ciberseguridad',
    nivel: 'basico',
    tiempoLecturaMin: 6,
    colorHex: '00E5FF',
    resumen:
        'Ciberseguridad es uno de los campos con más demanda y mejor pagados de IT. Aquí tu ruta realista, sin marketing.',
    curiosidad:
        'Según ISC2, en 2024 hay un déficit global de más de 4 millones de profesionales en ciberseguridad. Las empresas no encuentran gente capacitada, y los sueldos junior superan a los de muchos roles senior en otras áreas.',
    tags: ['carrera', 'aprendizaje', 'profesional'],
    articulosRelacionados: ['cy_006', 'cy_021'],
    contenido:
        'Si te interesa entrar al campo, esta es una ruta realista en 12-18 meses desde cero. No necesitas universidad, pero sí mucha práctica.\n\n'
        '## Fase 1: Fundamentos (mes 1-3)\n\n'
        'Necesitas saber CÓMO funciona la tecnología antes de defenderla:\n\n'
        '- **Redes**: TCP/IP, DNS, HTTP, modelo OSI. Recurso: "Networking Fundamentals" de Professor Messer (YouTube, gratis).\n'
        '- **Sistemas operativos**: Linux básico (necesario), Windows internals.\n'
        '- **Programación básica**: Python al menos para leer y modificar scripts.\n'
        '- **Línea de comandos**: terminal, bash, PowerShell.\n\n'
        '## Fase 2: Práctica hands-on (mes 3-9)\n\n'
        'Aquí es donde la mayoría se separa. **Hay que romper cosas** para entender cómo proteger.\n\n'
        '- **TryHackMe**: la mejor para empezar. Rutas guiadas, máquinas virtuales en navegador. Coste bajo (~10€/mes).\n'
        '- **HackTheBox Academy**: más avanzado, más realista.\n'
        '- **OverTheWire** (gratis): empezando por Bandit para Linux.\n'
        '- **PortSwigger Web Security Academy** (gratis): la mejor referencia para seguridad web.\n\n'
        'Meta: hacer al menos 50 máquinas en TryHackMe o equivalente.\n\n'
        '## Fase 3: Certificaciones (mes 6-12)\n\n'
        'Las certificaciones legitiman tu perfil ante reclutadores:\n\n'
        '- **CompTIA Security+**: la entrada estándar. Te da los conceptos.\n'
        '- **eJPT (eLearnSecurity Junior Penetration Tester)**: práctica, alcanzable.\n'
        '- **OSCP (Offensive Security Certified Professional)**: el "Doctorado" práctico. Examen de 24 horas hackeando máquinas reales. La que más respetan en pentest.\n\n'
        '## Fase 4: Especialización + primer empleo (mes 9-18)\n\n'
        'Áreas con demanda actual:\n\n'
        '- **SOC Analyst** (entrada más común): vigilancia y respuesta a incidentes.\n'
        '- **Pentester / Red Team**: ataque ofensivo autorizado.\n'
        '- **Cloud Security** (AWS, Azure): el mejor pagado.\n'
        '- **AppSec**: seguridad de aplicaciones.\n'
        '- **GRC (Governance, Risk, Compliance)**: lado más administrativo.\n\n'
        '## Lo que importa más que nada\n\n'
        '- **Portfolio público**: GitHub con scripts tuyos, write-ups de máquinas resueltas, blog técnico. Es lo que más mira un reclutador serio.\n'
        '- **Bug bounties** (HackerOne, Bugcrowd, Intigriti): empieza con apps con permiso, gana experiencia real y, eventualmente, dinero.\n'
        '- **Comunidad**: Discord de TryHackMe, foros, conferencias locales. La networking en ciber es enorme.\n'
        '- **Ética**: una sola acusación de mal uso te cierra puertas para siempre. Solo hackeas lo que tienes permiso.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué plataforma es la más recomendada para empezar a practicar hacking ético?',
        opciones: [
          'Twitter',
          'TryHackMe',
          'Instagram',
          'Steam',
        ],
        correcta: 1,
        explicacion:
            'TryHackMe ofrece rutas guiadas con máquinas en el navegador, ideales para principiantes.',
      ),
      QuizPregunta(
        texto: '¿Cuál es la certificación más respetada en pentesting práctico?',
        opciones: ['CompTIA A+', 'OSCP', 'Microsoft Word', 'Photoshop Master'],
        correcta: 1,
        explicacion:
            'OSCP exige un examen práctico de 24 horas; es la certificación más valorada en el ámbito ofensivo.',
      ),
      QuizPregunta(
        texto: '¿Qué es un bug bounty?',
        opciones: [
          'Un cazar bichos en el jardín',
          'Programas donde empresas pagan por reportes válidos de vulnerabilidades',
          'Una recompensa por usar antivirus',
          'Una promoción de gaming',
        ],
        correcta: 1,
        explicacion:
            'Plataformas como HackerOne pagan a investigadores por reportar bugs de forma responsable.',
      ),
    ],
  ),

  ArticleModel(
    id: 'cy_021',
    titulo: 'Seguridad en IoT: tu casa "inteligente" es atacable',
    categoria: 'ciberseguridad',
    nivel: 'intermedio',
    tiempoLecturaMin: 5,
    colorHex: '00E5FF',
    resumen:
        'Cámaras, asistentes, termostatos, focos: cada uno es una computadora con potencial de ser hackeada. Aprende a protegerlos.',
    curiosidad:
        'La botnet Mirai infectó cientos de miles de cámaras y routers IoT en 2016 usando solo contraseñas por defecto. Lanzó el ataque DDoS más grande de la historia hasta ese momento (1.1 Tbps) contra Dyn, tirando Twitter, Spotify, GitHub y otros.',
    tags: ['iot', 'casa_inteligente', 'red'],
    articulosRelacionados: ['cy_009', 'cy_016'],
    contenido:
        'Cada dispositivo IoT (cámara, foco, termostato, Alexa, smart TV) es una computadora pequeña con CPU, memoria y conexión a internet. La mayoría no recibe actualizaciones y vienen con contraseñas por defecto. Son la fruta más baja para un atacante.\n\n'
        '## Problemas típicos\n\n'
        '- **Contraseñas por defecto**: muchos dispositivos llegan con admin/admin o sin contraseña.\n'
        '- **Sin parches**: el fabricante deja de actualizar el firmware al año.\n'
        '- **Servicios abiertos**: telnet (puerto 23) sigue activo en miles de cámaras.\n'
        '- **APIs débiles**: comunicación con la nube sin cifrar o autenticación pobre.\n'
        '- **Privacidad**: audio, video, ubicación, hábitos enviados a servidores del fabricante.\n\n'
        '## Casos reales que importaron\n\n'
        '- **Mirai (2016)**: tumbó internet en gran parte de EEUU usando cámaras hackeadas.\n'
        '- **Verkada (2021)**: hackearon 150.000 cámaras corporativas, incluyendo cárceles, hospitales y Tesla.\n'
        '- **Ring**: múltiples casos de extraños hablando a niños a través de cámaras "seguras".\n\n'
        '## Cómo proteger tu casa\n\n'
        '1. **Cambia las contraseñas por defecto** de cada dispositivo, sin excepción.\n'
        '2. **Actualiza el firmware** cuando esté disponible. Compra solo marcas que actualicen.\n'
        '3. **Red de invitados separada**: pon todos los IoT en una red WiFi distinta a tu PC y móviles. Si una cámara queda comprometida, no puede pivotar a tu equipo.\n'
        '4. **Desactiva funciones que no uses**: si nunca accedes a la cámara desde fuera de casa, desactiva el acceso remoto.\n'
        '5. **Apaga el micrófono** del Echo / Google Home cuando no lo necesites.\n'
        '6. **Revisa permisos en las apps de IoT**: muchas piden mucho más de lo necesario.\n'
        '7. **Antes de comprar**, busca el modelo + "CVE" o "hack" para ver si tiene historial.\n\n'
        '## La verdad incómoda\n\n'
        'Mucho IoT barato es indefendible. Si te importa la privacidad, prefiere marcas con políticas serias (Apple HomeKit con encriptación E2E, Aqara, equipos que soporten Home Assistant local). Lo "smart" más barato suele ser lo más vulnerable.',
    quiz: const [
      QuizPregunta(
        texto: '¿Qué fue Mirai en 2016?',
        opciones: [
          'Un sistema operativo nuevo',
          'Una botnet que infectó dispositivos IoT con contraseñas por defecto y lanzó DDoS masivos',
          'Una app de meditación',
          'Un cifrado nuevo',
        ],
        correcta: 1,
        explicacion:
            'Mirai demostró el impacto enorme de IoT inseguro y popularizó la conciencia sobre el problema.',
      ),
      QuizPregunta(
        texto: '¿Qué red WiFi conviene crear para dispositivos IoT?',
        opciones: [
          'La misma del PC',
          'Una red de invitados separada de los dispositivos personales',
          'Una red abierta',
          'Mejor cable directo',
        ],
        correcta: 1,
        explicacion:
            'Aislar IoT en otra red limita el daño si uno queda comprometido.',
      ),
      QuizPregunta(
        texto: '¿Cuál es la primera acción de seguridad al instalar un IoT nuevo?',
        opciones: [
          'Dejar la contraseña por defecto',
          'Cambiar la contraseña por defecto y actualizar el firmware',
          'Conectarlo a internet sin más',
          'Compartirlo en redes sociales',
        ],
        correcta: 1,
        explicacion:
            'La gran mayoría de hackeos a IoT empiezan con contraseñas por defecto que nunca se cambiaron.',
      ),
    ],
  ),

];
