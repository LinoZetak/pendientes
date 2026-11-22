import 'package:flutter/material.dart';

import 'core/app_config.dart';
import 'core/log.dart';
import 'ui/tareas_page.dart';

void main() {
  logDebug('Iniciando en entorno ${AppConfig.entorno}');
  runApp(const PendientesApp());
}

class PendientesApp extends StatelessWidget {
  const PendientesApp({super.key});

  static const colorMarca = Color(0xFF1F3A68);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pendientes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: colorMarca),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: colorMarca,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const TareasPage(),
    );
  }
}
