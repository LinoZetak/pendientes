import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../core/app_config.dart';

/// Muestra versión y build number reales (package_info_plus) para que
/// los testers indiquen exactamente qué build están probando.
class AcercaDePage extends StatelessWidget {
  const AcercaDePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acerca de')),
      body: FutureBuilder<PackageInfo>(
        future: PackageInfo.fromPlatform(),
        builder: (context, snap) {
          final info = snap.data;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Decorativo: se oculta al lector de pantalla (accesibilidad).
              const ExcludeSemantics(
                child: Icon(Icons.checklist_rounded, size: 72),
              ),
              const SizedBox(height: 8),
              Semantics(
                header: true,
                child: Text(
                  'Pendientes',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.tag),
                title: const Text('Versión'),
                subtitle: Text(
                  info == null
                      ? '...'
                      : '${info.version} (build ${info.buildNumber})',
                ),
              ),
              ListTile(
                leading: const Icon(Icons.fingerprint),
                title: const Text('Identificador'),
                subtitle: Text(info?.packageName ?? '...'),
              ),
              ListTile(
                leading: const Icon(Icons.layers),
                title: const Text('Entorno'),
                subtitle: Text(AppConfig.entorno),
              ),
              const ListTile(
                leading: Icon(Icons.privacy_tip_outlined),
                title: Text('Privacidad'),
                subtitle: SelectableText(
                  'Tus tareas se guardan solo en este dispositivo. '
                  'No se envían a ningún servidor.\n${AppConfig.urlPrivacidad}',
                ),
              ),
              const ListTile(
                leading: Icon(Icons.mail_outline),
                title: Text('Soporte'),
                subtitle: SelectableText(
                  '${AppConfig.emailSoporte}\n${AppConfig.urlSoporte}',
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
