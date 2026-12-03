# Modelo de datos (borrador para revisión)

Este documento es el **plano** de la base de datos. El Paso 7 ya lo tradujo a tablas de Drift.
Si algo no coincide con cómo manejas tu dinero, se corrige aquí antes de cambiar el esquema.

## 1. Principios

1. **Todo local.** La base de datos vive en el dispositivo (SQLite). Sin internet.
2. **Un solo perfil por instalación.** No hay familias ni permisos; `app_settings` guarda tus datos.
3. **IDs de texto (UUID).** Cada fila tiene un identificador único. Al restaurar un respaldo en otro celular, los IDs no chocan.
4. **Dinero en centavos.** `$1,234.50` se guarda como `123450` (entero). Evita errores de decimales.
5. **Fechas completas.** Se guardan como fecha/hora; la interfaz las muestra `dd/mm/aaaa`.
6. **Borrado lógico.** `deleted_at` marca una fila como borrada sin perderla, para poder deshacer y para que un respaldo no "reviva" datos.
7. **Respaldo manual.** No hay tablas de sincronización ni colas automáticas. Se exporta/importa cuando tú lo pides.

## 2. Diagrama general

```mermaid
erDiagram
    CATEGORIES ||--o{ EXPENSES : clasifica
    CATEGORIES ||--o{ INCOMES : clasifica
    CATEGORIES ||--o{ BUDGETS : limita
    PAYMENT_METHODS ||--o{ EXPENSES : paga
    CREDIT_CARDS ||--o{ PAYMENT_METHODS : respalda
    EXPENSES ||--|{ EXPENSE_INSTALLMENTS : genera
    EXPENSES ||--o| FUEL_ENTRIES : detalla
    LOANS ||--|{ LOAN_MOVEMENTS : registra
    PAYMENT_METHODS ||--o{ LOAN_MOVEMENTS : paga
```

Lectura rápida: una **categoría** clasifica muchos gastos e ingresos; un **método de pago** paga muchos gastos; una **tarjeta** respalda métodos de pago; un **gasto** genera una o varias **cuotas**; una carga de **gasolina** detalla un gasto; un **préstamo** tiene varios **movimientos**.

## 3. Tablas

### 3.1 `app_settings` — configuración y seguridad local

Una sola fila (`id = 1`).

| Campo | Tipo | Regla |
|---|---|---|
| `id` | INTEGER | Siempre 1 |
| `profile_name` | TEXT | Tu nombre o alias |
| `email` | TEXT | Opcional; se usará para el respaldo en el servidor |
| `currency` | TEXT | `MXN` |
| `locale` | TEXT | `es_MX` |
| `week_starts_on` | INTEGER | `1` = lunes |
| `pin_hash` | TEXT | PIN local cifrado; nunca se guarda el PIN en claro |
| `biometrics_enabled` | INTEGER | `0` o `1` |
| `device_id` | TEXT | UUID de esta instalación (para saber de qué celular vino un respaldo) |
| `created_at` | DATETIME | Alta |
| `updated_at` | DATETIME | Última modificación |

> El login del servidor (correo/contraseña) se guardará en el servidor cuando llegue la fase de respaldo.
> En el celular solo se guarda el token de sesión, no la contraseña.

### 3.2 `categories` — categorías de gasto e ingreso

| Campo | Tipo | Regla |
|---|---|---|
| `id` | TEXT | UUID |
| `name` | TEXT | Ej. Gasolina, Comida, Sueldo |
| `type` | TEXT | `expense` o `income` |
| `icon` | TEXT | Nombre del icono (opcional) |
| `color` | INTEGER | Color de la etiqueta |
| `is_system` | INTEGER | `1` si vino precargada |
| `sort_order` | INTEGER | Orden en pantalla |
| `created_at` | DATETIME | Alta |
| `updated_at` | DATETIME | Última modificación |
| `deleted_at` | DATETIME | Borrado lógico |

### 3.3 `credit_cards` — tarjetas de crédito

| Campo | Tipo | Regla |
|---|---|---|
| `id` | TEXT | UUID |
| `name` | TEXT | Ej. "BBVA Oro" |
| `bank` | TEXT | Opcional |
| `last4` | TEXT | Últimos 4 dígitos |
| `credit_limit_cents` | INTEGER | Límite de crédito |
| `statement_balance_cents` | INTEGER | Adeudo **al último corte**, capturado por ti |
| `statement_day` | INTEGER | Día de corte (1–31) |
| `payment_day` | INTEGER | Día límite de pago (1–31) |
| `interest_rate` | REAL | Tasa anual, opcional |
| `is_active` | INTEGER | `0` o `1` |
| `notes` | TEXT | Notas |
| `created_at` / `updated_at` / `deleted_at` | DATETIME | Control |

