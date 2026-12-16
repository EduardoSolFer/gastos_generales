import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

// Nota: estos mixins se comparten entre todas las tablas. Drift los lee al
// generar el código, por eso no necesitan un archivo 'part' propio.

/// Llave primaria de texto con UUID: permite restaurar un respaldo en otro
/// dispositivo sin que los identificadores choquen con los existentes.
mixin UuidPrimaryKey on Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Fechas de alta y de última modificación.
/// Se llenan desde Dart para que cambiar el valor por defecto no exija una
/// migración de la base de datos.
mixin Timestamps on Table {
  DateTimeColumn get createdAt =>
      dateTime().clientDefault(() => DateTime.now())();

  DateTimeColumn get updatedAt =>
      dateTime().clientDefault(() => DateTime.now())();
}

/// Borrado lógico: la fila se conserva y se marca con la fecha en que se ocultó.
mixin SoftDeletable on Table {
  DateTimeColumn get deletedAt => dateTime().nullable()();
}
