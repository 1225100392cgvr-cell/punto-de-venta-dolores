import 'package:flutter_test/flutter_test.dart';
import 'package:punto_venta_dolores/dominio/producto.dart';

void main() {
  group('Producto', () {
    test('ida y vuelta a mapa conserva los datos', () {
      const original = Producto(
          codigo: 'NV-001', nombre: 'Nieve de limón',
          precioCentavos: 2500, existencias: 10);
      final copia = Producto.desdeMapa(original.aMapa());
      expect(copia.codigo, 'NV-001');
      expect(copia.precioCentavos, 2500);
    });
    test('copiarCon cambia solo lo indicado', () {
      const p = Producto(codigo: 'A', nombre: 'X', precioCentavos: 100, existencias: 5);
      final q = p.copiarCon(existencias: 4);
      expect(q.existencias, 4);
      expect(q.precioCentavos, 100);
    });
  });
}
