# Registro de decisiones

Formato corto: **Contexto → Decisión → Alternativas descartadas → Estado**.

## D-01 — Tecnología de la app (2026-11-28)

- **Contexto:** se necesita una app instalable en varios celulares y también en esta PC.
- **Decisión:** Flutter, con un solo código para Android y Windows (iOS después).
- **Alternativas:** React Native/Expo (más dependencias nativas), PWA (sin Chrome aquí y con acceso limitado a fotos).
- **Estado:** aceptada por el usuario.

## D-02 — Base de datos local (2026-11-28)

- **Contexto:** todo debe funcionar sin internet.
- **Decisión:** SQLite usando Drift (tipado, migraciones y soporte en Windows).
- **Alternativas:** `sqflite` (más simple, pero pensado sobre todo para móvil), Hive (no es SQLite).
- **Estado:** confirmada en el Paso 7 al crear el esquema v1 con Drift.

## D-03 — Respaldos y "sincronización" (2026-11-28, corregida)

- **Contexto:** inicialmente se habló de sincronizar con la nube; el usuario aclaró que nadie
  monitoriza a nadie y que solo quiere un respaldo al cambiar de celular, cuando él lo decida.
- **Decisión:** **sin sincronización automática**. Botón manual de respaldo; la PC actúa como
  punto de guardado si se decide usarla. La app sigue siendo 100% local.
- **Alternativas descartadas:** sincronización continua, sincronización diaria, perfiles compartidos.
- **Estado:** aceptada por el usuario. Queda por decidir el formato exacto del respaldo.

## D-04 — Usuarios (2026-11-28, corregida)

- **Contexto:** se preguntó si sería uso familiar; la respuesta original fue "yo + familia",
  luego se aclaró que todo es individual.
- **Decisión:** una sola persona por cuenta. No se implementan familias, roles ni permisos.
- **Estado:** aceptada por el usuario. La decisión anterior queda anulada.

## D-05 — Región (2026-11-28)

- **Contexto:** se mencionó "quincena", moneda y rendimiento de gasolina.
- **Decisión:** México / MXN, `dd/mm/aaaa`, quincenas 1 (1–15) y 2 (16–fin), km/L.
- **Estado:** aceptada por el usuario.

## D-06 — Idioma del código (2026-11-28)

- **Contexto:** el usuario quiere entender el proyecto.
- **Decisión:** identificadores en inglés (convención Dart/Node); explicaciones y comentarios en español.
- **Estado:** aceptada por el usuario.

## D-07 — MCP de apoyo (2026-11-28)

- **Contexto:** el usuario recordaba un MCP de contexto/Dart.
- **Decisión:** usar `context7` (estaba desactivado y se activó en la configuración de OpenCode).
  No existe un MCP específico de Dart en este entorno.
- **Estado:** activado; sus herramientas pueden requerir reiniciar la sesión para aparecer.

## D-08 — Editor (2026-11-28)

- **Contexto:** el usuario pidió abrir Antigravity.
- **Decisión:** trabajar con el proyecto abierto en Antigravity en la ruta acordada.
- **Estado:** hecho.

## D-09 — Commits (2026-11-28)

- **Contexto:** el asistente hizo un commit en el Paso 1; el usuario aclaró que no quiere commits.
- **Decisión:** **nunca ejecutar `git commit`**, en este ni en ningún chat de OpenCode. Se guardó como regla global en `~/.config/opencode/REGLAS_GLOBALES.md` y se referenció desde `opencode.json`. El commit existente se retiró.
- **Alternativas:** commits automáticos por paso (descartada).
- **Estado:** aceptada por el usuario.

## D-10 — Remote de publicación (2026-11-28)

- **Contexto:** al publicar la rama se iba a `fmb2021` (repo de la empresa), pero este proyecto es personal.
- **Decisión:** el remote debe apuntar a la cuenta personal `EduardoSolFer`. Hay una regla global `url.git@github-eduardosolfer:.insteadOf https://github.com/` que ya fuerza la llave personal; el alias SSH `github-eduardosolfer` autentica como EduardoSolFer.
- **Acción:** `git remote add origin https://github.com/EduardoSolFer/gastos_generales.git`. Efecto real verificado: `git@github-eduardosolfer:EduardoSolFer/gastos_generales.git`.
- **Estado:** resuelto. Sin push.

## D-11 — Dependencias base de Flutter (2026-11-30)

- **Contexto:** se necesita SQLite multiplataforma, formato MX e identificadores únicos.
- **Decisión:** `drift`, `drift_flutter`, `path_provider`, `intl`, `uuid`; como desarrollo `drift_dev` y `build_runner`. Se agregaron con `flutter pub add` (Drift 2.34.4, drift_flutter 0.3.1, path_provider 2.1.6, intl 0.20.3, uuid 4.6.0, drift_dev 2.34.0, build_runner 2.15.1).
- **Alternativas descartadas:** `sqflite` (sin soporte Windows directo), versiones escritas a mano en el YAML.
- **Fuente:** documentación oficial de Drift consultada mediante `context7`.
- **Estado:** aplicado; `flutter analyze` sin problemas.

## D-12 — Modelo de datos y presupuestos (2026-12-02)

- **Contexto:** se presentó el modelo en `docs/MODELO_DATOS.md` para aprobación.
- **Decisión:** aprobado; un solo vehículo (se agregaría con migración si hace falta otro) y tabla `budgets` incluida desde el inicio.
- **Alternativas descartadas:** varios vehículos al inicio, dejar presupuestos para una fase posterior.
- **Estado:** aprobado por el usuario.

## D-13 — Ubicación de archivos (2026-12-02)

- **Contexto:** el usuario pidió que todo archivo quede en la carpeta del proyecto y no en `F:\FMB\GitHub\REP DOMINICANA` (ruta de la empresa).
- **Decisión:** todos los archivos de código, documentos y datos se crean en `F:\Documentos\Aplicaciones Moviles\gastos_generales`. Única excepción: `~/.config/opencode/REGLAS_GLOBALES.md` y su referencia en `opencode.json`, necesarias para que la regla de "no commits" aplique a todos los chats.
- **Estado:** verificado; no hay archivos del proyecto en la ruta de la empresa.

## D-14 — Esquema inicial de Drift (2026-12-02)

- **Contexto:** el modelo de `docs/MODELO_DATOS.md` ya estaba aprobado y había que convertirlo en tablas reales.
- **Decisión:** crear el esquema v1 con `schemaVersion => 1`, `onCreate` que ejecuta `createAll()`, `PRAGMA foreign_keys = ON` en `beforeOpen`, fechas guardadas como texto ISO-8601, IDs UUID de texto y dinero en centavos. Las tablas se separaron en cinco archivos dentro de `app/lib/database/tables/`.
- **Alternativas descartadas:** escribir el SQL a mano (más errores y sin tipos de Dart), usar IDs numéricos (más difíciles de fusionar en un respaldo), generar un solo archivo con todas las tablas (más difícil de mantener).
- **Herramienta:** `build_runner` genera `database.g.dart`. `make-migrations` no se pudo usar porque `drift_dev` 2.34.0 y `drift` 2.34.4 no son compatibles en esa utilidad; no bloquea la app y se retomará cuando las versiones coincidan.
- **Estado:** aplicado; `flutter analyze` sin problemas.
