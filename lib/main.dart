import 'package:flutter/material.dart';

void main() {
  runApp(const KinsuiSushiApp());
}

class KinsuiSushiApp extends StatelessWidget {
  const KinsuiSushiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Color de fondo ligeramente gris para que resalte la profundidad
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          "Kinsui Sushi Loya",
          style: TextStyle(
            color: Colors.white, 
            fontWeight: FontWeight.bold,
            fontFamily: 'Serif', // Un toque más elegante
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1A237E), // Azul oscuro profundo
        actions: const [
          Icon(Icons.add_circle_outline, color: Colors.white),
          SizedBox(width: 15),
          Icon(Icons.person_outline, color: Colors.white),
          SizedBox(width: 15),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Fila 1
              Expanded(
                child: Row(
                  children: [
                    _buildSushiCard("Kinsui Roll", Icons.set_meal, const Color(0xFFC05A1A)),
                    _buildSushiCard("Entradas", Icons.ramen_dining, const Color(0xFFD49137)),
                  ],
                ),
              ),
              // Fila 2
              Expanded(
                child: Row(
                  children: [
                    _buildSushiCard("Bebidas", Icons.liquor, const Color(0xFF882345)),
                    _buildSushiCard("Ubicación", Icons.storefront, const Color(0xFF2D5A47)),
                  ],
                ),
              ),
              // Fila 3
              Expanded(
                child: Row(
                  children: [
                    _buildSushiCard("Menú PDF", Icons.menu_book, const Color(0xFF10345E)),
                    _buildSushiCard("Promociones", Icons.auto_awesome, const Color(0xFF8B1D1D)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSushiCard(String titulo, IconData icono, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(25.0),
          // Sombra con mayor "Blur" para dar el efecto de profundidad de la imagen
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, size: 45, color: Colors.white),
            const SizedBox(height: 12),
            Text(
              titulo,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}