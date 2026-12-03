# Glosario

Términos que aparecerán en las explicaciones. Se va ampliando en cada paso.

| Término | Significado sencillo | Dónde lo usaremos |
|---|---|---|
| **SQLite** | Una base de datos que es un solo archivo; no necesita servidor. Vive dentro de la app. | Toda la app |
| **Drift** | Librería de Dart que escribe SQL por nosotros y avisa si la tabla cambia. | Base de datos local |
| **Entidad** | Una "fila tipo" de la BD: por ejemplo, un gasto con sus campos. | Modelo de datos |
| **DAO** | Objeto con funciones para insertar, buscar, actualizar y borrar entidades. | Acceso a datos |
| **Migración** | Cambio controlado a la estructura de la BD cuando agregamos columnas o tablas. | Evolución de la app |
| **Llave primaria (PK)** | Identificador único de cada fila. Usaremos UUID (texto largo único). | Todas las tablas |
| **Llave foránea (FK)** | Campo que apunta a otra tabla: un gasto apunta a su categoría. | Relaciones |
| **Índice** | "Índice de un libro" para buscar más rápido en la BD. | Reportes por fecha |
| **Transacción** | Varios cambios que se guardan juntos o no se guardan ninguno. | Cuotas de un gasto |
| **Widget** | Pieza de la interfaz en Flutter; todo es un widget (texto, botón, pantalla). | Interfaz |
| **pubspec.yaml** | Archivo donde se declaran las dependencias (librerías) de la app Flutter. | Paso 2 |
| **Dart** | Lenguaje de programación de Flutter. | Toda la app |
| **Stream** | Flujo de datos que va avisando cuando algo cambia; la pantalla se actualiza sola. | Listas de gastos |
| **JSON** | Formato de texto para intercambiar datos; fácil de leer y de guardar en archivo. | Respaldo |
| **ZIP** | Archivo comprimido que puede contener la BD y las fotos juntos. | Respaldo manual |
| **REST / endpoint** | Forma de hablar con el servidor mediante URL, por ejemplo `/backup/upload`. | Servidor (si se usa) |
| **JWT** | Token que dice "este usuario ya inició sesión" sin guardar la contraseña. | Login del servidor |
| **Hash de contraseña** | Resultado irreversible de la contraseña; nunca se guarda la contraseña original. | Login del servidor |
| **APK** | Archivo instalable de Android. | Publicación |
| **Offline-first** | La app funciona primero sin internet; la red es opcional. | Diseño general |
| **Rendimiento** | En gasolina: kilómetros recorridos entre litros consumidos (km/L). | Gasolina |
| **Dependencia** | Librería externa que la app usa; se declara en `pubspec.yaml`. | Paso 4 |
| **`flutter pub add`** | Comando que agrega una dependencia y elige una versión compatible. | Paso 4 |
| **ORM** | "Mapeador objeto-relacional": convierte clases de Dart en tablas de SQLite. | Drift |
| **Generación de código** | Herramienta que escribe archivos Dart automáticamente a partir de nuestras tablas. | `build_runner` |
| **`dev_dependencies`** | Librerías que se usan solo al programar, no dentro de la app instalada. | `pubspec.yaml` |
| **`^`** | En una versión, significa "desde esta hasta antes de la siguiente mayor". | `pubspec.yaml` |
| **Esquema** | Conjunto de tablas, columnas, llaves e índices que forman la base de datos. | Drift |
| **Tabla** | Conjunto de filas del mismo tipo; por ejemplo, todos los gastos. | Base de datos |
| **Columna** | Cada dato de una tabla; por ejemplo, `amount_cents` o `purchase_date`. | Base de datos |
| **`schemaVersion`** | Número que indica la versión del esquema; sube cuando cambiamos tablas o columnas. | Migraciones |
| **`onCreate`** | Código que se ejecuta al instalar la app por primera vez y crea todas las tablas. | Migraciones |
| **`PRAGMA foreign_keys`** | Instrucción de SQLite que activa la revisión de llaves foráneas. | Integridad |
| **`clientDefault`** | Valor por defecto que Drift calcula desde Dart, por ejemplo un UUID o la fecha actual. | Tablas |
| **`withDefault`** | Valor por defecto fijo que SQLite guarda cuando no se envía ese campo. | Tablas |
| **`@TableIndex`** | Anotación de Drift que crea un índice para acelerar búsquedas por ciertas columnas. | Reportes |
| **`part` / `.g.dart`** | Archivo generado que se une al código fuente; no se edita a mano. | Drift |
| **Borrado lógico** | Marcar una fila como borrada con `deleted_at` sin eliminarla físicamente. | Datos |

> Nota: la palabra "sincronización" en este proyecto significa **respaldo manual bajo demanda**,
> nunca envío automático de datos.
