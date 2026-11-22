# Ejercicio 6 — Auditoría final (integrador)

**Proyecto auditado:** Pendientes (`publica_app`) · **Build:** `1.0.0+1` · **Fecha:** 22/11/2026
**Modalidad:** trabajo individual · **Autor y responsable:** Lino Zeynt Huaracallo Arenas

## 16. Checklist de la sección 5 con evidencia

| Ítem | Estado | Evidencia |
|---|---|---|
| **Versión y build number** | ✅ Cumplido | `pubspec.yaml` → `version: 1.0.0+1`. El APK reporta `versionCode='1' versionName='1.0.0'` (`aapt2 dump badging`). Estrategia en `CHANGELOG.md`; el flavor `dev` añade el sufijo `-dev` para no confundirlo con producción. |
| **Íconos y splash screen** | ✅ Cumplido | `flutter_launcher_icons` generó ícono adaptativo Android (`res/mipmap-anydpi-v26/ic_launcher.xml`) y 21 tamaños iOS. `icon.png` es **RGB** (sin alfa) y `remove_alpha_ios: true`. Splash con `flutter_native_splash` (incluye Android 12). Verificado en un Xiaomi M2003J15SC físico. |
| **Build firmado** | 🟡 Parcial | **Android ✅**: AAB prod firmado con la upload key — `jarsigner -verify` muestra `CN=Pendientes, OU=Desarrollo de Software II, O=UNSAAC`, SHA-256 `56:3D:57:03:…:D9:2F`. Firma **automatizada en CI** (`.github/workflows/android_release.yml`) con la keystore en *GitHub Secrets*. **iOS ⏳**: IPA pendiente (requiere Mac + cuenta Apple); configuración lista en `docs/EJ3_build_ios.md`. |
| **Permisos declarados** | ✅ Cumplido | La app no pide permisos: el APK release solo contiene el permiso interno automático `DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`. `Info.plist` sin claves `NS*UsageDescription` porque no se usan. |
| **Política de privacidad** | ✅ Cumplido | `docs/politica_privacidad.md` publicada con GitHub Pages en `https://linozetak.github.io/pendientes/politica_privacidad.html`; la misma URL en `lib/core/app_config.dart` (pantalla *Acerca de*) y en ambas fichas (`docs/EJ4_ficha_tiendas.md`). |
| **Capturas de pantalla** | ⏳ Pendiente | Recursos gráficos listos en `store/` (ícono 512, ícono 1024, feature graphic 1024×500). Las capturas del teléfono se toman cuando la app esté terminada (mín. 2 en Play; iPhone 6.9"/6.5" en App Store). |
| **Clasificación de contenido** | 🟡 Preparado | Respuestas del cuestionario IARC y Age Rating documentadas en `docs/EJ4_ficha_tiendas.md` (→ PEGI 3 / 4+). Se envían al crear la app en cada consola. |
| **Pruebas en canal beta** | 🟡 Simulado | `flutter test` **8/8** ✅ (incluye accesibilidad), `flutter analyze` sin issues ✅, APK release instalado y probado en un teléfono físico. Proceso escalonado interno → cerrado → abierto → producción con métricas y 5 hallazgos resueltos en `docs/EJ5_canal_pruebas.md`. Subida real pendiente de cuentas. |
| **Textos de la ficha** | ✅ Cumplido | `python tool/verificar_ficha.py` (también corre en el CI): nombre 25/30, descripción breve 79/80, completa 894/4000, subtítulo 30/30, keywords 95/100 sin repetidos. |
| **Datos de contacto y soporte** | ✅ Cumplido | Correo de soporte `weboweboready2@gmail.com` en la app, la política y las fichas. Página de soporte pública (obligatoria en App Store): `https://linozetak.github.io/pendientes/` (`docs/index.md`). |

**Resumen:** 6 cumplidos · 3 parciales/preparados (IPA, clasificación y beta real, que dependen de Mac y cuentas pagadas) · 1 pendiente (capturas).

### Fragmentos de evidencia

```kotlin
// android/app/build.gradle.kts — identidad, flavors y firma
applicationId = "pe.edu.unsaac.ds2.pendientes"
productFlavors {
    create("dev")  { applicationIdSuffix = ".dev"; resValue("string", "app_name", "Pendientes DEV") }
    create("prod") { resValue("string", "app_name", "Pendientes") }
}
signingConfig = signingConfigs.getByName("release")   // lee android/key.properties (fuera de Git)
```

```dart
// lib/core/app_config.dart — sin secretos, URLs públicas reales
static const String emailSoporte = 'weboweboready2@gmail.com';
static const String urlPrivacidad = '$urlBase/politica_privacidad.html';
```

```text
$ flutter analyze   →  No issues found!
$ flutter test      →  00:02 +8: All tests passed!
```

## 17. Los 3 riesgos más importantes de rechazo

