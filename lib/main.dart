import 'package:material_ui/material_ui.dart';

import 'data/sitios_turisticos_data.dart';
import 'favorite_widget.dart';
import 'models/sitio_turistico.dart';

/// Punto de entrada principal de la aplicación Flutter.
void main() => runApp(const MyApp());

/// Widget raíz de la aplicación que configura el tema visual de Material Design
/// y define la pantalla inicial de la guía de sitios turísticos.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String tituloAplicacion = 'Guía de Sitios Turísticos';

    return MaterialApp(
      title: tituloAplicacion,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const PaginaSitiosTuristicos(titulo: tituloAplicacion),
    );
  }
}

/// Pantalla principal con estado que muestra la lista de sitios turísticos,
/// conserva los favoritos marcados por el usuario y permite filtrarlos.
class PaginaSitiosTuristicos extends StatefulWidget {
  const PaginaSitiosTuristicos({super.key, required this.titulo});

  /// Título mostrado en la barra superior ([AppBar]).
  final String titulo;

  @override
  State<PaginaSitiosTuristicos> createState() => _PaginaSitiosTuristicosState();
}

class _PaginaSitiosTuristicosState extends State<PaginaSitiosTuristicos> {
  // Mapa que guarda si cada sitio turístico (por su id) está marcado como favorito.
  final Map<String, bool> _estadoFavoritos = {};

  // Mapa que guarda el contador actualizado de favoritos de cada sitio turístico.
  final Map<String, int> _contadoresFavoritos = {};

  // Controla si la lista muestra todos los sitios o únicamente los favoritos.
  bool _mostrarSoloFavoritos = false;

  @override
  void initState() {
    super.initState();
    // Cargamos el estado inicial de favoritos y contadores para cada sitio.
    for (final sitio in sitiosTuristicosIniciales) {
      _estadoFavoritos[sitio.id] = sitio.esFavoritoInicial;
      _contadoresFavoritos[sitio.id] = sitio.favoritosIniciales;
    }
  }

  /// Devuelve la cantidad total de sitios marcados actualmente como favoritos.
  int get _totalFavoritos =>
      _estadoFavoritos.values.where((esFavorito) => esFavorito).length;

  /// Actualiza el estado y contador de un sitio específico cuando el usuario
  /// presiona su ícono de estrella.
  void _actualizarFavorito(String id, bool esFavorito, int nuevoContador) {
    setState(() {
      _estadoFavoritos[id] = esFavorito;
      _contadoresFavoritos[id] = nuevoContador;
    });
  }

  /// Muestra un mensaje breve en la parte inferior de la pantalla al interactuar
  /// con los botones de acción (Llamar, Ruta o Compartir).
  void _mostrarMensajeAccion(BuildContext context, String mensaje) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(mensaje),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Filtramos la lista según el estado del botón "Solo favoritos" en el AppBar.
    final List<SitioTuristico> sitiosVisibles = _mostrarSoloFavoritos
        ? sitiosTuristicosIniciales
            .where((sitio) => _estadoFavoritos[sitio.id] ?? false)
            .toList()
        : sitiosTuristicosIniciales;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.titulo),
        actions: [
          // Botón interactivo en la barra superior que muestra el total de
          // favoritos y permite filtrar la vista para ver solo los favoritos.
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: TextButton.icon(
              onPressed: () {
                setState(() {
                  _mostrarSoloFavoritos = !_mostrarSoloFavoritos;
                });
              },
              icon: Icon(
                _mostrarSoloFavoritos ? Icons.star : Icons.star_border,
                color: _mostrarSoloFavoritos ? Colors.red[500] : null,
              ),
              label: Text('Favoritos ($_totalFavoritos)'),
            ),
          ),
        ],
      ),
      body: sitiosVisibles.isEmpty
          // Mensaje amigable si el filtro de favoritos está activo y no hay ninguno.
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.star_border, size: 64, color: Colors.grey[400]),
                    const SizedBox(height: 16),
                    const Text(
                      'Aún no tienes sitios turísticos marcados como favoritos.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () {
                        setState(() {
                          _mostrarSoloFavoritos = false;
                        });
                      },
                      child: const Text('Ver todos los sitios'),
                    ),
                  ],
                ),
              ),
            )
          // ListView.builder construye las tarjetas de forma eficiente a medida
          // que el usuario se desplaza por la pantalla.
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              itemCount: sitiosVisibles.length,
              itemBuilder: (context, indice) {
                final sitio = sitiosVisibles[indice];
                final esFavorito =
                    _estadoFavoritos[sitio.id] ?? sitio.esFavoritoInicial;
                final contador =
                    _contadoresFavoritos[sitio.id] ?? sitio.favoritosIniciales;

                return TarjetaSitioTuristico(
                  sitio: sitio,
                  esFavorito: esFavorito,
                  contadorFavoritos: contador,
                  alCambiarFavorito: (nuevoEstado, nuevoContador) =>
                      _actualizarFavorito(sitio.id, nuevoEstado, nuevoContador),
                  alPresionarAccion: (mensaje) =>
                      _mostrarMensajeAccion(context, mensaje),
                );
              },
            ),
    );
  }
}

