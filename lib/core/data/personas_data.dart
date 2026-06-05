import '../models/content_models.dart';

final List<PersonajeHistorico> personajes = [

  const PersonajeHistorico(
    id: 'p_001',
    nombre: 'Alan Turing',
    periodo: '1912 — 1954',
    areaContribucion: 'Computación e IA',
    colorTarjeta: '7B2FFF',
    articuloRelacionado: 'ai_005',
    fraseIconica:
      '"Podemos ver solo un poco hacia adelante, '
      'pero podemos ver suficiente para darnos cuenta '
      'de que hay mucho que hacer."',
    descripcionCorta:
      'Matemático británico considerado el padre '
      'de la computación moderna y la IA teórica.',
    descripcionCompleta:
      'Alan Turing definió los fundamentos '
      'teóricos de la computación en 1936 con '
      'su concepto de Máquina de Turing. Durante '
      'la Segunda Guerra Mundial descifró Enigma, '
      'acortando el conflicto entre 2 y 4 años. '
      'En 1950 propuso el Test de Turing como '
      'criterio de inteligencia artificial. '
      'Fue perseguido por su homosexualidad '
      'y murió a los 41 años.',
    logros: [
      'Definió matemáticamente qué puede computarse (1936)',
      'Descifró Enigma, cambiando el rumbo de la WWII',
      'Propuso el Test de Turing para medir inteligencia artificial',
    ],
  ),

  const PersonajeHistorico(
    id: 'p_002',
    nombre: 'Ada Lovelace',
    periodo: '1815 — 1852',
    areaContribucion: 'Programación',
    colorTarjeta: 'C0392B',
    articuloRelacionado: 'ai_005',
    fraseIconica:
      '"La máquina analítica teje patrones '
      'algebraicos igual que el telar de Jacquard '
      'teje flores y hojas."',
    descripcionCorta:
      'Matemática considerada la primera '
      'programadora de la historia, un siglo '
      'antes de que existieran las computadoras.',
    descripcionCompleta:
      'Ada Lovelace tradujo y amplió '
      'extensamente un artículo sobre el motor '
      'analítico de Charles Babbage en 1843. '
      'Sus notas contenían lo que se considera '
      'el primer algoritmo diseñado para ser '
      'procesado por una máquina. Además, '
      'fue la primera en reconocer que una '
      'máquina podría ir más allá de los '
      'cálculos numéricos.',
    logros: [
      'Escribió el primer algoritmo de la historia (1843)',
      'Predijo que las máquinas podrían componer música',
      'Sentó las bases conceptuales de la programación',
    ],
  ),

  const PersonajeHistorico(
    id: 'p_003',
    nombre: 'Geoffrey Hinton',
    periodo: '1947 — presente',
    areaContribucion: 'Deep Learning',
    colorTarjeta: '2E86C1',
    articuloRelacionado: 'cd_003',
    fraseIconica:
      '"Pasé 40 años trabajando en algo '
      'que ahora me preocupa que pueda '
      'ser peligroso."',
    descripcionCorta:
      'Premio Turing 2018, considerado el '
      '"padrino del deep learning" por su '
      'trabajo en redes neuronales profundas.',
    descripcionCompleta:
      'Geoffrey Hinton trabajó décadas en '
      'redes neuronales cuando nadie las '
      'tomaba en serio. En 2012, su equipo '
      'ganó ImageNet con AlexNet, demostrando '
      'el poder del deep learning. Compartió '
      'el Premio Turing con LeCun y Bengio '
      'en 2018. En 2023 dejó Google para '
      'hablar libremente sobre los riesgos '
      'de la IA que ayudó a crear.',
    logros: [
      'Backpropagation: algoritmo fundamental del entrenamiento de redes',
      'AlexNet (2012): revolucionó el reconocimiento de imágenes',
      'Premio Turing 2018 por contribuciones al deep learning',
    ],
  ),

  const PersonajeHistorico(
    id: 'p_004',
    nombre: 'Grace Hopper',
    periodo: '1906 — 1992',
    areaContribucion: 'Programación y Compiladores',
    colorTarjeta: '117A65',
    articuloRelacionado: 'ai_005',
    fraseIconica:
      '"Es mucho más fácil pedir perdón '
      'que pedir permiso."',
    descripcionCorta:
      'Almirante de la Marina y pionera de '
      'la computación que inventó el primer '
      'compilador y popularizó el término bug.',
    descripcionCompleta:
      'Grace Hopper inventó el primer '
      'compilador en 1952, el programa que '
      'traduce código legible por humanos '
      'a instrucciones de máquina. Sus colegas '
      'le dijeron que era imposible porque '
      '"las computadoras solo hacen aritmética". '
      'También estandarizó COBOL, el lenguaje '
      'de programación empresarial que todavía '
      'procesa billones en transacciones diarias.',
    logros: [
      'Inventó el primer compilador (1952)',
      'Encontró y documentó el primer "bug" real (1947)',
      'Estandarizó COBOL, base de sistemas bancarios actuales',
    ],
  ),

  const PersonajeHistorico(
    id: 'p_005',
    nombre: 'Kevin Mitnick',
    periodo: '1963 — 2023',
    areaContribucion: 'Ciberseguridad',
    colorTarjeta: '7D3C98',
    articuloRelacionado: 'cy_005',
    fraseIconica:
      '"Las empresas gastan millones en '
      'firewalls y software de seguridad, '
      'pero el eslabón más débil siempre '
      'son las personas."',
    descripcionCorta:
      'El hacker más buscado de los años 90, '
      'reconvertido en el consultor de '
      'ciberseguridad más famoso del mundo.',
    descripcionCompleta:
      'Kevin Mitnick fue arrestado en 1995 '
      'tras comprometer sistemas de Motorola, '
      'Nokia, Sun Microsystems y el Pentágono. '
      'Era famoso por su ingeniería social más '
      'que por sus habilidades técnicas. '
      'Después de cumplir condena, fue '
      'contratado por las mismas empresas '
      'que atacó como consultor de seguridad. '
      'Murió en 2023 siendo el hacker más '
      'reconocido de la historia.',
    logros: [
      'Demostró que la ingeniería social supera a los exploits técnicos',
      'Convirtió el pentesting en profesión legítima y respetada',
      'Sus libros "The Art of Deception" son referencia en seguridad',
    ],
  ),

  const PersonajeHistorico(
    id: 'p_006',
    nombre: 'Yann LeCun',
    periodo: '1960 — presente',
    areaContribucion: 'Computer Vision y Deep Learning',
    colorTarjeta: 'E74C3C',
    articuloRelacionado: 'cd_003',
    fraseIconica:
      '"La IA no va a reemplazar a los humanos. '
      'Va a amplificar la inteligencia humana."',
    descripcionCorta:
      'Jefe de IA de Meta, Premio Turing 2018 '
      'e inventor de las redes neuronales '
      'convolucionales (CNNs).',
    descripcionCompleta:
      'Yann LeCun desarrolló las redes '
      'convolucionales en los años 80, '
      'que se convirtieron en la base del '
      'reconocimiento de imágenes moderno. '
      'Su trabajo en LeNet fue el precursor '
      'de AlexNet y todas las arquitecturas '
      'de visión por computadora actuales. '
      'Comparte el Premio Turing con Hinton '
      'y Bengio. Es conocido por su postura '
      'menos alarmista sobre los riesgos de la IA.',
    logros: [
      'Inventó las redes convolucionales (CNNs) base de computer vision',
      'LeNet: primer sistema de reconocimiento de dígitos bancarios',
      'Premio Turing 2018 junto a Hinton y Bengio',
    ],
  ),

  const PersonajeHistorico(
    id: 'p_007',
    nombre: 'Claude Shannon',
    periodo: '1916 — 2001',
    areaContribucion: 'Teoría de la Información',
    colorTarjeta: '1A5276',
    articuloRelacionado: 'cy_003',
    fraseIconica:
      '"Información es la resolución de incertidumbre."',
    descripcionCorta:
      'Matemático que fundó la teoría de la '
      'información en 1948, demostrando que '
      'toda la información puede representarse en bits.',
    descripcionCompleta:
      'Claude Shannon publicó en 1948 "A '
      'Mathematical Theory of Communication", '
      'considerado el paper más importante '
      'del siglo XX en ingeniería. Demostró '
      'que toda información puede codificarse '
      'en bits y definió la capacidad máxima '
      'de cualquier canal de comunicación '
      '(capacidad de Shannon). Sus ideas '
      'fundamentan internet, los móviles, '
      'el streaming y toda comunicación digital.',
    logros: [
      'Fundó la teoría de la información (1948)',
      'Demostró que toda información puede codificarse en bits',
      'Definió matemáticamente los límites de la comunicación',
    ],
  ),

  const PersonajeHistorico(
    id: 'p_008',
    nombre: 'Yoshua Bengio',
    periodo: '1964 — presente',
    areaContribucion: 'Deep Learning y Ética IA',
    colorTarjeta: '1E8449',
    articuloRelacionado: 'cd_003',
    fraseIconica:
      '"Debemos asegurarnos de que el desarrollo '
      'de la IA beneficie a toda la humanidad, '
      'no solo a algunos."',
    descripcionCorta:
      'Premio Turing 2018, pionero del deep '
      'learning y actualmente una de las '
      'voces más importantes en seguridad de IA.',
    descripcionCompleta:
      'Yoshua Bengio co-desarrolló las bases '
      'del deep learning junto a Hinton y LeCun. '
      'Su trabajo en modelos de lenguaje y '
      'representaciones distribuidas fue '
      'fundamental para los LLMs modernos. '
      'A diferencia de LeCun, Bengio es '
      'más cauteloso sobre los riesgos de la '
      'IA y apoya fuertemente la regulación. '
      'Dirige el MILA, uno de los institutos '
      'de IA más influyentes del mundo.',
    logros: [
      'Pionero del aprendizaje profundo con representaciones distribuidas',
      'Premio Turing 2018 por contribuciones al deep learning',
      'Fundador del MILA, instituto de IA de Montreal',
    ],
  ),

];
