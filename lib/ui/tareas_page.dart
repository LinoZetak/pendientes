import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

import '../data/tareas_repositorio.dart';
import '../models/tarea.dart';
import 'acerca_de_page.dart';

/// Acción de accesibilidad para borrar una tarea sin usar gestos.
const accionEliminar = CustomSemanticsAction(label: 'Eliminar tarea');

class TareasPage extends StatefulWidget {
  const TareasPage({super.key});

  @override
  State<TareasPage> createState() => _TareasPageState();
}

class _TareasPageState extends State<TareasPage> {
  final _repo = TareasRepositorio();
  final _controller = TextEditingController();
  List<Tarea> _tareas = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _repo.cargar().then((t) {
      if (!mounted) return;
      setState(() {
        _tareas = t;
        _cargando = false;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _actualizar(List<Tarea> nuevas) async {
    setState(() => _tareas = nuevas);
    await _repo.guardar(nuevas);
  }

  void _agregar() {
    final texto = _controller.text.trim();
    // Hallazgo H1: no permitir tareas vacías o sólo con espacios.
    if (texto.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escribe una tarea antes de agregarla')),
      );
      return;
    }
    _controller.clear();
    _actualizar([
      Tarea(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        titulo: texto,
        creada: DateTime.now(),
      ),
      ..._tareas,
    ]);
  }

  void _alternar(Tarea t) => _actualizar(
    _tareas.map((x) => x.id == t.id ? x.copyWith(hecha: !x.hecha) : x).toList(),
  );

  void _eliminar(Tarea t) {
    final anterior = List<Tarea>.from(_tareas);
    _actualizar(_tareas.where((x) => x.id != t.id).toList());
    // Hallazgo H3: permitir deshacer un borrado accidental.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${t.titulo}" eliminada'),
        action: SnackBarAction(
          label: 'Deshacer',
          onPressed: () => _actualizar(anterior),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pendientes = _tareas.where((t) => !t.hecha).length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pendientes'),
        actions: [
          IconButton(
            tooltip: 'Acerca de',
            icon: const Icon(Icons.info_outline),
            onPressed: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => const AcercaDePage())),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const Key('campoTarea'),
                    controller: _controller,
                    maxLength: 120,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _agregar(),
                    decoration: const InputDecoration(
                      labelText: 'Nueva tarea',
                      border: OutlineInputBorder(),
                      counterText: '',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  key: const Key('botonAgregar'),
                  tooltip: 'Agregar',
                  onPressed: _agregar,
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              // liveRegion: el lector de pantalla anuncia el cambio del contador.
              child: Semantics(
                liveRegion: true,
                child: Text('$pendientes pendiente(s) de ${_tareas.length}'),
              ),
            ),
          ),
          Expanded(
            child: _cargando
                ? const Center(child: CircularProgressIndicator())
                : _tareas.isEmpty
                ? const Center(child: Text('No hay tareas. ¡Agrega una!'))
                : ListView.builder(
                    itemCount: _tareas.length,
                    itemBuilder: (context, i) {
                      final t = _tareas[i];
                      return Dismissible(
                        key: ValueKey(t.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          color: Theme.of(context).colorScheme.error,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 16),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (_) => _eliminar(t),
                        // Accesibilidad: CheckboxListTile une la fila en un
                        // solo nodo; esta acción permite borrar desde el
                        // menú de acciones de TalkBack / VoiceOver.
                        child: MergeSemantics(
                          child: Semantics(
                            customSemanticsActions: {
                              accionEliminar: () => _eliminar(t),
                            },
                            child: CheckboxListTile(
                              value: t.hecha,
                              onChanged: (_) => _alternar(t),
                              controlAffinity: ListTileControlAffinity.leading,
                              // Accesibilidad: alternativa al gesto de deslizar
                              // para quien usa TalkBack / VoiceOver.
                              secondary: IconButton(
                                key: Key('eliminar_${t.id}'),
                                tooltip: 'Eliminar "${t.titulo}"',
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () => _eliminar(t),
                              ),
                              title: Text(
                                t.titulo,
                                style: t.hecha
                                    ? const TextStyle(
                                        decoration: TextDecoration.lineThrough,
                                      )
                                    : null,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
