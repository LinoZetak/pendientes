# Ejercicio 5 — Canal de pruebas (distribución beta)

> Subir a Play Console requiere una cuenta de desarrollador (USD 25) y TestFlight
> requiere el Apple Developer Program (USD 99/año). Aquí se documenta la
> **simulación** completa del proceso con el artefacto real ya generado
> (`app-prod-release.aab`, `1.0.0+1`, firmado con la upload key).

---

## 13. Subida a Internal testing en Google Play Console

**Artefacto:** `build/app/outputs/bundle/prodRelease/app-prod-release.aab` (47 MB; es un bundle
con las 3 ABIs — Play entrega a cada teléfono un APK optimizado de ~8–10 MB).

| # | Paso en Play Console | Valor usado |
|---|---|---|
| 1 | *Crear app* | Nombre `Pendientes - Lista simple`, idioma `es-419`, App, Gratis, aceptar políticas |
| 2 | *Panel → Configura tu app* | Completar: acceso a la app (sin restricciones), anuncios (**No**), clasificación de contenido (IARC), público objetivo (13+), Data safety (**no recopila**), política de privacidad (URL) |
| 3 | *Prueba → Prueba interna → Testers* | Crear lista de correo `beta-interna` con los correos de los 5 testers del equipo |
| 4 | *Prueba interna → Crear versión* | Aceptar **Play App Signing** (Google guarda la clave final; nosotros solo la upload key) |
| 5 | Subir `app-prod-release.aab` | Play detecta `versionCode 1`, `versionName 1.0.0`, `pe.edu.unsaac.ds2.pendientes` |
| 6 | Nombre de la versión / notas | `1.0.0 (1)` · `<es-419>Primera beta interna: crear, completar y borrar tareas.</es-419>` |
| 7 | *Revisar versión → Iniciar lanzamiento en Prueba interna* | Disponible en minutos |
| 8 | *Testers → Copiar enlace* | Se comparte el enlace de aceptación (opt-in) con los testers |
| 9 | Cada tester acepta y descarga desde Play Store | Verifica en *Acerca de*: `1.0.0 (build 1)` |

