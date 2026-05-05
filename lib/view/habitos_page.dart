import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecotrack/controller/habito_controller.dart';
import 'package:ecotrack/view/dashboard_page.dart';
import 'package:ecotrack/view/configuracoes_page.dart';

class HabitosPage extends StatefulWidget {
  const HabitosPage({super.key});

  @override
  State<HabitosPage> createState() => _HabitosPageState();
}

class _HabitosPageState extends State<HabitosPage> {
  int _currentIndex = 1;

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<HabitoController>(context);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("EcoTrack"),
          centerTitle: true,
          actions: [Icon(Icons.notifications), SizedBox(width: 16)],
          bottom: TabBar(
            tabs: [
              Tab(text: "Pendentes"),
              Tab(text: "Concluídos"),
            ],
          ),
        ),

        // Drawer
        drawer: Drawer(
          child: ListView(
            children: [
              DrawerHeader(child: Text("Menu")),
              ListTile(
                title: Text("Dashboard"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DashboardPage()),
                  );
                },
              ),
              ListTile(
                title: Text("Hábitos"),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text("Configurações"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ConfiguracoesPage()),
                  );
                },
              ),
              ListTile(title: Text("Ajuda"), onTap: () {}),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                TextEditingController controllerInput = TextEditingController();

                return AlertDialog(
                  title: Text("Novo hábito"),
                  content: TextField(
                    controller: controllerInput,
                    decoration: InputDecoration(hintText: "Digite o hábito"),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        controller.criarHabito(controllerInput.text);
                        Navigator.pop(context);
                      },
                      child: Text("Adicionar"),
                    ),
                  ],
                );
              },
            );
          },
          child: Icon(Icons.add),
        ),

        // TabBarView (conteúdo)
        body: TabBarView(
          children: [
            // ABA 1 - Pendentes
            controller.habitosPendentes.isEmpty
                ? Center(child: Text("Nenhum hábito pendente"))
                : ListView.builder(
                    itemCount: controller.habitosPendentes.length,
                    itemBuilder: (context, index) {
                      final habito = controller.habitosPendentes[index];

                      return Card(
                        child: ListTile(
                          title: Text(habito.titulo),
                          trailing: Checkbox(
                            value: habito.concluido,
                            onChanged: (_) {
                              controller.marcarConcluido(index);
                            },
                          ),
                        ),
                      );
                    },
                  ),

            // ABA 2 - Concluídos
            controller.habitosConcluidos.isEmpty
                ? Center(child: Text("Nenhum hábito concluído"))
                : ListView.builder(
                    itemCount: controller.habitosConcluidos.length,
                    itemBuilder: (context, index) {
                      final habito = controller.habitosConcluidos[index];

                      return Card(
                        child: ListTile(
                          title: Text(
                            habito.titulo,
                            style: TextStyle(
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ],
        ),

        // BottomNavigationBar
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });

            if (index == 0) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DashboardPage()),
              );
            }

            if (index == 2) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ConfiguracoesPage()),
              );
            }
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard),
              label: "Dashboard",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.list), label: "Hábitos"),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: "Configurações",
            ),
          ],
        ),
      ),
    );
  }
}
