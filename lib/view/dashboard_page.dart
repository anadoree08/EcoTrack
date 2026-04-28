import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecotrack/controller/habito_controller.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard Ambiental"), centerTitle: true),

      body: Consumer<HabitoController>(
        builder: (context, controller, child) {
          return Padding(
            padding: EdgeInsets.all(8),
            child: Column(
              children: [
                // linha 1
                Row(
                  children: [
                    Expanded(
                      child: _cardInfo(
                        titulo: "Hábitos Concluídos",
                        valor: controller.totalConcluidos.toString(),
                        icon: Icons.check_circle,
                        cor: Colors.green,
                      ),
                    ),
                    Expanded(
                      child: _cardInfo(
                        titulo: "Hábitos Pendentes",
                        valor: controller.totalPendentes.toString(),
                        icon: Icons.pending_actions,
                        cor: Colors.orange,
                      ),
                    ),
                  ],
                ),

                // linha 2
                Row(
                  children: [
                    Expanded(
                      child: _cardInfo(
                        titulo: "Pontuação Verde",
                        valor: controller.pontuacao.toString(),
                        icon: Icons.eco,
                        cor: Colors.lightGreen,
                      ),
                    ),
                    Expanded(
                      child: _cardInfo(
                        titulo: "Meta Semanal",
                        valor: controller.metaSemanal.toString() + "%",
                        icon: Icons.flag,
                        cor: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

Widget _cardInfo({
  required String titulo,
  required String valor,
  required IconData icon,
  required Color cor,
}) {
  return Card(
    elevation: 4,
    margin: EdgeInsets.all(6),
    child: Padding(
      padding: EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: cor, size: 28),

          SizedBox(height: 6),

          Text(
            titulo,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12, // menor pra caber
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 6),

          Text(
            valor,
            style: TextStyle(
              fontSize: 18, // destaque no número
              fontWeight: FontWeight.bold,
              color: cor,
            ),
          ),
        ],
      ),
    ),
  );
}
