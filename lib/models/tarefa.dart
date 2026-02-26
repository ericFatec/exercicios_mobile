class Tarefa {
  String name;
  String desc;
  bool completed;
  Prioridade prioridade;

  Tarefa({
    required this.name,
    required this.desc,
    this.completed = false,
    this.prioridade = Prioridade.baixa
  });
}

enum Prioridade { baixa, media, alta }