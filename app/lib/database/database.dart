import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import 'tables/tables_cards_methods.dart';
import 'tables/tables_fuel.dart';
import 'tables/tables_loans.dart';
import 'tables/tables_money.dart';
import 'tables/tables_settings_categories.dart';
import 'daos/loans_dao.dart';

part 'database.g.dart';

/// Base de datos local de la app. Todas las tablas se agrupan aquí.
/// El constructor opcional permite usar otra conexión en las pruebas.
@DriftDatabase(
  tables: [
    AppSettings,
    Categories,
    Budgets,
    CreditCards,
    PaymentMethods,
    Debts,
    Incomes,
    Expenses,
    ExpenseInstallments,
    Loans,
    LoanPayments,
    FuelEntries,
  ],
  daos: [LoansDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  // Versión 1 del esquema. Al cambiar tablas o columnas se incrementará y
  // se escribirá una migración.
  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      // Primera instalación: no hay base previa, se crean todas las tablas.
      await migrator.createAll();
    },
    beforeOpen: (details) async {
      // SQLite no activa las llaves foráneas por defecto.
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  /// Abre el archivo SQLite en la carpeta de soporte de la aplicación.
  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'gastos_generales',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  }
}
