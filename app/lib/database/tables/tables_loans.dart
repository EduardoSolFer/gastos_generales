import 'package:drift/drift.dart';

import 'common_columns.dart';

/// Deudas que no son tarjeta de crédito (por ejemplo, un crédito automotriz).
@TableIndex(name: 'debts_status', columns: {#status})
class Debts extends Table with UuidPrimaryKey, Timestamps, SoftDeletable {
  TextColumn get name => text()();
  TextColumn get creditor => text().nullable()();
  IntColumn get originalAmountCents => integer()();
  IntColumn get currentBalanceCents => integer()();
  IntColumn get monthlyPaymentCents => integer().nullable()();
  RealColumn get interestRate => real().nullable()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  // 'active' o 'paid'.
  TextColumn get status => text().withDefault(const Constant('active'))();
  TextColumn get notes => text().nullable()();
}

/// Préstamos en ambos sentidos: yo presto (lent) o me prestan (borrowed).
@TableIndex(name: 'loans_status_direction', columns: {#status, #direction})
class Loans extends Table with UuidPrimaryKey, Timestamps, SoftDeletable {
  // 'lent' = yo presté / 'borrowed' = me prestaron.
  TextColumn get direction => text()();
  // Nombre de la persona o institución involucrada.
  TextColumn get counterpartyName => text()();
  // Monto total del préstamo (en centavos).
  IntColumn get amountCents => integer()();
  // Fecha en que se realizó el préstamo (envío o recepción, según direction).
  DateTimeColumn get loanDate => dateTime()();
  // Fecha en que se liquidó por completo. Vacía mientras siga activo.
  DateTimeColumn get settlementDate => dateTime().nullable()();
  // 'active' o 'settled'.
  TextColumn get status => text().withDefault(const Constant('active'))();
  TextColumn get notes => text().nullable()();
}

/// Abonos parciales de un préstamo. Cada fila es un pago parcial con su fecha.
@TableIndex(name: 'loan_payments_loan_date', columns: {#loanId, #date})
class LoanPayments extends Table with UuidPrimaryKey, Timestamps {
  TextColumn get loanId => text().references(Loans, #id)();
  // Monto del abono (siempre positivo, en centavos).
  IntColumn get amountCents => integer()();
  // Fecha del abono parcial.
  DateTimeColumn get date => dateTime()();
  TextColumn get notes => text().nullable()();
}