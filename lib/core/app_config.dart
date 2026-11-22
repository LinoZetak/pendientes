import 'package:flutter/services.dart' show appFlavor;

/// Configuración por entorno (Guía 13 - 2.4: separar dev / prod).
///
/// El entorno sale del *flavor* de Android con que se compiló:
///   flutter run --flavor dev
///   flutter build appbundle --release --flavor prod
/// Sin flavor (p. ej. iOS o tests) se puede forzar con --dart-define=ENV=dev;
/// si no se indica nada, se asume producción.
class AppConfig {
  AppConfig._();

  static const String _envForzado = String.fromEnvironment('ENV');

  static String get entorno {
    if (_envForzado.isNotEmpty) return _envForzado;
    return appFlavor ?? 'prod';
  }

  static bool get esProduccion => entorno == 'prod';

  /// Nunca se guardan secretos aquí: esta app no usa claves de API.
  static const String emailSoporte = 'weboweboready2@gmail.com';

  /// Publicadas con GitHub Pages desde la carpeta docs/ del repositorio.
  static const String urlBase = 'https://linozetak.github.io/pendientes';
  static const String urlPrivacidad = '$urlBase/politica_privacidad.html';
  static const String urlSoporte = '$urlBase/';
}