/// Tarjeta completa que organiza las cuatro secciones de un sitio turístico:
/// imagen, título con botón de favoritos, barra de botones y descripción.
class TarjetaSitioTuristico extends StatelessWidget {
  const TarjetaSitioTuristico({
    super.key,
    required this.sitio,
    required this.esFavorito,
    required this.contadorFavoritos,
    required this.alCambiarFavorito,
    required this.alPresionarAccion,
  });

  /// Datos del sitio turístico a mostrar.
  final SitioTuristico sitio;

  /// Estado actual de favorito del sitio.
  final bool esFavorito;

  /// Número actual de favoritos del sitio.
  final int contadorFavoritos;

  /// Función invocada cuando cambia el estado de favorito.
  final void Function(bool esFavorito, int nuevoContador) alCambiarFavorito;

  /// Función invocada al presionar los botones de Llamar, Ruta o Compartir.
  final ValueChanged<String> alPresionarAccion;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      elevation: 3,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. Sección de imagen principal del destino turístico.
          SeccionImagen(imagen: sitio.imagen, nombre: sitio.nombre),
          // 2. Sección de título, ubicación e ícono interactivo de favorito.
          SeccionTitulo(
            nombre: sitio.nombre,
            ubicacion: sitio.ubicacion,
            esFavorito: esFavorito,
            contadorFavoritos: contadorFavoritos,
            alCambiarFavorito: alCambiarFavorito,
          ),
          // 3. Sección de botones de acción rápida (Llamar, Ruta, Compartir).
          SeccionBotones(
            sitio: sitio,
            alPresionarAccion: alPresionarAccion,
          ),
          // 4. Sección con la descripción detallada del sitio turístico.
          SeccionTexto(descripcion: sitio.descripcion),
        ],
      ),
    );
  }
}

/// Sección que muestra el nombre del sitio, su ubicación y el widget
/// interactivo [FavoriteWidget] alineado a la derecha.
class SeccionTitulo extends StatelessWidget {
  const SeccionTitulo({
    super.key,
    required this.nombre,
    required this.ubicacion,
    required this.esFavorito,
    required this.contadorFavoritos,
    required this.alCambiarFavorito,
  });

  /// Nombre principal del sitio turístico.
  final String nombre;

  /// Ubicación geográfica mostrada como subtítulo.
  final String ubicacion;

  /// Estado actual de favorito.
  final bool esFavorito;

  /// Contador actual de favoritos.
  final int contadorFavoritos;

