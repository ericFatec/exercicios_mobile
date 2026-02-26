class Tarefa {
  String name;
  String desc;
  bool completed;

  Tarefa({
    required this.name,
    required this.desc,
    this.completed = false,
  });
}