| # | Riesgo | Tienda | Por qué rechazaría | Probabilidad |
|---|---|---|---|---|
| **R1** | **Capturas faltantes o que no muestran la app real** | Ambas | Play Console no deja enviar a revisión sin al menos 2 capturas; Apple rechaza por *Guideline 2.3.3* si las capturas no reflejan la app en uso. | Alta hasta que se tomen |
| **R2** | **Funcionalidad mínima** (*Guideline 4.2 — Minimum Functionality*) | App Store | Apple rechaza apps "demasiado simples" que no aportan más que una web. Una lista de tareas básica está en la zona de riesgo. | Media |
| **R3** | **Pérdida o filtración de la upload key / build number repetido** | Play (y App Store para el número) | Sin el keystore no se pueden firmar actualizaciones hasta pedir un reset a Google (días de demora); subir un build con número ya usado se rechaza automáticamente. | Media-baja (mitigado: `.gitignore`, respaldo, secrets de CI y regla de versionado) |

Riesgo resuelto en esta auditoría: las URLs de privacidad y soporte tenían placeholder (`example.com`),
lo que bloquea Play y provoca rechazo en Apple (*5.1.1* y *1.5*). Ahora apuntan a GitHub Pages.

## 18. Plan de acción

Trabajo individual: el autor es responsable de todas las acciones.

| # | Acción | Riesgo / ítem | Responsable | Plazo | Criterio de terminado | Estado |
|---|---|---|---|---|---|---|
| 1 | Correo de soporte real, publicar política + página de soporte en GitHub Pages y actualizar `AppConfig` | Privacidad, Contacto | Lino Zeynt Huaracallo Arenas | 22/11/2026 | Las 2 URLs abren en incógnito; la app muestra la URL real | ✅ Hecho |
| 2 | Respaldar keystore + `key.properties` en USB cifrado / nube privada (no en Git) y cargarlos en *GitHub Secrets* | R3 | Lino Zeynt Huaracallo Arenas | 23/11/2026 | 2 copias verificadas con `keytool -list`; job `release_prod` del CI en verde | ⏳ |
| 3 | Tomar capturas: 4 de teléfono Android y 4 de iPhone 6.9", con datos de ejemplo realistas | R1, Capturas | Lino Zeynt Huaracallo Arenas | 25/11/2026 | Capturas cargadas en ambas fichas | ⏳ |
| 4 | Crear cuenta Play Console, completar ficha, IARC, Data safety y subir AAB a Internal testing | Beta, Clasificación | Lino Zeynt Huaracallo Arenas | 27/11/2026 | 5 testers instalan `1.0.0 (1)` desde Play | ⏳ |
| 5 | En una Mac del laboratorio: firmar en Xcode, `flutter build ipa`, subir a TestFlight grupo `Equipo-Interno` | Build firmado iOS, Beta | Lino Zeynt Huaracallo Arenas | 29/11/2026 | Build *Ready to Test* en TestFlight | ⏳ |
| 6 | Agregar valor diferencial antes de enviar a Apple: categorías y recordatorio con fecha límite (`1.1.0`) | R2 | Lino Zeynt Huaracallo Arenas | 06/12/2026 | Funciones probadas + tests; notas para el revisor actualizadas | ⏳ |
| 7 | Revisar hallazgos de beta, subir `1.0.0+2`, promover a producción con rollout escalonado 20 % | Beta, Versión | Lino Zeynt Huaracallo Arenas | 10/12/2026 | 0 hallazgos de severidad Alta abiertos y vitals bajo umbral | ⏳ |

## Autoevaluación con la rúbrica (sección 7)

| Criterio | Nivel | Justificación |
|---|---|---|
| Configuración del proyecto | **4 – Sobresaliente** | ID coherente en ambas plataformas, versionado semántico documentado y **flavors `dev`/`prod`** (instalables a la vez, nombre y entorno distintos) |
| Firma y generación de builds | **4 – Sobresaliente** | AAB firmado con la upload key; **firma automatizada en CI/CD** (GitHub Actions) con credenciales en *Secrets*, borradas del runner al terminar. iOS solo configurado (sin Mac) |
| Recursos visuales | **3 – Competente** | Ícono adaptativo, splash, feature graphic y tamaños de tienda; faltan las capturas (se tomarán con la app terminada) |
| Cumplimiento de políticas y metadatos | **4 – Sobresaliente** | Política específica **publicada**, sin permisos, IARC, **Data safety**, privacy manifest y **accesibilidad documentada y verificada con tests** (`docs/accesibilidad.md`) |
| Proceso de publicación y pruebas | **3 – Competente** | Proceso escalonado interno → cerrado → abierto con métricas definido y 5 hallazgos resueltos con tests; sin subida real a las tiendas (requiere cuentas de pago) |
| **Total** | **18 / 20** | **Sobresaliente (16–20)**: con las capturas (acción 3) los recursos visuales pasan a 4 |
