# 🛒 Punto de Venta Dolorense con TDD

**Actividad 1. Punto de Venta** · Desarrollo de Aplicaciones Móviles · UTNG
Prof. Anastacio Rodríguez García · Alumno: Cristopher Gerardo Villanueva Ramírez

Punto de venta para negocios de Dolores Hidalgo (nieves, dulces, Talavera, aguas frescas). El cajero busca productos, arma el carrito, ve el IVA desglosado y cobra; la venta se guarda en **SQLite** y el inventario se descuenta en una sola transacción. La lógica se construyó con el ciclo **🔴 Rojo → 🟢 Verde → 🔵 Refactor**, de acuerdo con el *Manual TDD Punto de Venta*.

## Reglas de negocio protegidas con pruebas

- Todo el dinero se maneja en **centavos enteros** (sin errores de `double`), con formato `$1,234.56` y negativos `-$2.50`.
- El texto del pago se convierte a centavos (`"12.5"`, `"$1,200"`, `".5"`) y se rechaza lo inválido.
- El carrito **suma** cantidades del mismo producto y **no excede las existencias**.
- El IVA (16 %) se **desglosa del total**; se calcula el cambio y se rechaza el pago insuficiente o el carrito vacío.
- Cobrar **descuenta inventario y registra la venta**; si el cobro falla, **no** se toca el inventario.
- Corte del día y alerta de **bajo inventario**.

## Cómo ejecutar

```bash
flutter pub get
flutter test -r expanded   # todas las pruebas (dominio + datos con SQLite en memoria)
flutter run                # la app en el emulador
```

## Estructura

```
lib/
  dominio/       dinero · producto · carrito · venta · excepciones   (Dart puro)
  datos/         base_datos · repositorio_productos · repositorio_ventas   (SQLite)
  presentacion/  caja_viewmodel · pantalla_caja
  main.dart      composition root
test/            dinero_test · producto_test · carrito_test · datos_test
integration_test/capturas_test.dart   una venta completa en el emulador con capturas
```

---

## Pruebas por fase (ejecutadas en el cmd)

Cada fase se ejecutó en la terminal de Windows con `flutter test -r expanded`. En la fase **roja** la prueba se corre con el archivo de producción vacío (`// TODO: falta implementar`) y falla; en la **verde** se corre con el código implementado y pasa.

### Fase 1. Dinero en centavos (`test/dinero_test.dart`)

Formatear centavos, negativos, convertir texto a centavos y rechazar montos inválidos.

**🔴 Fase roja**

![Fase 1 roja](capturas/fases/fase_01_roja.png)

**🟢 Fase verde**

![Fase 1 verde](capturas/fases/fase_01_verde.png)

### Fase 2. Producto (`test/producto_test.dart`)

Ida y vuelta a mapa para SQLite y `copiarCon` que solo cambia lo indicado.

**🔴 Fase roja**

![Fase 2 roja](capturas/fases/fase_02_roja.png)

**🟢 Fase verde**

![Fase 2 verde](capturas/fases/fase_02_verde.png)

### Fase 3. Carrito (`test/carrito_test.dart`)

Sumar cantidades, respetar existencias, desglosar IVA, calcular cambio, pago insuficiente y carrito vacío.

**🔴 Fase roja**

![Fase 3 roja](capturas/fases/fase_03_roja.png)

**🟢 Fase verde**

![Fase 3 verde](capturas/fases/fase_03_verde.png)

### Fase 4. Datos con SQLite (`test/datos_test.dart`)

Guardar y buscar productos, código duplicado, cobrar en transacción, no descontar si falla, corte del día y bajo inventario.

**🔴 Fase roja**

![Fase 4 roja](capturas/fases/fase_04_roja.png)

**🟢 Fase verde**

![Fase 4 verde](capturas/fases/fase_04_verde.png)

### Fase 5. Todas las pruebas juntas

![Todas las pruebas](capturas/fases/fase_05_verde.png)

---

## App corriendo en el emulador

<!-- APP_INICIO -->
Capturas tomadas en el emulador de Android con `flutter drive` (prueba de integraci&oacute;n `integration_test/capturas_test.dart`, que recorre la app y toma una foto de cada pantalla).

**La app abierta en el emulador**

<img src="capturas/app/00_emulador.png" width="380">

| | | |
|:-:|:-:|:-:|
| <img src="capturas/app/01_catalogo_de_productos.png" width="230"><br>Catalogo de productos | <img src="capturas/app/02_carrito_con_iva_y_total.png" width="230"><br>Carrito con iva y total | <img src="capturas/app/03_capturando_el_pago.png" width="230"><br>Capturando el pago |
| <img src="capturas/app/04_venta_cobrada_con_cambio.png" width="230"><br>Venta cobrada con cambio | <img src="capturas/app/05_busqueda_de_nieves.png" width="230"><br>Busqueda de nieves |   |

**La prueba de integraci&oacute;n ejecutada desde el cmd**

![Prueba de integraci&oacute;n en el cmd](capturas/app/prueba_integracion_cmd.png)

<!-- APP_FIN -->

---

## Checklist del proyecto TDD

- [x] El dinero nunca usa `double`: todo en centavos enteros
- [x] Cada regla del carrito (existencias, IVA, cambio, pago insuficiente, carrito vacío) tiene su propia prueba
- [x] Cobrar es una transacción: si falla, el inventario no cambia
- [x] La pantalla no calcula totales: se los pide al `Carrito` a través del `CajaViewModel`
- [x] La prueba de integración recorre una venta completa en el emulador
