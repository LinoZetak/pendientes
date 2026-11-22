# Changelog — Pendientes

Todos los cambios relevantes de la app se documentan aquí.
Formato basado en [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/) y
[Versionado Semántico 2.0.0](https://semver.org/lang/es/).

---

## Estrategia de versionado del equipo

La versión vive **solo** en `pubspec.yaml` con el formato `MAJOR.MINOR.PATCH+BUILD`:

```yaml
version: 1.0.0+1
```

| Parte   | Se mapea a                                           | Cuándo se incrementa |
|---------|------------------------------------------------------|----------------------|
| `MAJOR` | `versionName` (Android) / `CFBundleShortVersionString` (iOS) | Cambios incompatibles: rediseño completo, migración de datos que rompe compatibilidad. |
| `MINOR` | ídem                                                 | Funcionalidad nueva compatible (p. ej. categorías de tareas). |
| `PATCH` | ídem                                                 | Corrección de errores sin funcionalidad nueva. |
| `BUILD` | `versionCode` (Android) / `CFBundleVersion` (iOS)    | **En cada build que se suba a una tienda**, incluso a canales de prueba. Nunca se reinicia ni se repite. |

### Reglas

1. **El build number solo sube.** Google Play y App Store rechazan un build cuyo número ya fue usado, aunque haya sido en Internal testing o TestFlight.
2. Un mismo build number se usa para Android e iOS en la misma entrega, para que el equipo hable de "el build 7" sin ambigüedad.
3. Los builds de prueba se promueven a producción **sin recompilar** (mismo artefacto → mismo número).
4. Antes de cada envío:
   - se actualiza `pubspec.yaml`,
   - se añade la entrada en este archivo (sección `[Sin publicar]` → versión con fecha),
   - se etiqueta en git: `git tag v1.0.0+1`.
5. El tag dispara el CI, que compila y firma el AAB `prod` (`.github/workflows/android_release.yml`).
   También se puede forzar desde CI sin editar el archivo:
   `flutter build appbundle --build-name=1.0.1 --build-number=8`.
6. Ramas: `main` = lo publicado; `develop` = siguiente versión; `hotfix/x.y.z` para PATCH urgentes.

### Ejemplo de evolución

| Entrega                         | pubspec.yaml | Canal                    |
|---------------------------------|--------------|--------------------------|
| Primera beta                    | `1.0.0+1`    | Internal testing / TestFlight interno |
| Corrige hallazgos de testers    | `1.0.0+2`    | Internal testing / TestFlight interno |
| Lanzamiento                     | `1.0.0+2`    | Producción (mismo artefacto promovido) |
| Bug en producción               | `1.0.1+3`    | Producción (rollout escalonado 20 %) |
| Nueva función                   | `1.1.0+4`    | Closed testing → Producción |

---

## [Sin publicar]

### Planeado
- Categorías y fechas límite para las tareas.

## [1.0.0+1] — 2026-11-22

### Añadido
- Lista de tareas: agregar, marcar como hecha y eliminar deslizando.
- Persistencia local en el dispositivo (`shared_preferences`); sin cuentas ni servidores.
- Pantalla "Acerca de" con versión y build reales (`package_info_plus`).
- Ícono adaptativo (Android) e ícono sin transparencia (iOS); splash screen de marca.
- Firma de release con upload key (Android).

- Flavors `dev` ("Pendientes DEV", `.dev`, `-dev`) y `prod`; el entorno se lee del flavor.
- CI/CD con GitHub Actions: análisis, tests y AAB firmado al crear un tag.
- Accesibilidad: botón y acción de lector de pantalla para eliminar, contador anunciado, tests de guías Android/iOS.
- Soporte y política de privacidad públicos (GitHub Pages); correo de soporte real.

### Corregido (hallazgos de la prueba interna)
- H1: ya no se pueden crear tareas vacías o con solo espacios.
- H2: datos locales corruptos ya no cierran la app; se reinicia la lista.
- H3: se puede deshacer el borrado de una tarea.
- H5: con TalkBack/VoiceOver ya se pueden eliminar tareas.
