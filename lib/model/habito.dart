// Modelagem dos Dados

class Habito {
  // atributos
  String titulo; // nome do hábito
  bool concluido; // status do hábito
  DateTime dataCriacao; // data de criação

  // construtor resumido
  Habito({required this.titulo, this.concluido = false, DateTime? dataCriacao})
    : dataCriacao = dataCriacao ?? DateTime.now();

  // cada hábito é um objeto com:
  // título, status de conclusão e data de criação
}
