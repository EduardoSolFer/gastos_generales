import 'package:flutter/material.dart';

/// Pantalla principal con navegación inferior.
/// Es un StatefulWidget porque necesita recordar qué pestaña está seleccionada
/// (ese dato cambia cuando el usuario toca la barra de navegación).
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  // createState() crea el objeto State que guardará los datos mutables.
  @override
  State<HomePage> createState() => _HomePageState();
}

/// _HomePageState guarda el estado (datos que cambian) de HomePage.
/// El guion bajo (_) hace que la clase sea privada a este archivo.
class _HomePageState extends State<HomePage> {
  // Índice de la pestaña seleccionada (0 = Inicio, 1 = Préstamos, 2 = Ajustes).
  // Es "estado" porque cambia con la interacción del usuario.
  int _selectedIndex = 0;

  // Las páginas que mostraremos, una por pestaña.
  // Es una lista de Widgets. "static const" porque no cambia en ejecución.
  static const List<Widget> _pages = <Widget>[
    _PlaceholderPage(
      title: 'Inicio',
      icon: Icons.home,
      message: 'Aquí verás el resumen de tus gastos.',
    ),
    _PlaceholderPage(
      title: 'Préstamos',
      icon: Icons.handshake,
      message: 'Aquí registrarás préstamos dados y recibidos.',
    ),
    _PlaceholderPage(
      title: 'Ajustes',
      icon: Icons.settings,
      message: 'Aquí configurarás la app.',
    ),
  ];

  // Se ejecuta cuando el usuario toca un destino de la barra inferior.
  // "index" es la posición tocada (0, 1 o 2).
  void _onTabTapped(int index) {
    // setState le avisa a Flutter: "cambió el estado, vuelve a dibujar".
    // Dentro del callback actualizamos la variable; Flutter llamará a build().
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold es la estructura base de una pantalla Material.
    // Ofrece "ranuras" listas: appBar (arriba), body (centro),
    // bottomNavigationBar (abajo), etc.
    return Scaffold(
      appBar: AppBar(
        // Barra superior. El color viene del tema global.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Gastos Generales'),
      ),
      // IndexedStack muestra SOLO el hijo en la posición _selectedIndex,
      // pero mantiene vivos los demás (conserva su estado interno).
      // Para 3 pestañas fijas es simple y efectivo.
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      // NavigationBar es la barra de navegación inferior de Material 3.
      // (Es la versión moderna de BottomNavigationBar.)
      bottomNavigationBar: NavigationBar(
        // Qué pestaña se ve seleccionada.
        selectedIndex: _selectedIndex,
        // Qué hacer cuando el usuario toca una pestaña.
        onDestinationSelected: _onTabTapped,
        // Los destinos (botones) de la barra.
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.handshake_outlined),
            selectedIcon: Icon(Icons.handshake),
            label: 'Préstamos',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Ajustes',
          ),
        ],
      ),
    );
  }
}

/// Widget privado para mostrar un contenido temporal en cada pestaña.
/// Es StatelessWidget porque solo recibe datos y los muestra (no cambia solo).
class _PlaceholderPage extends StatelessWidget {
  // Constructor: recibe los datos que necesita. "required" obliga a pasarlos.
  const _PlaceholderPage({
    required this.title,
    required this.icon,
    required this.message,
  });

  // Propiedades (inmutables, por eso "final") que configuran este widget.
  final String title;
  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    // Center centra a su hijo en el espacio disponible.
    return Center(
      // Padding agrega espacio alrededor de su hijo.
      child: Padding(
        padding: const EdgeInsets.all(24),
        // Column acomoda a sus hijos en vertical (uno debajo de otro).
        child: Column(
          // Centra los hijos en el eje principal (en una Column, el vertical).
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icono grande con el color primario del tema.
            Icon(icon, size: 72, color: Theme.of(context).colorScheme.primary),
            // SizedBox crea un espacio fijo (separación vertical de 16 px).
            const SizedBox(height: 16),
            Text(
              title,
              // Toma el estilo de título del tema global.
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
