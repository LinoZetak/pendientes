import 'package:flutter/foundation.dart';

/// Guía 13 - 2.4: los logs sólo se imprimen en modo debug.
/// En el build de release `kDebugMode` es `false` y el compilador elimina la llamada.
void logDebug(String mensaje) {
  if (kDebugMode) {
    debugPrint('[Pendientes] $mensaje');
  }
}