> El **adeudo proyectado** no se guarda: se calcula sumando las cuotas pendientes de los gastos
> pagados con esa tarjeta. Así el dato siempre está al día.

### 3.4 `payment_methods` — cómo se paga

| Campo | Tipo | Regla |
|---|---|---|
| `id` | TEXT | UUID |
| `name` | TEXT | Efectivo, Débito, Transferencia, Tarjeta BBVA… |
| `kind` | TEXT | `cash`, `debit`, `credit`, `transfer`, `other` |
| `credit_card_id` | TEXT | Obligatorio solo si `kind = credit` |
| `is_active` | INTEGER | `0` o `1` |
| `created_at` / `updated_at` / `deleted_at` | DATETIME | Control |

### 3.5 `debts` — deudas que no son tarjeta

| Campo | Tipo | Regla |
|---|---|---|
| `id` | TEXT | UUID |
| `name` | TEXT | Ej. "Préstamo automotriz" |
| `creditor` | TEXT | A quién se le debe |
| `original_amount_cents` | INTEGER | Monto original |
| `current_balance_cents` | INTEGER | Saldo actual |
| `monthly_payment_cents` | INTEGER | Pago mensual, opcional |
| `interest_rate` | REAL | Tasa anual, opcional |
| `start_date` | DATETIME | Inicio |
| `end_date` | DATETIME | Fin previsto, opcional |
| `status` | TEXT | `active` o `paid` |
| `notes` | TEXT | Notas |
| `created_at` / `updated_at` / `deleted_at` | DATETIME | Control |

### 3.6 `incomes` — dinero que entra

| Campo | Tipo | Regla |
|---|---|---|
| `id` | TEXT | UUID |
| `date` | DATETIME | Fecha real del ingreso |
| `amount_cents` | INTEGER | Monto |
| `type` | TEXT | `salary`, `biweekly`, `extra`, `other` |
| `description` | TEXT | Ej. "Quincena 2 de noviembre" |
| `category_id` | TEXT | Debe ser una categoría `income` |
| `notes` | TEXT | Notas |
| `created_at` / `updated_at` / `deleted_at` | DATETIME | Control |

> La quincena **no se guarda**: se calcula con el día de la fecha (1–15 o 16–fin de mes).

### 3.7 `expenses` — la compra o el gasto

| Campo | Tipo | Regla |
|---|---|---|
| `id` | TEXT | UUID |
| `purchase_date` | DATETIME | Fecha de la compra |
| `description` | TEXT | Ej. "Televisor 55\"" |
| `total_amount_cents` | INTEGER | Monto total de la compra |
| `category_id` | TEXT | Categoría `expense` |
| `payment_method_id` | TEXT | Efectivo, débito, tarjeta… |
| `purchase_type` | TEXT | `cash` o `installments` |
| `installments_count` | INTEGER | 1 si es de contado; N si es a meses |
| `first_payment_date` | DATETIME | Primera cuota; si es contado, la fecha de compra |
| `notes` | TEXT | Notas |
| `created_at` / `updated_at` / `deleted_at` | DATETIME | Control |

> Un gasto **nunca** se borra de golpe si tiene cuotas: primero se marca `deleted_at` y sus cuotas se ocultan.

### 3.8 `expense_installments` — las cuotas reales

| Campo | Tipo | Regla |
|---|---|---|
| `id` | TEXT | UUID |
| `expense_id` | TEXT | Gasto al que pertenece |
| `installment_number` | INTEGER | 1, 2, 3… |
| `amount_cents` | INTEGER | Monto de esa cuota |
| `due_date` | DATETIME | Cuándo toca pagarla |
| `paid_date` | DATETIME | Cuándo se pagó (vacío si está pendiente) |
| `status` | TEXT | `pending` o `paid` |
| `created_at` / `updated_at` | DATETIME | Control |

> **Regla clave:** todo gasto genera al menos una cuota. Un gasto de contado genera una cuota
> de monto total, ya pagada. Un gasto a 6 meses genera 6 cuotas pendientes.
> Así los reportes mensuales y la tarjeta siempre leen la misma tabla.

### 3.9 `loans` — préstamos en ambos sentidos

