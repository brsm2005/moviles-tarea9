/// Modelo de datos que representa un sitio turístico con toda su información
/// principal para mostrarse en la interfaz de la aplicación.
class SitioTuristico {
  /// Constructor constante para crear instancias inmutables de un sitio turístico.
  const SitioTuristico({
    required this.id,
    required this.nombre,
    required this.ubicacion,
    required this.descripcion,
    required this.imagen,
    required this.telefono,
    required this.coordenadas,
    required this.favoritosIniciales,
    this.esFavoritoInicial = false,
  });

  /// Identificador único del sitio turístico, útil para mantener su estado de favorito.
  final String id;

  /// Nombre oficial o más conocido del lugar turístico.
  final String nombre;

  /// Ciudad, provincia o país donde está ubicado el sitio.
  final String ubicacion;

  /// Descripción detallada en español sobre el lugar, su historia y actividades.
  final String descripcion;

  /// Ruta del archivo de imagen almacenado localmente en la carpeta `images/`.
  final String imagen;

  /// Teléfono de contacto o centro de información turística de referencia.
  final String telefono;

  /// Coordenadas geográficas de referencia para mostrar la ruta hacia el destino.
  final String coordenadas;

  /// Número inicial de votos o marcas de favorito del sitio.
  final int favoritosIniciales;

  /// Indica si el sitio aparece marcado como favorito al iniciar la aplicación.
  final bool esFavoritoInicial;
}
