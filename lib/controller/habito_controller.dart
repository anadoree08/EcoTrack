import 'package:flutter/material.dart';
import 'package:ecotrack/model/habito.dart';

class HabitoController extends ChangeNotifier {
  // lista privada de hábitos
  List<Habito> _habitos = [];

  // getter (read)
  List<Habito> get habitos => _habitos;

  // =========================
  // CRUD
  // =========================

  // criar hábito
  void criarHabito(String titulo) {
    if (titulo.trim().isEmpty) return;

    _habitos.add(Habito(titulo: titulo.trim()));
    notifyListeners();
  }

  // marcar como concluído (update)
  void marcarConcluido(int index) {
    _habitos[index].concluido = !_habitos[index].concluido;
    notifyListeners();
  }

  // remover hábito (delete)
  void removerHabito(int index) {
    _habitos.removeAt(index);
    notifyListeners();
  }

  // =========================
  // LISTAS SEPARADAS (para TabBar)
  // =========================

  List<Habito> get habitosPendentes =>
      _habitos.where((h) => !h.concluido).toList();

  List<Habito> get habitosConcluidos =>
      _habitos.where((h) => h.concluido).toList();

  // =========================
  // CONFIGURAÇÕES
  // =========================

  String nomeUsuario = "";
  bool modoEscuro = false;

  void alterarNome(String nome) {
    nomeUsuario = nome;
    notifyListeners();
  }

  void alterarTema(bool valor) {
    modoEscuro = valor;
    notifyListeners();
  }

  void resetarHabitos() {
    _habitos.clear();
    notifyListeners();
  }

  // =========================
  // MÉTRICAS (Dashboard)
  // =========================

  int get totalConcluidos => _habitos.where((h) => h.concluido).length;

  int get totalPendentes => _habitos.where((h) => !h.concluido).length;

  int get totalHabitos => _habitos.length;

  // pontuação simples
  int get pontuacao => totalConcluidos * 10;

  // meta fixa (simples)
  int get metaSemanal => 60;

  // nível baseado na pontuação
  int get nivel => (pontuacao / 50).floor();

  // impacto simples
  int get impacto => totalConcluidos * 2;
}
