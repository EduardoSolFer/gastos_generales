import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import 'common_columns.dart';

/// Una sola fila: la configuración personal de esta instalación.
class AppSettings extends Table {
  // Siempre debe ser 1; la app solo insertará esta fila.
  IntColumn get id => integer().withDefault(const Constant(1))();

  @override
  Set<Column<Object>> get primaryKey => {id};

  TextColumn get profileName => text().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get currency => text().withDefault(const Constant('MXN'))();
  TextColumn get locale => text().withDefault(const Constant('es_MX'))();
  IntColumn get weekStartsOn => integer().withDefault(const Constant(1))();
  TextColumn get pinHash => text().nullable()();
  BoolColumn get biometricsEnabled =>
      boolean().withDefault(const Constant(false))();
  TextColumn get deviceId => text().clientDefault(() => const Uuid().v4())();
  DateTimeColumn get createdAt =>
      dateTime().clientDefault(() => DateTime.now())();
  DateTimeColumn get updatedAt =>
      dateTime().clientDefault(() => DateTime.now())();
}

/// Categorías de gasto y de ingreso.
@TableIndex(name: 'categories_type', columns: {#type})
class Categories extends Table with UuidPrimaryKey, Timestamps, SoftDeletable {
  TextColumn get name => text()();
  // 'expense' o 'income'.
  TextColumn get type => text()();
  TextColumn get icon => text().nullable()();
  IntColumn get color => integer().nullable()();
  BoolColumn get isSystem => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

/// Límites por categoría (o globales) y periodo.
@TableIndex(name: 'budgets_category_period', columns: {#categoryId, #period})
class Budgets extends Table with UuidPrimaryKey, Timestamps, SoftDeletable {
  // Vacío significa que aplica a todos los gastos.
  TextColumn get categoryId => text().nullable().references(Categories, #id)();
  // 'week', 'month' o 'year'.
  TextColumn get period => text()();
  IntColumn get amountCents => integer()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
}
