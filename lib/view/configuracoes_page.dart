import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecotrack/controller/habito_controller.dart';

class ConfiguracoesPage extends StatefulWidget {
  const ConfiguracoesPage({super.key});

  @override
  State<ConfiguracoesPage> createState() => _ConfiguracoesPageState();
}

class _ConfiguracoesPageState extends State<ConfiguracoesPage> {
  // input do nome
  final TextEditingController nomeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<HabitoController>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Configurações"), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
   
            // ALTERAR NOME
    
            TextField(
              controller: nomeController,
              decoration: InputDecoration(
                labelText: "Nome do usuário",
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: Icon(Icons.save),
                  onPressed: () {
                    controller.alterarNome(nomeController.text);
                    nomeController.clear();
                  },
                ),
              ),
            ),

            SizedBox(height: 20),

         
            // MODO ESCURO
        
            SwitchListTile(
              title: Text("Modo escuro"),
              value: controller.modoEscuro,
              onChanged: (value) {
                controller.alterarTema(value);
              },
            ),

            SizedBox(height: 20),

     
            // RESETAR PROGRESSO
   
            ElevatedButton(
              onPressed: () {
                controller.resetarHabitos();
              },
              child: Text("Redefinir progresso"),
            ),
          ],
        ),
      ),
    );
  }
}
