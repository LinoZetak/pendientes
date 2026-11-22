import 'package:shared_preferences/shared_preferences.dart';

import '../core/log.dart';
import '../models/tarea.dart';

/// Guarda las tareas SOLO en el dispositivo (no hay servidor ni nube).
/// Esto es lo que declaran la política de privacidad y el formulario Data safety.
class TareasRepositorio {
  static const _clave = 'tareas_v1';

  Future<List<Tarea>> cargar() async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final tareas = Tarea.listaDesdeJson(prefs.getString(_clave));
      logDebug('Cargadas ${tareas.length} tareas');
      return tareas;
    } catch (e) {
      // Datos corruptos: no romper la app (hallazgo H2 del informe de pruebas).
      logDebug('Datos corruptos, se reinicia la lista: $e');
      await prefs.remove(_clave);
      return [];
    }
  }

  Future<void> guardar(List<Tarea> tareas) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_clave, Tarea.listaAJson(tareas));
  }
}
