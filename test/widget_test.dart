import 'package:deber9/data/sitios_turisticos_data.dart';
import 'package:deber9/favorite_widget.dart';
import 'package:deber9/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'Muestra contenido traducido al español y permite alternar favoritos',
    (WidgetTester tester) async {
      // Construimos la aplicación principal.
      await tester.pumpWidget(const MyApp());

      // Verificamos el título en español y el destino original traducido.
      expect(find.text('Guía de Sitios Turísticos'), findsOneWidget);
      expect(find.text('Campamento del Lago Oeschinen'), findsOneWidget);
      expect(find.text('Kandersteg, Suiza'), findsOneWidget);

      // Verificamos las etiquetas traducidas de los botones de acción.
      expect(find.text('LLAMAR'), findsWidgets);
      expect(find.text('RUTA'), findsWidgets);
      expect(find.text('COMPARTIR'), findsWidgets);

      // Verificamos el estado inicial de favoritos (41 en Lago Oeschinen y 2 totales).
      expect(find.text('41'), findsOneWidget);
      expect(find.text('Favoritos (2)'), findsOneWidget);

      // Tocamos el botón de estrella del primer sitio turístico para quitarlo de favoritos.
      final primerFavorito = find.byType(FavoriteWidget).first;
      await tester.tap(
        find.descendant(
          of: primerFavorito,
          matching: find.byType(IconButton),
        ),
      );
      await tester.pumpAndSettle();

      // El contador debe bajar a 40 y el total global a 1.
      expect(find.text('40'), findsOneWidget);
      expect(find.text('Favoritos (1)'), findsOneWidget);

      // Volvemos a tocar la estrella para marcarlo nuevamente como favorito.
      await tester.tap(
        find.descendant(
          of: primerFavorito,
          matching: find.byType(IconButton),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('41'), findsOneWidget);
      expect(find.text('Favoritos (2)'), findsOneWidget);
    },
  );

  test('El catálogo contiene el sitio original traducido y 10 sitios turísticos nuevos', () {
    // 1 sitio original traducido + 10 sitios turísticos adicionales = 11 en total.
    expect(sitiosTuristicosIniciales.length, 11);

    // Todos los sitios deben tener información completa.
    for (final sitio in sitiosTuristicosIniciales) {
      expect(sitio.nombre.isNotEmpty, isTrue);
      expect(sitio.ubicacion.isNotEmpty, isTrue);
      expect(sitio.descripcion.isNotEmpty, isTrue);
      expect(sitio.imagen.startsWith('images/'), isTrue);
    }
  });

  testWidgets(
    'Permite filtrar la lista para mostrar únicamente los sitios favoritos',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      // Activamos el filtro de favoritos desde el AppBar.
      await tester.tap(find.text('Favoritos (2)'));
      await tester.pumpAndSettle();

      // Deben seguir visibles los dos sitios marcados inicialmente como favoritos.
      expect(find.text('Campamento del Lago Oeschinen'), findsOneWidget);

      // Desplazamos un poco para confirmar que el segundo favorito (Islas Galápagos) aparece.
      await tester.scrollUntilVisible(
        find.text('Islas Galápagos'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Islas Galápagos'), findsOneWidget);

      // Un sitio que no es favorito inicial no debe mostrarse con el filtro activo.
      expect(find.text('Machu Picchu'), findsNothing);
    },
  );
}
