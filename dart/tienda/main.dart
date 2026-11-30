import 'shop.dart';

void main() {
  final descuento = Descuento();

  final lista = [
    {'precio': 150.0, 'cantidad': 5},
    {'precio': 150.0, 'cantidad': 11},
    {'precio': 150.0, 'cantidad': 100},
    {'precio': 150.0, 'cantidad': 101},
    {'precio': 150.0, 'cantidad': 0},
  ];

  for (final item in lista) {
    final precio = item['precio'] as double;
    final cantidad = item['cantidad'] as int;

    final porcentaje = descuento.obtenerPorcentaje(cantidad);
    final valorDescuento = descuento.calcularValorDescuento(precio, cantidad);

    if (cantidad <= 0) {
      print('Cantidad: $cantidad -> cantidad de productos no permitida');
      continue;
    }

    print(
      'Cantidad: $cantidad | Porcentaje: $porcentaje% | Valor del descuento: \\$${valorDescuento.toStringAsFixed(2)}',
    );
  }
}
