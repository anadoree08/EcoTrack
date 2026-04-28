import 'package:flutter/material.dart';
import 'package:ecotrack/view/habitos_page.dart';

class TelaInicialPage extends StatelessWidget {
  const TelaInicialPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("EcoTrack"), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "EcoTrack",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 16),

            Text(
              "Acompanhe seus hábitos sustentáveis e veja seu impacto positivo no planeta.",
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 24),

            Icon(Icons.eco, size: 80, color: Colors.green),

            SizedBox(height: 32),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => HabitosPage()),
                );
              },
              child: Text("Entrar"),
            ),
          ],
        ),
      ),
    );
  }
}
