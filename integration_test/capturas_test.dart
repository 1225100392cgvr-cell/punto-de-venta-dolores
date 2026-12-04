import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:punto_venta_dolores/main.dart' as app;

/// Recorre la caja del Punto de Venta en el emulador y toma una captura de cada momento.
/// Se corre con: flutter drive --driver=test_driver/integration_test.dart --target=integration_test/capturas_test.dart
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('una venta completa con capturas', (tester) async {
    Future<void> foto(String nombre) async {
      await tester.pumpAndSettle();
      await binding.takeScreenshot(nombre);
    }

    Future<void> tocar(Finder f) async {
      await tester.ensureVisible(f.first);
      await tester.pumpAndSettle();
      await tester.tap(f.first);
      await tester.pumpAndSettle();
    }

    app.main();
    for (var i = 0; i < 20 && find.byType(ListTile).evaluate().isEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 500));
    }
    await tester.pumpAndSettle();
    await binding.convertFlutterSurfaceToImage();
    await foto('01_catalogo_de_productos');

    await tocar(find.text('Nieve de limón (1 bola)'));
    await tocar(find.text('Nieve de limón (1 bola)'));
    await tocar(find.text('Agua de horchata 1L'));
    await foto('02_carrito_con_iva_y_total');

    await tester.enterText(find.widgetWithText(TextField, 'Paga con \$'), '100');
    await tester.pumpAndSettle();
    await foto('03_capturando_el_pago');

    await tocar(find.text('Cobrar'));
    await tester.pump(const Duration(seconds: 1));
    await foto('04_venta_cobrada_con_cambio');

    await tester.enterText(find.byType(TextField).first, 'nieve');
    await tester.pump(const Duration(seconds: 1));
    FocusManager.instance.primaryFocus?.unfocus();
    await foto('05_busqueda_de_nieves');
  });
}
