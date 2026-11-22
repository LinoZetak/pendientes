# Pendientes — Práctica 13: Preparación para publicación de apps Flutter

Desarrollo de Software II · UNSAAC · Google Play Store & Apple App Store

App de lista de tareas con almacenamiento **solo local**, usada para recorrer todo el flujo
de preparación y publicación de la guía 13.

| | |
|---|---|
| applicationId / Bundle ID | `pe.edu.unsaac.ds2.pendientes` |
| Versión | `1.0.0+1` (ver [CHANGELOG.md](CHANGELOG.md)) |
| Flutter | 3.47.7 · Dart 3.13.5 |

## Dónde está cada ejercicio

| Ejercicio | Qué se hizo | Archivos |
|---|---|---|
| **1. Identidad y versión** | ID en dominio inverso igual en Android e iOS, nombre "Pendientes", versión semántica, estrategia de versionado | `android/app/build.gradle.kts`, `ios/Runner.xcodeproj/project.pbxproj`, `ios/Runner/Info.plist`, `pubspec.yaml`, `CHANGELOG.md` |
| **2. Recursos visuales** | Ícono 1024×1024 (sin alfa), foreground adaptativo, splash, feature graphic | `tool/generar_icono.py`, `assets/icon/`, config en `pubspec.yaml` |
| **3. Builds firmados** | Upload keystore + `key.properties` + `signingConfigs.release`; AAB y APK release firmados; guía de firma iOS | `android/app/build.gradle.kts`, `docs/EJ3_build_ios.md`, `ios/ExportOptions.plist`, `ios/Runner/PrivacyInfo.xcprivacy` |
| **4. Ficha de la tienda** | Textos Play y App Store (límites verificados), IARC, Data safety, política de privacidad | `docs/EJ4_ficha_tiendas.md`, `docs/politica_privacidad.md`, `tool/verificar_ficha.py`, `store/` |
| **5. Canal de pruebas** | Internal testing + TestFlight paso a paso, informe con 4 hallazgos resueltos | `docs/EJ5_canal_pruebas.md`, `test/` |
| **6. Auditoría final** | Checklist con evidencia, 3 riesgos, plan de acción, autoevaluación con rúbrica | `docs/EJ6_auditoria_final.md` |
| **Extra (rúbrica nivel 4)** | Flavors dev/prod, CI/CD con firma automática, accesibilidad verificada, GitHub Pages | `android/app/build.gradle.kts`, `.github/workflows/android_release.yml`, `docs/accesibilidad.md`, `test/accesibilidad_test.dart`, `docs/index.md` |

## Comandos

```bash
flutter pub get
flutter analyze                          # 2.4: sin issues
flutter test                             # 8 pruebas (incluye accesibilidad)

# Desarrollo (flavor dev: "Pendientes DEV", se instala junto a la de producción)
flutter run --flavor dev

# Recursos visuales (Ej. 2)
python tool/generar_icono.py
dart run flutter_launcher_icons
dart run flutter_native_splash:create

# Ficha de tienda (Ej. 4)
python tool/verificar_ficha.py

# Builds de release (Ej. 3)
flutter build appbundle --release --flavor prod
#   -> build/app/outputs/bundle/prodRelease/app-prod-release.aab
flutter build apk --release --flavor prod
#   -> build/app/outputs/flutter-apk/app-prod-release.apk
flutter install --flavor prod --release   # instalar en el celular conectado
flutter build ipa --release --export-options-plist=ios/ExportOptions.plist   # solo en macOS
```

## Firma de Android (importante)

`android/key.properties` y el `.jks` **no se suben a Git** (están en `android/.gitignore`).
Formato del archivo:

```properties
storePassword=<password>
keyPassword=<password>
keyAlias=upload
storeFile=C:/Users/<usuario>/.android-keys/pendientes/upload-keystore.jks
```

## CI/CD (GitHub Actions)

`.github/workflows/android_release.yml`:
- **push / PR** → `flutter analyze`, `flutter test`, verificación de ficha y APK `dev`.
- **tag `v*`** (ej. `git tag v1.0.0+2 && git push --tags`) → AAB `prod` **firmado** con la upload key.

Secrets necesarios (Settings → Secrets and variables → Actions):

| Secret | Valor |
|---|---|
| `ANDROID_KEYSTORE_BASE64` | `base64 -w0 upload-keystore.jks` (en PowerShell: `[Convert]::ToBase64String([IO.File]::ReadAllBytes("ruta\upload-keystore.jks"))`) |
| `ANDROID_KEYSTORE_PASSWORD` | `storePassword` de `key.properties` |
| `ANDROID_KEY_PASSWORD` | `keyPassword` |
| `ANDROID_KEY_ALIAS` | `upload` |

## Sitio público (GitHub Pages)

Settings → Pages → *Deploy from a branch* → `main` / `/docs`. Publica:
- Soporte: `https://linozetak.github.io/pendientes/`
- Privacidad: `https://linozetak.github.io/pendientes/politica_privacidad.html`

Si `key.properties` no existe (otra PC), el build de release se firma con la clave debug
para poder probar, **pero ese build no sirve para subir a Play**.

## Estructura

```
lib/
  core/      app_config.dart (entorno por flavor, URLs públicas), log.dart (logs solo en debug)
  models/    tarea.dart
  data/      tareas_repositorio.dart (SharedPreferences, tolerante a datos corruptos)
  ui/        tareas_page.dart, acerca_de_page.dart (versión real con package_info_plus)
test/        tarea_test.dart, widget_test.dart, accesibilidad_test.dart
docs/        ejercicios 3–6, accesibilidad; index.md + política = sitio GitHub Pages
.github/     workflow de CI/CD
tool/        scripts de recursos gráficos y verificación de ficha
store/       recursos gráficos con tamaños de tienda
```
