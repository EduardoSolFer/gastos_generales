import 'package:flutter/material.dart';

import 'features/home/home_page.dart';

/// Widget raíz de la aplicación.
/// Es un StatelessWidget porque aquí no guardamos estado que cambie:
/// solo configuramos la app (tema, título, pantalla inicial).
class GastosGeneralesApp extends StatelessWidget {
  // super.key pasa la "key" al padre (StatelessWidget). Las keys ayudan a
  // Flutter a identificar widgets cuando la lista/cambios se actualizan.
  const GastosGeneralesApp({super.key});

  // build() describe cómo se ve este widget. Flutter lo llama para dibujar.
  @override
  Widget build(BuildContext context) {
    // MaterialApp configura la app con el estilo Material (de Google).
    // - title: nombre de la app (lo usa el sistema operativo).
    // - theme: colores/estilos globales.
    // - home: la primera pantalla que se muestra.
    // - debugShowCheckedModeBanner: quita la cinta roja de "DEBUG".
    return MaterialApp(
      title: 'Gastos Generales',
      theme: ThemeData(
        // ColorScheme.fromSeed genera una paleta de colores completa a partir
        // de un color semilla. Así mantenemos consistencia visual.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}
