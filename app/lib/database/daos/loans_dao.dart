import 'package:drift/drift.dart';

import '../database.dart';
import '../tables/tables_loans.dart';

part 'loans_dao.g.dart';

/// DAO (Data Access Object) de préstamos.
/// Aquí centralizamos las consultas/operaciones relacionadas con Loans y
/// LoanPayments, en lugar de esparcir SQL por toda la app.
@DriftAccessor(tables: [Loans, LoanPayments])
class LoansDao extends DatabaseAccessor<AppDatabase> with _$LoansDaoMixin {
  LoansDao(super.db);

  /// Inserta un préstamo y devuelve el id generado (rowid interno no usado;
  /// nuestro id es el UUID que pasamos en el companion).
  Future<void> createLoan(LoansCompanion entry) {
    return into(loans).insert(entry);
  }

  /// Inserta un abono parcial de un préstamo.
  Future<void> addPayment(LoanPaymentsCompanion entry) {
    return into(loanPayments).insert(entry);
  }

  /// Lee todos los préstamos (sin filtrar borrados, por ahora).
  Future<List<Loan>> getAllLoans() {
    return select(loans).get();
  }

  /// Lee un préstamo por su id (o null si no existe).
  Future<Loan?> getLoanById(String id) {
    return (select(loans)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  /// Lee los abonos parciales de un préstamo, ordenados por fecha.
  Future<List<LoanPayment>> getPaymentsForLoan(String loanId) {
    return (select(loanPayments)
          ..where((t) => t.loanId.equals(loanId))
          ..orderBy([(t) => OrderingTerm.asc(t.date)]))
        .get();
  }

  /// Observa (stream) todos los préstamos; se actualiza solo cuando cambian.
  Stream<List<Loan>> watchAllLoans() {
    return select(loans).watch();
  }
}
