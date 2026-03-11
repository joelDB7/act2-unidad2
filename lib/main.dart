import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: PantallaBienvenida(),
  ));
}

class PantallaBienvenida extends StatelessWidget {
  const PantallaBienvenida({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos el color azul solicitado
    final Color azulIntermedio = Colors.blue[300]!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // 1. Encabezado
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
            color: azulIntermedio,
            child: const Text(
              'Bienvenido a, A TIEMPO',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // 2. Cuerpo
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'En esta aplicacion cuidamos de ti o a tus mayores supervisa tu salud y no olvides tus pastillas',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, color: Colors.black87),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    '¡CUIDA DE TI!',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 3. Navegación inferior
          Padding(
            padding: const EdgeInsets.all(30.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Botón Atrás con flecha fuera a la izquierda
                Row(
                  children: [
                    const Icon(Icons.arrow_back, color: Colors.yellow, size: 30),
                    const SizedBox(width: 10),
                    _botonEstilizado('Atrás', azulIntermedio),
                  ],
                ),
                // Botón Continuar con flecha fuera a la derecha
                Row(
                  children: [
                    _botonEstilizado('Continuar', azulIntermedio),
                    const SizedBox(width: 10),
                    const Icon(Icons.arrow_forward, color: Colors.yellow, size: 30),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _botonEstilizado(String texto, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(
        texto,
        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
      ),
    );
  }
}