**Antes de tener cuenta (alternativa local equivalente):**
```bash
# APK release firmado con la MISMA upload key, para instalar en celulares del equipo
flutter build apk --release --flavor prod
adb install build/app/outputs/flutter-apk/app-prod-release.apk
# (en Xiaomi/MIUI activar antes "Instalar vía USB" en Opciones de desarrollador)
```
También se puede probar el AAB exactamente como lo instalaría Play con
[`bundletool`](https://github.com/google/bundletool):
```bash
java -jar bundletool.jar build-apks --bundle=build/app/outputs/bundle/prodRelease/app-prod-release.aab \
  --output=pendientes.apks --ks=%USERPROFILE%/.android-keys/pendientes/upload-keystore.jks \
  --ks-key-alias=upload --connected-device
java -jar bundletool.jar install-apks --apks=pendientes.apks
```

---

## 14. Grupo interno de TestFlight en App Store Connect

| # | Paso | Valor usado |
|---|---|---|
| 1 | *Usuarios y acceso* → invitar a los integrantes | Rol **Developer** o **App Manager** (TestFlight interno solo admite miembros del equipo, máx. 100) |
| 2 | Subir build `1.0.0 (1)` (ver `EJ3_build_ios.md`) | Estado *Processing* → ~15–30 min → *Ready to Submit* |
| 3 | *Cumplimiento de exportación* | Se responde solo gracias a `ITSAppUsesNonExemptEncryption = false` |
| 4 | *TestFlight → Pruebas internas → `+`* | Grupo **`Equipo-Interno`**, activar *Distribución automática* |
| 5 | Añadir testers al grupo | Los 5 integrantes del equipo |
| 6 | *Qué probar* | "Crear 3 tareas, marcar 1 como hecha, borrar 1 y deshacer, cerrar y reabrir la app. Revisar Acerca de." |
| 7 | Testers instalan la app **TestFlight** y aceptan la invitación por correo | Builds válidos 90 días |
| 8 | (Siguiente fase) Grupo externo `Beta-Publica` | Hasta 10 000 testers, requiere **Beta App Review** (~24 h) y enlace público |

---

## 15. Informe de pruebas: hallazgos y resolución

**Build probado:** `1.0.0+1` (APK release firmado) · **Fecha:** 22/11/2026
**Dispositivos:** emulador Pixel (Android 15), **Xiaomi M2003J15SC físico (Android 10, MIUI)**, pruebas automatizadas (`flutter test`).

| ID | Hallazgo reportado por el tester | Severidad | Causa | Resolución | Verificación |
|---|---|---|---|---|---|
| **H1** | "Si presiono **+** sin escribir nada (o solo espacios) se crea una tarea en blanco." | Media | No se validaba el texto antes de crear la tarea | Se aplica `trim()` y, si queda vacío, se muestra *"Escribe una tarea antes de agregarla"* sin crear nada (`lib/ui/tareas_page.dart`). Además `maxLength: 120` evita textos gigantes que rompían el diseño. | Test `no permite tareas vacías (hallazgo H1)` ✅ |
| **H2** | "Después de restaurar una copia del teléfono la app **se cierra al abrir**." | **Alta** (crash al iniciar → posible rechazo / mala calificación) | Si el JSON guardado estaba dañado, `jsonDecode` lanzaba una excepción no controlada | `TareasRepositorio.cargar()` captura el error, borra el dato dañado y arranca con lista vacía (`lib/data/tareas_repositorio.dart`) | Test `datos corruptos no rompen la app (hallazgo H2)` ✅ |
| **H3** | "Borré una tarea **sin querer** al deslizar y no la pude recuperar." | Baja (UX) | Borrado inmediato sin confirmación | SnackBar con acción **Deshacer** que restaura la lista anterior | Prueba manual ✅ |
| H4 | "No sé qué versión tengo instalada para reportar el error." | Baja | Faltaba información de versión | Pantalla **Acerca de** con versión y build reales vía `package_info_plus` | Prueba manual ✅ |
| **H5** | "Con **TalkBack** activado no puedo borrar tareas: deslizar mueve el foco, no borra." | Media (accesibilidad; Apple revisa VoiceOver) | El borrado solo existía como gesto (`Dismissible`) y `CheckboxListTile` une la fila en un único nodo de accesibilidad | Botón **Eliminar** con tooltip en cada fila + acción de accesibilidad **"Eliminar tarea"** (`customSemanticsActions` + `MergeSemantics`); contador como *live region*. Detalle en `docs/accesibilidad.md` | `test/accesibilidad_test.dart` (2 tests + guías Android/iOS de tamaño táctil, etiquetas y contraste) ✅ |

### Proceso aplicado
1. El tester reporta en TestFlight (captura + comentario) o en el canal del equipo indicando el build de *Acerca de*.
2. Se reproduce, se clasifica (Alta = bloquea publicación) y se agrega un test que lo detecte.
3. Se corrige, se sube **`1.0.0+2`** (el build number siempre sube) al mismo canal.
4. Cuando el build pasa la prueba sin hallazgos Alta, **se promueve el mismo artefacto** a producción
   con lanzamiento escalonado (20 % → 50 % → 100 %).

## Proceso escalonado de pruebas y métricas (camino a producción)

Cada etapa usa **el mismo AAB** que la anterior (no se recompila) y solo avanza si cumple sus
criterios de salida. El AAB lo genera el CI (`.github/workflows/android_release.yml`) al crear el
tag `v1.0.0+N`, firmado con la upload key guardada en *GitHub Secrets*.

| Etapa | Play Console | App Store | Quién | Duración | Criterio de salida (métricas) |
|---|---|---|---|---|---|
| 0. CI | — | — | Automático | por commit | `flutter analyze` 0 issues · `flutter test` 100 % OK · ficha dentro de límites |
| 1. Interna | Internal testing | TestFlight interno | Equipo (≤ 100) | 2–3 días | 0 crashes · 0 hallazgos **Alta** abiertos · flujo instalar→usar→actualizar OK |
| 2. Cerrada | Closed testing (lista de correos del curso) | TestFlight externo (grupo `Curso-DS2`) | 20–50 compañeros | 1 semana | Usuarios sin fallos ≥ 99.5 % · ANR < 0.47 % · crashes < 1.09 % (umbrales *Android vitals*) · ≥ 10 respuestas de feedback |
| 3. Abierta | Open testing (enlace público) | — | Cualquiera | 1–2 semanas | Calificación beta ≥ 4.0 · sin nuevos hallazgos Media/Alta |
| 4. Producción | Lanzamiento escalonado **20 % → 50 % → 100 %** | Phased Release (7 días) | Público | 1 semana | En cada salto: vitals bajo umbral; si se superan → **pausar rollout** y publicar `x.y.(z+1)` |

**Dónde se leen las métricas:** Play Console → *Calidad → Android vitals* (crashes, ANR) y
*Prueba → Comentarios*; App Store Connect → *TestFlight → Comentarios / Fallos* y Xcode Organizer.

**Mejora continua:** cada hallazgo entra como fila en la tabla de arriba (ID, severidad, causa,
resolución, test de regresión). Ningún hallazgo se cierra sin un test o una prueba manual registrada,
y la retrospectiva de cada etapa actualiza este documento y `CHANGELOG.md`.
