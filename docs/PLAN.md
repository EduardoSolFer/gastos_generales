# Plan de trabajo (vivo)

**Git:** se usa solo para ver diferencias. No se hacen commits; el usuario controla el historial y la publicación.

Los pasos son **orientativos**: la aprobación de cada paso puede cambiar el siguiente.
Lo importante es el orden: entender antes de escribir, y escribir antes de probar.

## Fase 0 — Cimientos ✅

- [x] Paso 1: Git, acuerdos, plan, glosario, decisiones, bitácora y carpetas vacías.

## Fase 1 — Herramientas y esqueleto

- [x] Paso 2: crear el proyecto Flutter con `flutter create` y entender **cada archivo generado**.
- [x] Paso 3: ejecutar la app en Windows y ver la pantalla inicial.
- [x] Paso 4: dependencias y `pubspec.yaml`: Drift, drift_flutter, path_provider, intl, uuid y generadores de código.
- [x] Paso 5: aceptar licencias de Android y comprobar dispositivos (`flutter doctor`).

## Fase 2 — Modelo de datos

- [x] Paso 6: dibujar el diagrama de entidades en papel/Markdown y explicar las relaciones (incluye presupuestos).
- [x] Paso 7: definir el esquema SQLite (tablas, llaves, índices) y la primera migración.
- [ ] Paso 8: implementar las entidades y DAOs con Drift; prueba mínima de insertar y leer.

## Fase 3 — Entrada, navegación y ajustes

- [ ] Paso 9: menú/navegación de la app.
- [ ] Paso 10: login local (cuenta en el dispositivo) y pantalla de ajustes MXN.
- [ ] Paso 11: temas, formato de moneda y de fechas.

## Fase 4 — Dinero que entra y sale

- [ ] Paso 12: ingresos y quincenas.
- [ ] Paso 13: categorías y métodos de pago.
- [ ] Paso 14: gastos de contado.
- [ ] Paso 15: gastos a meses y suscripciones (tabla de cuotas).

## Fase 5 — Deudas

- [ ] Paso 16: tarjetas de crédito (límite, adeudo, corte, pago).
- [ ] Paso 17: otras deudas.
- [ ] Paso 18: préstamos: yo pido / yo presto, con fechas de pago y cobro.

## Fase 6 — Reportes

- [ ] Paso 19: vistas semana / mes / año.
- [ ] Paso 20: dashboard de quincena y próximos pagos.
- [ ] Paso 20b: presupuestos por categoría y alertas (tabla `budgets`).

## Fase 7 — Gasolina

- [ ] Paso 21: captura de carga y odómetro.
- [ ] Paso 22: fotos del ticket y del tanque (cámara/galería + permisos).
- [ ] Paso 23: cálculo de rendimiento (km/L, costo por km, autonomía) y alertas.

## Fase 8 — Respaldo manual

- [ ] Paso 24: decidir el formato exacto del respaldo (ver `docs/ACUERDO.md`, sección 3).
- [ ] Paso 25: exportar desde la app.
- [ ] Paso 26: importar en un celular nuevo.
- [ ] Paso 27: crear el servidor Node en la PC y login para subir/descargar, si se decide usarlo (movido aquí desde la Fase 1).

## Fase 9 — Cierre y publicación

- [ ] Paso 28: pruebas y corrección de errores.
- [ ] Paso 29: compilar APK e instalador de Windows.
- [ ] Paso 30: publicar (decisión conjunta).

## Pendiente de decidir (no se toca hasta su paso)

- Respaldos: ZIP local, servidor, o ambos.
- Protección del respaldo y del login.
- Diseño de pantallas y librería de gráficas.
- Publicación: sideload, Play Store, tienda de Windows o solo instalador local.
