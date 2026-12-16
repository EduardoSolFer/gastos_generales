import 'package:drift/drift.dart';

import 'common_columns.dart';
import 'tables_cards_methods.dart';
import 'tables_settings_categories.dart';

/// Dinero que entra.
@TableIndex(name: 'incomes_date', columns: {#date})
class Incomes extends Table with UuidPrimaryKey, Timestamps, SoftDeletable {
  DateTimeColumn get date => dateTime()();
  IntColumn get amountCents => integer()();
  // 'salary', 'biweekly', 'extra' u 'other'.
  TextColumn get type => text()();
  TextColumn get description => text().nullable()();
  TextColumn get categoryId => text().references(Categories, #id)();
  TextColumn get notes => text().nullable()();
}

/// La compra o el gasto. Todo gasto genera al menos una cuota.
@TableIndex(name: 'expenses_purchase_date', columns: {#purchaseDate})
@TableIndex(name: 'expenses_purchase_type', columns: {#purchaseType})
class Expenses extends Table with UuidPrimaryKey, Timestamps, SoftDeletable {
  DateTimeColumn get purchaseDate => dateTime()();
  TextColumn get description => text()();
  IntColumn get totalAmountCents => integer()();
  TextColumn get categoryId => text().references(Categories, #id)();
  TextColumn get paymentMethodId => text().references(PaymentMethods, #id)();
  // 'cash' o 'installments'.
  TextColumn get purchaseType => text().withDefault(const Constant('cash'))();
  IntColumn get installmentsCount => integer().withDefault(const Constant(1))();
  DateTimeColumn get firstPaymentDate => dateTime()();
  TextColumn get notes => text().nullable()();
}

/// Cuotas reales: de aquí leen los reportes de pagos y las tarjetas.
@TableIndex(name: 'installments_due_date_status', columns: {#dueDate, #status})
class ExpenseInstallments extends Table with UuidPrimaryKey, Timestamps {
  TextColumn get expenseId => text().references(Expenses, #id)();
  IntColumn get installmentNumber => integer()();
  IntColumn get amountCents => integer()();
  DateTimeColumn get dueDate => dateTime()();
  DateTimeColumn get paidDate => dateTime().nullable()();
  // 'pending' o 'paid'.
  TextColumn get status => text().withDefault(const Constant('pending'))();
}
