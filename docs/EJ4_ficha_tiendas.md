# Ejercicio 4 — Ficha de publicación para ambas tiendas

Límites de caracteres verificados con `python tool/verificar_ficha.py`.

---

## A. Google Play Store (Play Console → Presencia en la tienda → Ficha principal)

### Nombre de la app (máx. 30)
```
Pendientes - Lista simple
```

### Descripción breve (máx. 80)
```
Anota tus tareas, márcalas al terminar y sin cuentas: todo queda en tu celular.
```

### Descripción completa (máx. 4000)
```
Pendientes es la forma más sencilla de no olvidar lo que tienes que hacer.

Sin registros, sin anuncios y sin conexión a internet: abres la app, escribes tu tarea y listo.

✔ AGREGA TAREAS EN SEGUNDOS
Escribe y presiona "+". Tus pendientes aparecen al instante, los más recientes primero.

✔ MARCA LO QUE YA HICISTE
Toca la casilla y la tarea se tacha. El contador te dice cuántas te faltan.

✔ BORRA DESLIZANDO… Y DESHAZ SI TE EQUIVOCAS
Desliza una tarea hacia la izquierda para eliminarla. ¿Fue sin querer? Toca "Deshacer".

✔ TUS DATOS SON TUYOS
Las tareas se guardan solo en tu dispositivo. La app no pide permisos, no crea cuentas y no envía nada a ningún servidor.

✔ MODO CLARO Y OSCURO
Se adapta automáticamente al tema de tu teléfono.

Ideal para estudiantes, listas de compras, pendientes del trabajo o del hogar.

¿Sugerencias o problemas? Escríbenos a weboweboready2@gmail.com
```

### Recursos gráficos
| Recurso | Requisito Play | Archivo |
|---|---|---|
| Ícono de la app | 512×512 PNG 32-bit | `assets/icon/icon.png` redimensionado (`python tool/verificar_ficha.py` genera `store/play_icon_512.png`) |
| Gráfico de funciones | 1024×500 PNG/JPG | `assets/icon/feature_graphic.png` |
| Capturas teléfono | 2–8, 16:9 o 9:16, lado mín. 320 px | Tomar del emulador: lista vacía, lista con tareas, tarea tachada, "Acerca de" |
| Capturas tablet 7"/10" | Recomendadas | Opcional (la app es responsive) |

### Categorización
- **Tipo:** Aplicación · **Categoría:** Productividad
- **Etiquetas:** Lista de tareas, Productividad, Organizador
- **Email de contacto:** weboweboready2@gmail.com · **Sitio web:** https://linozetak.github.io/pendientes/
- **Política de privacidad:** https://linozetak.github.io/pendientes/politica_privacidad.html (GitHub Pages, carpeta `docs/`)

### Clasificación de contenido (cuestionario IARC)
Categoría: *Utilidad, productividad, comunicación u otros*. Respuestas: violencia **No**, sexualidad **No**,
lenguaje **No**, sustancias **No**, apuestas **No**, interacción entre usuarios **No**, comparte ubicación **No**,
compras digitales **No**. → Resultado esperado: **PEGI 3 / ESRB Everyone / Apto para todo público**.

### Seguridad de los datos (Data safety)
| Pregunta | Respuesta |
|---|---|
| ¿La app recopila o comparte alguno de los tipos de datos requeridos? | **No** |
| ¿Los datos se cifran en tránsito? | No aplica (no hay transmisión) |
| ¿Los usuarios pueden pedir que se borren sus datos? | Sí: desinstalando la app o borrando las tareas |

### Público objetivo
13 años en adelante (evita requisitos adicionales de la Familias). No contiene anuncios.

---

## B. Apple App Store (App Store Connect → Información de la app / Versión 1.0)

### Nombre (máx. 30)
```
Pendientes - Lista simple
```

### Subtítulo (máx. 30)
```
Tareas sin cuentas ni anuncios
```

### Texto promocional (máx. 170, editable sin nueva revisión)
```
Nuevo: ahora puedes deshacer una tarea eliminada por error. Tus pendientes siguen guardados solo en tu iPhone.
```

### Descripción (máx. 4000)
Misma descripción completa de Google Play, reemplazando "celular/teléfono" por "iPhone".

### Palabras clave (máx. 100, separadas por coma, sin espacios, sin repetir el nombre)
```
tareas,lista,checklist,pendientes,organizador,productividad,recordar,compras,estudio,todo,notas
```

### Otros campos
| Campo | Valor |
|---|---|
| Categoría principal / secundaria | Productividad / Utilidades |
| URL de soporte (obligatoria) | https://linozetak.github.io/pendientes/ |
| URL de política de privacidad (obligatoria) | https://linozetak.github.io/pendientes/politica_privacidad.html |
| Clasificación por edad | Todas las respuestas "Ninguna" → **4+** |
| Precio | Gratis · Disponibilidad: todos los países |
| Copyright | 2026 Equipo Pendientes — UNSAAC |
| App Privacy (Nutrition Label) | **Data Not Collected** |
| Capturas obligatorias | iPhone 6.9" (1320×2868) o 6.5" (1284×2778); iPad 13" si se marca iPad |
| Notas para el revisor | "La app no requiere inicio de sesión. Para probar: escriba una tarea y presione +." |
