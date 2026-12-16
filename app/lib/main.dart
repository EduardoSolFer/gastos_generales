import 'package:flutter/material.dart';

import 'app.dart';

// Punto de entrada de la aplicación.
// main() es la primera función que Dart ejecuta al iniciar el programa.
// runApp() toma el widget raíz y lo "monta" en la pantalla.
void main() {
  // const: este widget no cambia, Flutter puede optimizarlo.
  runApp(const GastosGeneralesApp());
}
