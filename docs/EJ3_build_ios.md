# Ejercicio 3 (punto 9) — Firma en Xcode y build de release para iOS

> **Limitación real:** `flutter build ipa` **solo funciona en macOS con Xcode**.
> Este proyecto se desarrolló en Windows, por lo que el `.ipa` **no se generó**.
> Todo lo que se puede dejar listo desde Windows ya está hecho (ver tabla); los
> pasos de abajo se ejecutan tal cual en una Mac del laboratorio o en un servicio
> de CI con macOS (Codemagic, GitHub Actions `macos-latest`).

## Lo que ya está configurado en el repositorio

| Elemento | Archivo | Valor |
|---|---|---|
| Bundle Identifier | `ios/Runner.xcodeproj/project.pbxproj` | `pe.edu.unsaac.ds2.pendientes` (igual que el applicationId de Android) |
| Nombre visible | `ios/Runner/Info.plist` → `CFBundleDisplayName` | `Pendientes` |
| Versión / build | `Info.plist` → `$(FLUTTER_BUILD_NAME)` / `$(FLUTTER_BUILD_NUMBER)` | Salen de `pubspec.yaml` (`1.0.0+1`) |
| Cifrado | `Info.plist` → `ITSAppUsesNonExemptEncryption = false` | Evita la pregunta de exportación en cada subida |
| Permisos | `Info.plist` | **Ninguno** — la app no usa cámara, ubicación, fotos, etc. |
| Ícono | `ios/Runner/Assets.xcassets/AppIcon.appiconset` | 21 tamaños (20×20 → 1024×1024), **sin canal alfa** (`remove_alpha_ios: true`) |
| Splash | `ios/Runner/Base.lproj/LaunchScreen.storyboard` | Generado por `flutter_native_splash` |
| Privacy manifest | `ios/Runner/PrivacyInfo.xcprivacy` | Sin tracking, sin datos recopilados, UserDefaults motivo `CA92.1` |
| Opciones de exportación | `ios/ExportOptions.plist` | método `app-store-connect`, firma automática |

## Paso a paso en la Mac

### 1. Requisitos
- Mac con Xcode actualizado y CocoaPods (`sudo gem install cocoapods`).
- Apple ID inscrito en el **Apple Developer Program** (USD 99/año).

### 2. Registrar el App ID
1. developer.apple.com → *Certificates, Identifiers & Profiles* → **Identifiers** → `+`.
2. Tipo *App IDs* → *App*.
3. Bundle ID **explícito**: `pe.edu.unsaac.ds2.pendientes`. Sin capabilities extra.

### 3. Crear la app en App Store Connect
1. appstoreconnect.apple.com → **Apps** → `+` → *Nueva app*.
2. Plataforma iOS, nombre `Pendientes - Lista simple`, idioma principal Español (México/España),
   Bundle ID el del paso 2, SKU `pendientes-001`.

### 4. Firma en Xcode
```bash
cd publica_app
flutter pub get
cd ios && pod install && cd ..
open ios/Runner.xcworkspace      # SIEMPRE el .xcworkspace, no el .xcodeproj
```
1. Seleccionar el proyecto **Runner** → target **Runner** → pestaña **Signing & Capabilities**.
2. Marcar **Automatically manage signing**.
3. **Team**: el equipo del Developer Program.
4. Verificar que **Bundle Identifier** = `pe.edu.unsaac.ds2.pendientes`.
5. Xcode crea solo el certificado **Apple Distribution** y el provisioning profile
   **App Store** al archivar. (Firma manual: crear ambos en el portal, descargarlos y
   elegirlos en *Provisioning Profile*.)
6. Arrastrar `ios/Runner/PrivacyInfo.xcprivacy` al grupo *Runner* (marcar target Runner).
7. En `ios/ExportOptions.plist` reemplazar `TU_TEAM_ID` por el Team ID real.

### 5. Generar el build
```bash
flutter build ipa --release --dart-define=ENV=prod \
  --export-options-plist=ios/ExportOptions.plist
# Salida: build/ios/archive/Runner.xcarchive
#         build/ios/ipa/*.ipa
```
Alternativa: Xcode → *Product* → *Destination: Any iOS Device* → **Product › Archive** →
*Organizer* → **Distribute App** → *App Store Connect* → *Upload*.

### 6. Subir
- Desde Organizer (paso anterior), o
- App **Transporter** (arrastrar el `.ipa`), o
- `xcrun altool --upload-app -f build/ios/ipa/*.ipa -t ios --apiKey <KEY> --apiIssuer <ISSUER>`

### 7. Capturas a tomar como evidencia
1. *Signing & Capabilities* con Team y perfil asignados (sin errores rojos).
2. Organizer con el archive `1.0.0 (1)`.
3. App Store Connect → TestFlight mostrando el build *Processing* → *Ready to Test*.

## Errores comunes y solución

| Error | Causa | Solución |
|---|---|---|
| `No profiles for 'pe.edu.unsaac.ds2.pendientes' were found` | App ID no registrado o Team incorrecto | Registrar el App ID (paso 2) y elegir el Team correcto |
| `Invalid large app icon … can't be transparent` | Ícono 1024 con alfa | Ya resuelto con `remove_alpha_ios: true` |
| `The bundle version must be higher than the previously uploaded version` | Build number repetido | Subir `+N` en `pubspec.yaml` (ver CHANGELOG.md) |
| `ITMS-91053: Missing API declaration` | Falta privacy manifest | Agregar `PrivacyInfo.xcprivacy` al target (paso 4.6) |
