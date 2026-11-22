import 'dart:convert';

class Tarea {
  final String id;
  final String titulo;
  final bool hecha;
  final DateTime creada;

  const Tarea({
    required this.id,
    required this.titulo,
    this.hecha = false,
    required this.creada,
  });

  Tarea copyWith({String? titulo, bool? hecha}) => Tarea(
    id: id,
    titulo: titulo ?? this.titulo,
    hecha: hecha ?? this.hecha,
    creada: creada,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'titulo': titulo,
    'hecha': hecha,
    'creada': creada.toIso8601String(),
  };

  factory Tarea.fromMap(Map<String, dynamic> m) => Tarea(
    id: m['id'] as String,
    titulo: m['titulo'] as String,
    hecha: m['hecha'] as bool? ?? false,
    creada: DateTime.parse(m['creada'] as String),
  );

  static String listaAJson(List<Tarea> tareas) =>
      jsonEncode(tareas.map((t) => t.toMap()).toList());

  static List<Tarea> listaDesdeJson(String? json) {
    if (json == null || json.isEmpty) return [];
    final datos = jsonDecode(json) as List<dynamic>;
    return datos.map((e) => Tarea.fromMap(e as Map<String, dynamic>)).toList();
  }
}
