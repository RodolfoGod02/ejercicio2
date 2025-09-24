import 'dart:io';

void main() {
  List<Map<String, dynamic>> productos = [];

  // Ingresar 3 productos
  for (int i = 0; i < 3; i++) {
    print('Ingrese el nombre del producto ${i + 1}:');
    String nombre = stdin.readLineSync() ?? '';

    print('Ingrese la existencia del producto ${i + 1}:');
    int existencia = int.parse(stdin.readLineSync() ?? '0');

    print('Ingrese el precio del producto ${i + 1}:');
    double precio = double.parse(stdin.readLineSync() ?? '0');

    productos.add({
      'nombre': nombre,
      'existencia': existencia,
      'precio': precio,
    });
  }

  // Mostrar los datos de cada producto (for)
  print('\nDatos de los productos:');
  for (int i = 0; i < productos.length; i++) {
    print('Producto ${i + 1}: ${productos[i]}');
  }

  // Calcular el promedio de precios (while)
  double sumaPrecios = 0;
  int contador = 0;
  while (contador < productos.length) {
    sumaPrecios += productos[contador]['precio'];
    contador++;
  }
  double promedio = sumaPrecios / productos.length;
  print('\nPromedio de precios: $promedio');

  // Encontrar el producto más caro (for-in)
  Map<String, dynamic>? productoMasCaro;
  double precioMax = -1;
  for (var producto in productos) {
    if (producto['precio'] > precioMax) {
      precioMax = producto['precio'];
      productoMasCaro = producto;
    }
  }
  print('\nProducto más caro: $productoMasCaro');
}