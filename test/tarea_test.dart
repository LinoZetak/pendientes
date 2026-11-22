import 'package:flutter_test/flutter_test.dart';
import 'package:publica_app/models/tarea.dart';

void main() {
  group('Tarea', () {
    final t = Tarea(
      id: '1',
      titulo: 'Estudiar',
      creada: DateTime(2026, 11, 22),
    );

    test('serializa y deserializa una lista', () {
      final json = Tarea.listaAJson([t, t.copyWith(hecha: true)]);
      final lista = Tarea.listaDesdeJson(json);
      expect(lista.length, 2);
      expect(lista.first.titulo, 'Estudiar');
      expect(lista.last.hecha, isTrue);
    });

    test('json nulo o vacío devuelve lista vacía', () {
      expect(Tarea.listaDesdeJson(null), isEmpty);
      expect(Tarea.listaDesdeJson(''), isEmpty);
    });

    test('copyWith conserva id y fecha', () {
      final c = t.copyWith(titulo: 'Otro');
      expect(c.id, t.id);
      expect(c.creada, t.creada);
      expect(c.titulo, 'Otro');
    });
  });
}
