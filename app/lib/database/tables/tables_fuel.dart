import 'package:drift/drift.dart';

import 'common_columns.dart';
import 'tables_money.dart';

/// Detalle técnico de una carga de gasolina. El monto vive en `expenses`.
@TableIndex(name: 'fuel_entries_odometer', columns: {#odometerKm})
class FuelEntries extends Table with UuidPrimaryKey, Timestamps {
  // Una sola carga detalla un solo gasto.
  TextColumn get expenseId => text().unique().references(Expenses, #id)();
  TextColumn get station => text().nullable()();
  // 'magna', 'premium' o 'diesel'.
  TextColumn get fuelType => text()();
  // Litros multiplicados por 1000: 40.500 L se guarda como 40500.
  IntColumn get litersMilliliters => integer()();
  IntColumn get pricePerLiterCents => integer()();
  IntColumn get odometerKm => integer()();
  BoolColumn get fullTank => boolean().withDefault(const Constant(false))();
  TextColumn get ticketPhotoPath => text().nullable()();
  TextColumn get tankPhotoPath => text().nullable()();
  TextColumn get notes => text().nullable()();
}