| Campo | Tipo | Regla |
|---|---|---|
| `id` | TEXT | UUID |
| `direction` | TEXT | `borrowed` (yo pedí) o `lent` (yo presté) |
| `counterparty_name` | TEXT | Persona o institución |
| `principal_cents` | INTEGER | Monto acordado |
| `start_date` | DATETIME | Fecha del trato |
| `due_date` | DATETIME | Fecha límite, opcional |
| `interest_rate` | REAL | Interés, opcional |
| `status` | TEXT | `active` o `settled` |
| `notes` | TEXT | Notas |
| `created_at` / `updated_at` / `deleted_at` | DATETIME | Control |

### 3.10 `loan_movements` — el historial del préstamo

| Campo | Tipo | Regla |
|---|---|---|
| `id` | TEXT | UUID |
| `loan_id` | TEXT | Préstamo al que pertenece |
| `kind` | TEXT | `disbursement`, `payment` o `collection` |
| `amount_cents` | INTEGER | Monto (siempre positivo) |
| `date` | DATETIME | Fecha del movimiento |
| `payment_method_id` | TEXT | Opcional |
| `notes` | TEXT | Notas |
| `created_at` / `updated_at` | DATETIME | Control |

**Interpretación por dirección:**

| Dirección | `disbursement` | `payment` | `collection` |
|---|---|---|---|
| `borrowed` (yo pedí) | Recibí el dinero | Yo pago una parte | — |
| `lent` (yo presté) | Entregué el dinero | — | Me devuelven una parte |

Saldo = `principal - suma(payment)` si es `borrowed`; `principal - suma(collection)` si es `lent`.
Cuando llega a cero, el préstamo pasa a `settled`.

> Los movimientos de préstamo **no se registran como gastos normales** para no contarlos dos veces.
> En el flujo de efectivo aparecen como salida (pago o entrega) o entrada (cobro o recepción).

### 3.11 `fuel_entries` — detalle de una carga de gasolina

| Campo | Tipo | Regla |
|---|---|---|
| `id` | TEXT | UUID |
| `expense_id` | TEXT | Gasto relacionado (único) |
| `station` | TEXT | Gasolinera, opcional |
| `fuel_type` | TEXT | `magna`, `premium` o `diesel` |
| `liters_milliliters` | INTEGER | Litros × 1000 (40.500 L = 40500) |
| `price_per_liter_cents` | INTEGER | Precio por litro en centavos |
| `odometer_km` | INTEGER | Kilómetros del tablero al cargar |
| `full_tank` | INTEGER | `1` si quedó tanque lleno |
| `ticket_photo_path` | TEXT | Ruta local de la foto del ticket |
| `tank_photo_path` | TEXT | Ruta local de la foto del tanque |
| `notes` | TEXT | Notas |
| `created_at` / `updated_at` | DATETIME | Control |

> El monto total **no se duplica**: vive en `expenses.total_amount_cents`.
> La gasolina es un gasto de la categoría Gasolina con su método de pago; `fuel_entries` solo agrega el detalle técnico.

### 3.12 `budgets` — límites por categoría

| Campo | Tipo | Regla |
|---|---|---|
| `id` | TEXT | UUID |
| `category_id` | TEXT | Categoría `expense`; vacío significa "todos los gastos" |
| `period` | TEXT | `week`, `month` o `year` |
| `amount_cents` | INTEGER | Límite del periodo |
| `start_date` | DATETIME | Desde cuándo aplica |
| `end_date` | DATETIME | Hasta cuándo aplica; vacío = indefinido |
| `notes` | TEXT | Notas |
| `created_at` / `updated_at` / `deleted_at` | DATETIME | Control |

> Un presupuesto se compara con el **gasto del periodo** (sección 4.1), no con el pago de cuotas.
> Si hay dos presupuestos vigentes para la misma categoría, gana el de `start_date` más reciente.

## 4. Reglas de negocio

### 4.1 Dos formas de ver el mismo gasto

| Vista | Qué suma | Para qué sirve |
|---|---|---|
| **Gasto del periodo** | `expenses.total_amount_cents` por `purchase_date` | "¿Cuánto gasté comprando?" |
| **Pago del periodo** | `expense_installments.amount_cents` por `due_date` | "¿Cuánto me toca pagar?" |

Ejemplo: el 20/11 compras un televisor de $12,000 a 6 meses.
En noviembre verás **$12,000 gastados**; en diciembre verás **$2,000 a pagar**. Las dos cifras son correctas porque responden preguntas distintas.

### 4.2 Tarjetas

- `statement_balance_cents` es lo que tú capturas del estado de cuenta.
- **Adeudo proyectado** = suma de cuotas pendientes de esa tarjeta.
- **Cupo disponible** = `credit_limit_cents - adeudo proyectado`.
- Al marcar una cuota como pagada, el proyectado baja solo.

