class Tarefa {
  final String titulo;
  bool concluida;

  Tarefa({required this.titulo, this.concluida = false});

  Map<String, dynamic> toJson() => {'titulo': titulo, 'concluida': concluida};

  factory Tarefa.fromJson(Map<String, dynamic> json) => Tarefa(
    titulo: json['titulo'] as String,
    concluida: json['concluida'] as bool? ?? false,
  );
}