  /// Callback cuando el usuario toca la estrella de favorito.
  final void Function(bool esFavorito, int nuevoContador) alCambiarFavorito;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 16, 16),
      child: Row(
        children: [
          // Expanded permite que los textos ocupen el espacio disponible
          // sin empujar al botón de favoritos fuera de la pantalla.
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    nombre,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: Colors.grey[600],
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        ubicacion,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Ícono de estrella interactivo que gestiona el estado de favoritos.
          FavoriteWidget(
            esFavoritoInicial: esFavorito,
            contadorInicial: contadorFavoritos,
            alCambiarFavorito: alCambiarFavorito,
          ),
        ],
      ),
    );
  }
}

/// Sección horizontal que agrupa los tres botones de acción traducidos al
/// español: LLAMAR, RUTA y COMPARTIR.
class SeccionBotones extends StatelessWidget {
  const SeccionBotones({
    super.key,
    required this.sitio,
    required this.alPresionarAccion,
  });

  /// Sitio turístico asociado a las acciones de los botones.
  final SitioTuristico sitio;

  /// Callback para mostrar información al pulsar cada botón.
  final ValueChanged<String> alPresionarAccion;

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          BotonConTexto(
            color: color,
            icono: Icons.call,
            etiqueta: 'LLAMAR',
            alPresionar: () => alPresionarAccion(
              'Teléfono de ${sitio.nombre}: ${sitio.telefono}',
            ),
          ),
          BotonConTexto(
            color: color,
            icono: Icons.near_me,
            etiqueta: 'RUTA',
            alPresionar: () => alPresionarAccion(
              'Ubicación de ${sitio.nombre}: ${sitio.coordenadas}',
            ),
          ),
          BotonConTexto(
            color: color,
            icono: Icons.share,
            etiqueta: 'COMPARTIR',
            alPresionar: () => alPresionarAccion(
              'Compartiendo ${sitio.nombre} (${sitio.ubicacion})',
            ),
          ),
        ],
      ),
    );
  }
}

/// Botón reutilizable compuesto por un ícono superior y una etiqueta de texto,
/// envuelto en un [InkWell] para ofrecer respuesta táctil visual.
class BotonConTexto extends StatelessWidget {
  const BotonConTexto({
    super.key,
    required this.color,
    required this.icono,
    required this.etiqueta,
    required this.alPresionar,
  });

  /// Color principal aplicado tanto al ícono como al texto.
  final Color color;

  /// Ícono de Material que representa la acción.
  final IconData icono;

  /// Texto corto en español que describe el botón.
  final String etiqueta;

  /// Acción que se ejecuta al tocar el botón.
  final VoidCallback alPresionar;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: alPresionar,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, color: color),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                etiqueta,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Sección de texto que presenta la descripción completa del sitio turístico
/// con espaciado cómodo y ajuste automático de líneas.
class SeccionTexto extends StatelessWidget {
  const SeccionTexto({super.key, required this.descripcion});

  /// Párrafo descriptivo en español del lugar turístico.
  final String descripcion;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      child: Text(
        descripcion,
        softWrap: true,
        style: const TextStyle(height: 1.45),
      ),
    );
  }
}

/// Sección que carga y muestra la fotografía local del sitio turístico desde
/// los recursos declarados en `pubspec.yaml`.
class SeccionImagen extends StatelessWidget {
  const SeccionImagen({
    super.key,
    required this.imagen,
    required this.nombre,
  });

  /// Ruta relativa del archivo de imagen dentro del proyecto.
  final String imagen;

  /// Nombre del sitio usado como etiqueta semántica accesible.
  final String nombre;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      imagen,
      width: double.infinity,
      height: 220,
      fit: BoxFit.cover,
      semanticLabel: 'Fotografía de $nombre',
      // Si por alguna razón no se encuentra la imagen, muestra un respaldo visual.
      errorBuilder: (context, error, stackTrace) {
        return Container(
          height: 220,
          color: Colors.grey[300],
          alignment: Alignment.center,
          child: const Icon(
            Icons.landscape,
            size: 56,
            color: Colors.grey,
          ),
        );
      },
    );
  }
}
