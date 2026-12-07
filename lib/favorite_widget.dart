import 'package:material_ui/material_ui.dart';

/// Widget con estado ([StatefulWidget]) que representa el botón interactivo
/// de favoritos junto con su contador numérico.
///
/// Cada vez que el usuario toca la estrella, el estado interno se actualiza
/// mediante [setState], alternando entre estrella rellena y vacía, ajustando
/// el contador y notificando opcionalmente al widget padre.
class FavoriteWidget extends StatefulWidget {
  /// Crea un botón de favoritos interactivo.
  ///
  /// - [esFavoritoInicial]: define si inicia marcado como favorito.
  /// - [contadorInicial]: cantidad inicial de favoritos mostrada al lado del ícono.
  /// - [alCambiarFavorito]: función opcional que se ejecuta tras cada cambio
  ///   para sincronizar el estado con una lista o pantalla padre.
  const FavoriteWidget({
    super.key,
    this.esFavoritoInicial = true,
    this.contadorInicial = 41,
    this.alCambiarFavorito,
  });

  /// Estado inicial de la marca de favorito.
  final bool esFavoritoInicial;

  /// Valor inicial del contador de favoritos.
  final int contadorInicial;

  /// Callback opcional que informa el nuevo estado y contador al widget padre.
  final void Function(bool esFavorito, int nuevoContador)? alCambiarFavorito;

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

/// Estado mutable asociado a [FavoriteWidget].
class _FavoriteWidgetState extends State<FavoriteWidget> {
  // Indica si el sitio turístico está marcado actualmente como favorito.
  late bool _esFavorito;

  // Almacena la cantidad actual de usuarios que marcaron el sitio como favorito.
  late int _contadorFavoritos;

  @override
  void initState() {
    super.initState();
    // Inicializamos el estado local con los valores recibidos en el constructor.
    _esFavorito = widget.esFavoritoInicial;
    _contadorFavoritos = widget.contadorInicial;
  }

  @override
  void didUpdateWidget(covariant FavoriteWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Si el widget padre actualiza los valores (por ejemplo, al filtrar la lista),
    // sincronizamos el estado interno para reflejar siempre los datos correctos.
    if (oldWidget.esFavoritoInicial != widget.esFavoritoInicial ||
        oldWidget.contadorInicial != widget.contadorInicial) {
      _esFavorito = widget.esFavoritoInicial;
      _contadorFavoritos = widget.contadorInicial;
    }
  }

  /// Alterna el estado de favorito, suma o resta 1 al contador y solicita a
  /// Flutter redibujar el widget mediante [setState].
  void _alternarFavorito() {
    setState(() {
      if (_esFavorito) {
        _contadorFavoritos -= 1;
        _esFavorito = false;
      } else {
        _contadorFavoritos += 1;
        _esFavorito = true;
      }
    });

    // Notificamos al widget padre (si proporcionó un callback) para conservar
    // el estado al hacer scroll o actualizar contadores globales.
    widget.alCambiarFavorito?.call(_esFavorito, _contadorFavoritos);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      // mainAxisSize.min evita que la fila ocupe más ancho del necesario.
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          padding: EdgeInsets.zero,
          alignment: Alignment.center,
          tooltip: _esFavorito ? 'Quitar de favoritos' : 'Agregar a favoritos',
          // AnimatedSwitcher crea una transición suave al alternar el ícono.
          icon: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            transitionBuilder: (child, animation) =>
                ScaleTransition(scale: animation, child: child),
            child: _esFavorito
                ? const Icon(
                    Icons.star,
                    key: ValueKey<bool>(true),
                  )
                : const Icon(
                    Icons.star_border,
                    key: ValueKey<bool>(false),
                  ),
          ),
          color: _esFavorito ? Colors.red[500] : Colors.grey[600],
          onPressed: _alternarFavorito,
        ),
        // Un SizedBox con ancho fijo evita saltos visuales cuando cambia
        // el número de dígitos del contador (por ejemplo, de 99 a 100).
        SizedBox(
          width: 34,
          child: Text(
            '$_contadorFavoritos',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: _esFavorito ? Colors.red[700] : Colors.grey[800],
            ),
          ),
        ),
      ],
    );
  }
}
