import 'package:drift/drift.dart';

import 'common_columns.dart';

/// Tarjetas de crédito capturadas por el usuario.
class CreditCards extends Table with UuidPrimaryKey, Timestamps, SoftDeletable {
  TextColumn get name => text()();
  TextColumn get bank => text().nullable()();
  TextColumn get last4 => text().nullable()();
  IntColumn get creditLimitCents => integer().withDefault(const Constant(0))();
  // Adeudo al último corte, capturado manualmente desde el estado de cuenta.
  IntColumn get statementBalanceCents =>
      integer().withDefault(const Constant(0))();
  IntColumn get statementDay => integer().nullable()();
  IntColumn get paymentDay => integer().nullable()();
  RealColumn get interestRate => real().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get notes => text().nullable()();
}

/// Formas de pago: efectivo, débito, transferencia o una tarjeta específica.
class PaymentMethods extends Table
    with UuidPrimaryKey, Timestamps, SoftDeletable {
  TextColumn get name => text()();
  // 'cash', 'debit', 'credit', 'transfer' u 'other'.
  TextColumn get kind => text()();
  // Solo se llena cuando kind = 'credit'.
  TextColumn get creditCardId =>
      text().nullable().references(CreditCards, #id)();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}
