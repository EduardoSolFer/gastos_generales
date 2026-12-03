# Bitácora

Registro cronológico. Si algo cambia, se escribe aquí aunque parezca pequeño.

| Fecha | Entrada |
|---|---|
| 2026-11-28 | Análisis inicial de la petición: gastos, deudas, tarjetas, préstamos, gasolina, login y respaldo. |
| 2026-11-28 | Entorno revisado: Flutter 3.41.6, Dart 3.11.4, Node 22.23.2, Git 2.46.2, Android SDK 35, Antigravity instalado. |
| 2026-11-28 | Confirmado: Flutter y servidor en esta PC (más adelante, solo para respaldo). |
| 2026-11-28 | Confirmado inicialmente "yo + familia"; **corregido después**: todo es individual. La decisión anterior queda anulada. |
| 2026-11-28 | Confirmado: México / MXN y código en inglés con explicaciones en español. |
| 2026-11-28 | **Corrección de alcance:** sin sincronización automática ni diaria; el respaldo es manual y se usa al cambiar de celular. La app funciona sin internet. |
| 2026-11-28 | MCP `context7` activado; no hay MCP de Dart. Antigravity abierto en la carpeta del proyecto. |
| 2026-11-28 | **Paso 1 terminado:** documentos, carpetas base y repo Git inicializado (sin commits). |
| 2026-11-28 | **Nueva regla global:** nunca hacer commit en ningún chat de OpenCode; guardada en `~/.config/opencode/REGLAS_GLOBALES.md` y referenciada en `opencode.json`. |
| 2026-11-28 | Commit del Paso 1 retirado (`git update-ref -d HEAD`); archivos conservados. |
| 2026-11-28 | Diagnosticados los alias SSH: `github-eduardosolfer` → EduardoSolFer (personal); `github-fmb2021` → fmb2021 (empresa). Falta fijar el remote del proyecto a la URL exacta del repo privado. |

| 2026-11-28 | Remote `origin` fijado a la URL personal; verificado con `git ls-remote --get-url origin` → `git@github-eduardosolfer:EduardoSolFer/gastos_generales.git`. Sin push. |
| 2026-11-28 | **Paso 2 terminado:** `flutter create --project-name gastos_generales --org com.eduardosolfer --platforms=android,windows .` generó 50 archivos en `app/`; dependencias resueltas. |

| 2026-11-28 | **Paso 3 terminado:** `flutter run -d windows` compiló en 48.6 s y abrió la ventana; la sesión terminó con `Lost connection to device` al cerrarse el proceso (no fue un error de código). |
| 2026-11-28 | Error del editor al buscar Chrome: se ignora; Antigravity se usa solo como editor y Flutter se ejecuta desde la terminal. |
| 2026-11-28 | Mini-ejercicio: textos de la plantilla cambiados a 'Gastos Generales' e 'Inicio'; comentarios traducidos al español. |

| 2026-11-30 | Plan reordenado: el servidor Node se crea en la Fase 8 (respaldo manual), no al inicio. |
| 2026-11-30 | **Paso 4 terminado:** dependencias agregadas con `flutter pub add` (Drift 2.34.4, drift_flutter 0.3.1, path_provider 2.1.6, intl 0.20.3, uuid 4.6.0; desarrollo: drift_dev 2.34.0 y build_runner 2.15.1). `flutter analyze` sin problemas. |
| 2026-11-30 | Documentación de Drift consultada con el MCP `context7` para confirmar la combinación de paquetes. |

| 2026-11-30 | **Paso 5 terminado:** licencias de Android aceptadas; `flutter doctor` marca el toolchain de Android en verde. Chrome sigue ausente (no usamos Web). Dispositivos detectados: Windows y Edge. |

| 2026-11-30 | **Paso 6 terminado:** modelo escrito en `docs/MODELO_DATOS.md` (tablas, relaciones, reglas y ejemplos). |
| 2026-12-01 | Confirmado por el usuario: modelo aprobado, **un solo vehículo**, **presupuestos por categoría desde el inicio**. Se agregó la tabla `budgets` al modelo. |
| 2026-12-01 | Verificado: ningún archivo del proyecto fue creado en `F:\FMB\GitHub\REP DOMINICANA`; se corrigió una línea `docs` en `.gitignore` que excluía la documentación. |
| 2026-12-02 | Agregada la regla de ubicación: todos los archivos del proyecto se crean en `F:\Documentos\Aplicaciones Moviles\gastos_generales`; única excepción, la regla global de OpenCode. |
| 2026-12-02 | **Paso 7 terminado:** el modelo aprobado se tradujo a 12 tablas de Drift en `app/lib/database/tables/`, agrupadas en cinco archivos, más `AppDatabase` en `database.dart`. |
| 2026-12-02 | Esquema v1: `schemaVersion => 1`, `onCreate` crea todas las tablas, `beforeOpen` activa `PRAGMA foreign_keys = ON`, fechas como texto ISO-8601, IDs UUID y dinero en centavos. |
| 2026-12-02 | `build_runner` generó `database.g.dart`; se corrigió el import de `uuid` en `database.dart` porque el código generado usa `Uuid` en los valores por defecto. `flutter analyze` terminó sin problemas. |
| 2026-12-02 | `dart run drift_dev make-migrations` falló por incompatibilidad entre `drift_dev` 2.34.0 y `drift` 2.34.4. No afecta la app: la creación inicial ya está en `onCreate`; la foto del esquema para pruebas de migración queda pendiente para cuando se alineen las versiones. |

## Próximo paso

Paso 8: implementar las entidades y DAOs con Drift; prueba mínima de insertar y leer.
