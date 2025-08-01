import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'data_base.g.dart';

class Registros extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get matriculaUsuario => text()();
  DateTimeColumn get dataHora => dateTime()();
  TextColumn get tipo => text()();
}

@DriftDatabase(tables: [Registros])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<List<Registro>> getRegistrosDoUsuario(String matricula) {
    return (select(registros)..where((tbl) => tbl.matriculaUsuario.equals(matricula))).get();
  }

  Future<int> adicionarRegistro(RegistrosCompanion registro) {
    return into(registros).insert(registro);
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}

