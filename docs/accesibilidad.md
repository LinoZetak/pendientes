# Accesibilidad — Pendientes

Rúbrica (sección 7, "Cumplimiento de políticas y metadatos", nivel 4): *"incluye formulario
de seguridad de datos y accesibilidad documentada"*.

## Medidas implementadas

| # | Medida | Dónde | Por qué |
|---|---|---|---|
| A1 | Botón **Eliminar** visible en cada tarea, con tooltip `Eliminar "<tarea>"` | `lib/ui/tareas_page.dart` (`secondary` del `CheckboxListTile`) | Deslizar para borrar es difícil con problemas motores y no se puede hacer con lector de pantalla. |
| A2 | Acción personalizada **"Eliminar tarea"** en el nodo de la fila (`customSemanticsActions` + `MergeSemantics`) | `lib/ui/tareas_page.dart` (`accionEliminar`) | `CheckboxListTile` une la fila en un único nodo; sin esto TalkBack/VoiceOver no podían llegar al botón de borrar. |
| A3 | Contador "N pendiente(s) de M" como **live region** | `lib/ui/tareas_page.dart` | El lector anuncia el cambio al marcar, agregar o borrar. |
| A4 | Todos los `IconButton` tienen **tooltip** (Agregar, Acerca de, Eliminar) | `tareas_page.dart` | El tooltip es también la etiqueta que lee el lector de pantalla. |
| A5 | Ícono decorativo de "Acerca de" excluido (`ExcludeSemantics`) y título marcado como **encabezado** | `lib/ui/acerca_de_page.dart` | Evita ruido y permite navegar por encabezados. |
| A6 | URL de privacidad y correo de soporte **seleccionables** (`SelectableText`) | `acerca_de_page.dart` | Se pueden copiar sin teclear. |
| A7 | Tema claro **y oscuro** generados con `ColorScheme.fromSeed` (Material 3) | `lib/main.dart` | Contraste calculado por Material 3; respeta la preferencia del sistema. |
| A8 | Textos con tamaño del tema (sin tamaños fijos) | toda la UI | Respeta el tamaño de fuente del sistema (*font scale*). |
| A9 | Campo de texto con `labelText` y acción "Listo" del teclado para agregar | `tareas_page.dart` | Etiqueta leída por el lector; no obliga a buscar el botón. |

## Verificación automática

`test/accesibilidad_test.dart` (se ejecuta con `flutter test` y en el CI):

| Guía de `flutter_test` | Qué comprueba | Resultado |
|---|---|---|
| `androidTapTargetGuideline` | Zonas táctiles ≥ 48×48 dp (Android) | ✅ |
| `iOSTapTargetGuideline` | Zonas táctiles ≥ 44×44 pt (Apple HIG) | ✅ |
| `labeledTapTargetGuideline` | Todo elemento tocable tiene etiqueta | ✅ |
| `textContrastGuideline` | Contraste de texto ≥ 4.5:1 (WCAG AA) | ✅ |
| Acción "Eliminar tarea" | La fila expone la acción personalizada y el botón borra la tarea | ✅ |

## Verificación manual (antes de cada envío)

1. **Android — TalkBack** (Ajustes → Accesibilidad → TalkBack): recorrer la lista con deslizamiento
   de un dedo; en una tarea, deslizar arriba→derecha para abrir *Acciones* y usar "Eliminar tarea".
2. **Tamaño de fuente máximo** (Ajustes → Pantalla → Tamaño de fuente): no debe cortarse texto.
3. **Modo oscuro**: revisar contraste del texto tachado y del contador.
4. **iOS — VoiceOver**: mismo recorrido (rotor → Acciones). *Pendiente: requiere Mac/iPhone.*

## Declaración en las tiendas

- **Google Play**: no hay un formulario obligatorio de accesibilidad; opcionalmente puede
  mencionarse en la descripción completa ("compatible con TalkBack").
- **App Store Connect**: sección *Accessibility Nutrition Labels* → declarar **VoiceOver**,
  **Dark Interface**, **Larger Text** y **Sufficient Contrast**.
