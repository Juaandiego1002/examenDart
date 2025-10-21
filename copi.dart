import 'dart:io';

void main() {
  List<Map<String, dynamic>> productos = [];
  int opcion = 0;

  // El ciclo while mantiene el menú activo hasta que el usuario elija salir (5)
  while (opcion != 5) {
    print('\n=== MENÚ PRINCIPAL ===');
    print('1. Agregar producto');
    print('2. Listar productos');
    print('3. Actualizar producto');
    print('4. Eliminar producto');
    print('5. Salir');
    stdout.write('Seleccione una opción: ');

    opcion = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    switch (opcion) {
      case 1:
        agregarProducto(productos);
        break;
      case 2:
        listarProductos(productos);
        break;
      case 3:
        actualizarProducto(productos);
        break;
      case 4:
        eliminarProducto(productos);
        break;
      case 5:
        print(' Saliendo del programa...');
        break;
      default:
        print(' Opción no válida. Intente nuevamente.');
    }
  }
}

// -----------------------------------------------------------
// Agregar producto
void agregarProducto(List<Map<String, dynamic>> productos) {
  stdout.write('\nIngrese el nombre del producto: ');
  String nombre = stdin.readLineSync() ?? '';

  stdout.write('Ingrese el precio: ');
  double? precio = double.tryParse(stdin.readLineSync() ?? '');
  if (precio == null) {
    print(' Precio inválido. Operación cancelada.');
    return;
  }

  stdout.write('Ingrese la cantidad disponible: ');
  int? cantidad = int.tryParse(stdin.readLineSync() ?? '');
  if (cantidad == null) {
    print(' Cantidad inválida. Operación cancelada.');
    return;
  }

  productos.add({
    'nombre': nombre,
    'precio': precio,
    'cantidad': cantidad,
  });

  print(' Producto agregado correctamente.');
}

// -----------------------------------------------------------
// Listar productos
void listarProductos(List<Map<String, dynamic>> productos) {
  if (productos.isEmpty) {
    print('\n No hay productos registrados.');
    return;
  }

  print('\n=== LISTA DE PRODUCTOS ===');
  for (int i = 0; i < productos.length; i++) {
    var p = productos[i];
    print(
        '${i + 1}. Nombre: ${p['nombre']} | Precio: \$${p['precio']} | Cantidad: ${p['cantidad']}');
  }
}

// -----------------------------------------------------------
// Actualizar producto
void actualizarProducto(List<Map<String, dynamic>> productos) {
  if (productos.isEmpty) {
    print('\n No hay productos para actualizar.');
    return;
  }

  listarProductos(productos);
  stdout.write('\nIngrese el número del producto a actualizar: ');
  int? indice = int.tryParse(stdin.readLineSync() ?? '');

  if (indice == null || indice < 1 || indice > productos.length) {
    print(' Número inválido.');
    return;
  }

  var producto = productos[indice - 1];

  stdout.write('Nuevo nombre (${producto['nombre']}): ');
  String nuevoNombre = stdin.readLineSync() ?? producto['nombre'];

  stdout.write('Nuevo precio (${producto['precio']}): ');
  double? nuevoPrecio = double.tryParse(stdin.readLineSync() ?? '');
  nuevoPrecio ??= producto['precio'];

  stdout.write('Nueva cantidad (${producto['cantidad']}): ');
  int? nuevaCantidad = int.tryParse(stdin.readLineSync() ?? '');
  nuevaCantidad ??= producto['cantidad'];

  producto['nombre'] = nuevoNombre.isEmpty ? producto['nombre'] : nuevoNombre;
  producto['precio'] = nuevoPrecio;
  producto['cantidad'] = nuevaCantidad;

  print(' Producto actualizado correctamente.');
}

// -----------------------------------------------------------
// Eliminar producto
void eliminarProducto(List<Map<String, dynamic>> productos) {
  if (productos.isEmpty) {
    print('\nNo hay productos para eliminar.');
    return;
  }

  listarProductos(productos);
  stdout.write('\nIngrese el número del producto a eliminar: ');
  int? indice = int.tryParse(stdin.readLineSync() ?? '');

  if (indice == null || indice < 1 || indice > productos.length) {
    print(' Número inválido.');
    return;
  }

  var eliminado = productos.removeAt(indice - 1);
  print(' Producto "${eliminado['nombre']}" eliminado correctamente.');
}