### 4.3 Quincena, semana, mes y año

- **Quincena 1:** días 1–15. **Quincena 2:** días 16–fin de mes.
- **Semana:** lunes a domingo.
- **Mes y año:** calendario normal.
- Todos los reportes se pueden agrupar por categoría y por método de pago.

### 4.4 Gasolina y rendimiento

Con dos cargas consecutivas **con tanque lleno**:

- `km_recorridos = odometro_actual - odometro_anterior`
- `rendimiento_km_l = km_recorridos / litros_de_la_carga_actual`
- `costo_por_km = monto_total / km_recorridos`
- `autonomia_km = litros * rendimiento`

Si la carga anterior **no** fue tanque lleno, el cálculo se marca como **estimado** y no se usa para el promedio principal. También se valida que el odómetro nunca baje.

### 4.5 Login y respaldo

- **Local:** PIN (guardado como hash) y, si el dispositivo lo permite, huella/rostro.
- **Respaldo:** exporta un `.zip` con la base de datos y las fotos, o lo sube al servidor de la PC cuando exista esa fase.
- **Restauración:** reemplaza los datos locales después de una confirmación; no hay fusión automática.
- No hay sincronización continua ni diaria.

### 4.6 Presupuestos

- Cada presupuesto define un límite por categoría (o global) y periodo: semana, mes o año.
- El progreso se calcula: `gasto del periodo / límite`, con colores (verde/amarillo/rojo).
- Al superar el límite se muestra una alerta, pero **no bloquea** registrar el gasto.
- Los presupuestos no alteran los gastos: solo acompañan los reportes y el dashboard.

## 5. Ejemplos completos

### Compra a meses con tarjeta

> 20/11/2026 — Televisor de $12,000 a 6 meses con tarjeta BBVA. Primera cuota: 10/12/2026.

- `expenses`: total 1,200,000 centavos, tipo `installments`, 6 cuotas.
- `expense_installments`: 6 filas de 200,000 centavos; la primera vence el 10/12.
- Reporte de noviembre: **$12,000** en Hogar (gasto del periodo).
- Reporte de diciembre: **$2,000** a pagar (pago del periodo).
- Tarjeta BBVA: adeudo proyectado **$12,000**, cupo disponible baja.

### Gasolina

> 30/11/2026 — 40.500 L a $24.50 = $992.25. Odómetro 45,230. Tanque lleno. Carga anterior: 44,800, también llena.

- Gasto de $992.25 en categoría Gasolina.
- `fuel_entries`: 40500 ml, odómetro 45230, `full_tank = 1`, fotos guardadas.
- km recorridos = 430; rendimiento = 430 / 40.5 = **10.62 km/L**; costo/km = **$2.31**.

### Préstamo que yo hice

> 01/11/2026 — Presto $5,000 a Juan. Me devuelve $2,000 el 15/11.

- `loans`: dirección `lent`, principal $5,000.
- Movimientos: `disbursement` $5,000 (01/11) y `collection` $2,000 (15/11).
- Saldo por cobrar: **$3,000**.
- Flujo de efectivo: salida de $5,000 y entrada de $2,000; **no** se duplica como gasto.

## 6. Datos iniciales (seed)

**Categorías de gasto:** Gasolina, Comida, Súper, Renta, Servicios, Transporte, Salud, Educación, Ocio, Suscripciones, Hogar, Otros.

**Categorías de ingreso:** Sueldo, Quincena, Extra, Venta, Otros.

**Métodos de pago:** Efectivo, Débito, Transferencia. Las tarjetas de crédito se crean al registrar cada tarjeta.

**Ajustes:** MXN, `es_MX`, semana inicia lunes, quincenas 1–15 y 16–fin.

## 7. Decisiones cerradas

1. **Modelo aprobado** (2026-12-02).
2. **Un solo vehículo** por ahora; si aparece otro, se agrega con una migración.
3. **Presupuestos por categoría desde el inicio**: tabla `budgets` incluida en el modelo.
4. **Implementado en el Paso 7:** las 12 tablas viven en `app/lib/database/tables/` y `AppDatabase` en `app/lib/database/database.dart`; el esquema inicial es la versión 1.

## 8. Pendientes para fases posteriores

- Confirmar si los préstamos necesitan recordatorios de fecha (los abonos parciales ya están cubiertos).
- Definir si el `.zip` de respaldo incluye siempre las fotos o solo la base de datos.
- Definir la interfaz de presupuestos y sus alertas (se implementa con los reportes).
