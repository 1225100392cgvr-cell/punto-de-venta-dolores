import 'package:flutter_test/flutter_test.dart';
import 'package:punto_venta_dolores/dominio/carrito.dart';
import 'package:punto_venta_dolores/dominio/excepciones.dart';
import 'package:punto_venta_dolores/dominio/producto.dart';

Producto nieve([int existencias = 10]) => Producto(
    codigo: 'NV-001', nombre: 'Nieve',
    precioCentavos: 2500, existencias: existencias);

void main() {
  group('Carrito', () {
    test('suma cantidades del mismo producto', () {
      final c = Carrito()..agregar(nieve())..agregar(nieve());
      expect(c.lineas.single.cantidad, 2);
      expect(c.totalCentavos, 5000);
    });
    test('no excede existencias', () {
      final c = Carrito()..agregar(nieve(1));
      expect(() => c.agregar(nieve(1)),
          throwsA(isA<ExistenciasInsuficientesException>()));
    });
    test('desglosa IVA 16% del total', () {
      final c = Carrito()..agregar(nieve(), cantidad: 4); // $100.00
      expect(c.ivaCentavos, 1379);
      expect(c.subtotalCentavos + c.ivaCentavos, c.totalCentavos);
    });
    test('calcula cambio', () {
      final c = Carrito()..agregar(nieve());
      expect(c.cambio(5000), 2500);
    });
    test('pago insuficiente lanza', () {
      final c = Carrito()..agregar(nieve());
      expect(() => c.cambio(1000), throwsA(isA<PagoInsuficienteException>()));
    });
    test('carrito vacío no cobra', () {
      expect(() => Carrito().cambio(100), throwsA(isA<CarritoVacioException>()));
    });
  });
}
