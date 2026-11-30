class Descuento {
  double obtenerPorcentaje(int cantidad) {
    if (cantidad <= 0) {
      print('cantidad de productos no permitida');
      return 0;
    }

    if (cantidad > 100) {
      return 10;
    }

    if (cantidad >= 11 && cantidad <= 100) {
      return 8.8;
    }

    return 1.11;
  }

  double calcularValorDescuento(double precio, int cantidad) {
    if (cantidad <= 0) {
      print('cantidad de productos no permitida');
      return 0;
    }

    final porcentaje = obtenerPorcentaje(cantidad) / 100;
    return precio * porcentaje;
  }
}

class Descucuento extends Descuento {}
