# Acuerdo de trabajo

Este documento define **cómo trabajamos**, no qué va en la app. Se puede corregir en cualquier momento.

## 1. Reglas

1. **Un paso a la vez.** No se escribe código del paso N+1 hasta que el paso N esté aprobado.
2. **Todo paso tiene cinco partes:** Objetivo → Concepto → Decisión → Implementación → Verificación.
3. **Cada paso termina en "Tu turno".** Ahí tú eliges una respuesta:
   - `sigue` → avanzamos al siguiente paso;
   - `cambia` → ajustamos lo que no te gustó antes de avanzar;
   - `explícame más` → vuelvo a explicar, con ejemplos, sin escribir código nuevo;
   - o bien me devuelves la idea con tus palabras, para confirmar que se entendió.
4. **Git sin commits.** Se usa Git solo para ver cambios (`git status`, `git diff`). **Yo nunca hago commit**: tú decides cuándo guardarlos y los haces manualmente. Esta regla es global para todos los chats de OpenCode.
5. **Nada de "muchos archivos de golpe".** Si un paso es grande, se divide en subpasos.
6. **La publicación va al final.** APK, Play Store o instalador de Windows se deciden juntos
   en la última fase; hoy no se necesita cuenta de desarrollador.
7. **Idioma:** nombres de variables/clases/funciones en inglés; comentarios, documentación
   y explicaciones en español.

## 2. Decisiones ya confirmadas

| Tema | Decisión |
|---|---|
| Tecnología | Flutter (Android y Windows; iOS después) |
| Base de datos local | SQLite mediante Drift |
| Respaldos | Servidor Node + SQLite en esta PC, **solo bajo demanda** |
| Sincronización | Ninguna automática; botón manual al cambiar de celular |
| Personas | Una sola persona; sin familias, roles ni perfiles compartidos |
| Región | México / MXN, `dd/mm/aaaa`, quincenas 1 y 2, km/L |
| MCP de apoyo | `context7` activado (documentación de Flutter/Dart); no hay MCP de Dart |
| Editor | Antigravity abierto en la carpeta del proyecto |

## 3. Cosas que aún NO están decididas

Se decidirán en su paso correspondiente, no antes:

- Si el botón de respaldo genera un `.zip` que tú guardas donde quieras (funciona sin internet),
  o lo envía al servidor de esta PC (necesita red), o ambas opciones.
- Cómo se protege el respaldo (contraseña del servidor, PIN local, cifrado del ZIP).
- Estructura exacta de las tablas y sus relaciones.
- Diseño visual de cada pantalla.

## 4. Documentos vivo

Si una decisión cambia, se anota en `docs/BITACORA.md` y en `docs/DECISIONES.md`.
El plan se actualiza en `docs/PLAN.md`. Nunca se "cambia silenciosamente".
