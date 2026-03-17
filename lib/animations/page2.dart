import 'package:flutter/material.dart';
import 'page3.dart';

class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  bool activo = false;

  void cambiarColor() {
    setState(() {
      activo = !activo;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Color diferente')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(seconds: 1),
              curve: Curves.easeInOut,
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: activo ? Colors.deepPurple : Colors.orange,
                borderRadius: BorderRadius.circular(activo ? 75 : 12),
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: cambiarColor,
              child: const Text('Cambiar color'),
            ),

            const SizedBox(height: 8),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Page3()),
                );
              },
              child: const Text('Ir a movimiento'),
            ),
          ],
        ),
      ),
    );
  }
}