import '../models/sitio_turistico.dart';

/// Catálogo inicial de sitios turísticos que se muestra en la aplicación.
///
/// Incluye el destino original del proyecto traducido al español (Campamento del
/// Lago Oeschinen) junto con 10 sitios turísticos adicionales con su descripción,
/// ubicación, imagen local y datos de referencia.
const List<SitioTuristico> sitiosTuristicosIniciales = [
  // Sitio original traducido al español
  SitioTuristico(
    id: 'lago_oeschinen',
    nombre: 'Campamento del Lago Oeschinen',
    ubicacion: 'Kandersteg, Suiza',
    descripcion:
        'El lago Oeschinen se encuentra al pie del macizo Blüemlisalp, en los '
        'Alpes berneses. Situado a 1.578 metros sobre el nivel del mar, es uno '
        'de los lagos alpinos más grandes de la región. Un viaje en teleférico '
        'desde Kandersteg, seguido de una caminata de media hora por pastizales '
        'y bosques de pinos, conduce hasta el lago, cuyas aguas alcanzan los 20 '
        'grados Celsius en verano. Entre las actividades que se disfrutan aquí '
        'se incluyen los paseos en bote de remos y el tobogán alpino de verano.',
    imagen: 'images/lake.jpg',
    telefono: '+41 33 675 11 18',
    coordenadas: '46.4989° N, 7.7291° E',
    favoritosIniciales: 41,
    esFavoritoInicial: true,
  ),

  // Sitio turístico 1
  SitioTuristico(
    id: 'islas_galapagos',
    nombre: 'Islas Galápagos',
    ubicacion: 'Archipiélago de Galápagos, Ecuador',
    descripcion:
        'Declaradas Patrimonio Natural de la Humanidad por la UNESCO, las Islas '
        'Galápagos son un archipiélago volcánico famoso mundialmente por su '
        'biodiversidad única y especies endémicas como tortugas gigantes, '
        'iguanas marinas y piqueros de patas azules. Sus playas de arena blanca '
        'y aguas cristalinas son ideales para practicar esnórquel, buceo y '
        'observación responsable de fauna silvestre.',
    imagen: 'images/galapagos.png',
    telefono: '+593 5 252 6189',
    coordenadas: '0.9538° S, 90.9656° O',
    favoritosIniciales: 98,
    esFavoritoInicial: true,
  ),

  // Sitio turístico 2
  SitioTuristico(
    id: 'machu_picchu',
    nombre: 'Machu Picchu',
    ubicacion: 'Cusco, Perú',
    descripcion:
        'Ubicada a 2.430 metros sobre el nivel del mar en medio de un bosque '
        'tropical de montaña, la ciudadela inca de Machu Picchu es una de las '
        'Siete Maravillas del Mundo Moderno. Construida en el siglo XV, destaca '
        'por su extraordinaria arquitectura en piedra pulida, terrazas agrícolas '
        'y vistas panorámicas hacia la montaña Huayna Picchu y el río Urubamba.',
    imagen: 'images/machu_picchu.png',
    telefono: '+51 84 582 030',
    coordenadas: '13.1631° S, 72.5450° O',
    favoritosIniciales: 124,
  ),

  // Sitio turístico 3
  SitioTuristico(
    id: 'centro_historico_quito',
    nombre: 'Centro Histórico de Quito',
    ubicacion: 'Quito, Ecuador',
    descripcion:
        'Considerado uno de los cascos coloniales mejor conservados de América '
        'Latina y primer Patrimonio Cultural de la Humanidad junto con Cracovia, '
        'el Centro Histórico de Quito alberga majestuosas iglesias barrocas como '
        'La Compañía de Jesús y San Francisco, plazas tradicionales, museos y '
        'miradores con vista directa hacia los Andes.',
    imagen: 'images/quito.png',
    telefono: '+593 2 299 3300',
    coordenadas: '0.2202° S, 78.5123° O',
    favoritosIniciales: 76,
  ),

  // Sitio turístico 4
  SitioTuristico(
    id: 'parque_nacional_cotopaxi',
    nombre: 'Parque Nacional Cotopaxi',
    ubicacion: 'Latacunga, Cotopaxi, Ecuador',
    descripcion:
        'Este parque nacional protege los páramos andinos que rodean al volcán '
        'Cotopaxi, uno de los volcanes activos más altos del mundo con 5.897 '
        'metros de altitud. Los visitantes pueden recorrer la laguna de '
        'Limpiopungo, observar caballos salvajes y cóndores, hacer ciclismo de '
        'montaña y ascender hasta el refugio José Ribas.',
    imagen: 'images/cotopaxi.png',
    telefono: '+593 3 281 0264',
    coordenadas: '0.6838° S, 78.4372° O',
    favoritosIniciales: 64,
  ),

  // Sitio turístico 5
  SitioTuristico(
    id: 'laguna_quilotoa',
    nombre: 'Laguna de Quilotoa',
    ubicacion: 'Pujilí, Cotopaxi, Ecuador',
    descripcion:
        'La laguna de Quilotoa ocupa una caldera volcánica de aproximadamente '
        '3 kilómetros de diámetro situada a 3.914 metros sobre el nivel del mar. '
        'Sus aguas cambian de tonalidad entre azul intenso y verde esmeralda '
        'según la luz del sol y los minerales volcánicos. Se puede caminar por '
        'el borde del cráter, descender hasta la orilla y navegar en kayak.',
    imagen: 'images/quilotoa.png',
    telefono: '+593 3 281 4020',
    coordenadas: '0.8592° S, 78.9042° O',
    favoritosIniciales: 83,
  ),

  // Sitio turístico 6
  SitioTuristico(
    id: 'banos_de_agua_santa',
    nombre: 'Baños de Agua Santa',
    ubicacion: 'Tungurahua, Ecuador',
    descripcion:
        'Conocida como la puerta de entrada a la Amazonía ecuatoriana y capital '
        'del turismo de aventura, Baños ofrece aguas termales volcánicas, la '
        'famosa Ruta de las Cascadas con el imponente Pailón del Diablo y el '
        'mirador de la Casa del Árbol. Es el destino perfecto para practicar '
        'canopy, rafting, senderismo y disfrutar de la gastronomía local.',
    imagen: 'images/banos.png',
    telefono: '+593 3 274 0483',
    coordenadas: '1.3928° S, 78.4269° O',
    favoritosIniciales: 71,
  ),

  // Sitio turístico 7
  SitioTuristico(
    id: 'chichen_itza',
    nombre: 'Chichén Itzá',
    ubicacion: 'Yucatán, México',
    descripcion:
        'Antigua ciudad sagrada de la civilización maya, Chichén Itzá sobresale '
        'por el Templo de Kukulkán, una pirámide escalonada diseñada con notable '
        'precisión astronómica. Durante los equinoccios, las sombras proyectadas '
        'crean la ilusión de una serpiente descendiendo por la escalinata. El '
        'complejo también incluye el Gran Juego de Pelota y el Cenote Sagrado.',
    imagen: 'images/chichen_itza.png',
    telefono: '+52 985 851 0137',
    coordenadas: '20.6843° N, 88.5678° O',
    favoritosIniciales: 89,
  ),

  // Sitio turístico 8
  SitioTuristico(
    id: 'cataratas_iguazu',
    nombre: 'Cataratas del Iguazú',
    ubicacion: 'Misiones, Argentina / Paraná, Brasil',
    descripcion:
        'Compuestas por 275 saltos de agua rodeados de selva subtropical, las '
        'Cataratas del Iguazú forman uno de los espectáculos naturales más '
        'impresionantes del planeta. Su punto culminante es la Garganta del '
        'Diablo, con una caída de más de 80 metros de altura, accesible mediante '
        'pasarelas panorámicas y paseos ecológicos en tren y lancha.',
    imagen: 'images/iguazu.png',
    telefono: '+54 3757 491 469',
    coordenadas: '25.6953° S, 54.4367° O',
    favoritosIniciales: 92,
  ),

  // Sitio turístico 9
  SitioTuristico(
    id: 'torre_eiffel',
    nombre: 'Torre Eiffel',
    ubicacion: 'París, Francia',
    descripcion:
        'Inaugurada en 1889 para la Exposición Universal de París y diseñada por '
        'Gustave Eiffel, esta torre de hierro forjado de 330 metros de altura es '
        'el ícono más reconocido de Francia. Desde sus tres niveles abiertos al '
        'público se obtienen vistas incomparables del río Sena, los Campos de '
        'Marte y los principales monumentos parisinos.',
    imagen: 'images/torre_eiffel.png',
    telefono: '+33 8 92 70 12 39',
    coordenadas: '48.8584° N, 2.2945° E',
    favoritosIniciales: 115,
  ),

  // Sitio turístico 10
  SitioTuristico(
    id: 'coliseo_romano',
    nombre: 'Coliseo Romano',
    ubicacion: 'Roma, Italia',
    descripcion:
        'Construido en el siglo I d. C. bajo la dinastía Flavia, el Coliseo es '
        'el anfiteatro más grande jamás edificado por el Imperio romano, con '
        'capacidad original para más de 50.000 espectadores. Sus arcos de '
        'travertino, su arena histórica y sus galerías subterráneas permiten '
        'recorrer casi dos mil años de historia y arquitectura clásica.',
    imagen: 'images/coliseo.png',
    telefono: '+39 06 3996 7700',
    coordenadas: '41.8902° N, 12.4922° E',
    favoritosIniciales: 107,
  ),
];
