// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_base.dart';

// ignore_for_file: type=lint
class $RegistrosTable extends Registros
    with TableInfo<$RegistrosTable, Registro> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RegistrosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _matriculaUsuarioMeta = const VerificationMeta(
    'matriculaUsuario',
  );
  @override
  late final GeneratedColumn<String> matriculaUsuario = GeneratedColumn<String>(
    'matricula_usuario',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataHoraMeta = const VerificationMeta(
    'dataHora',
  );
  @override
  late final GeneratedColumn<DateTime> dataHora = GeneratedColumn<DateTime>(
    'data_hora',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, matriculaUsuario, dataHora, tipo];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'registros';
  @override
  VerificationContext validateIntegrity(
    Insertable<Registro> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('matricula_usuario')) {
      context.handle(
        _matriculaUsuarioMeta,
        matriculaUsuario.isAcceptableOrUnknown(
          data['matricula_usuario']!,
          _matriculaUsuarioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_matriculaUsuarioMeta);
    }
    if (data.containsKey('data_hora')) {
      context.handle(
        _dataHoraMeta,
        dataHora.isAcceptableOrUnknown(data['data_hora']!, _dataHoraMeta),
      );
    } else if (isInserting) {
      context.missing(_dataHoraMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Registro map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Registro(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      matriculaUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}matricula_usuario'],
      )!,
      dataHora: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}data_hora'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
    );
  }

  @override
  $RegistrosTable createAlias(String alias) {
    return $RegistrosTable(attachedDatabase, alias);
  }
}

class Registro extends DataClass implements Insertable<Registro> {
  final int id;
  final String matriculaUsuario;
  final DateTime dataHora;
  final String tipo;
  const Registro({
    required this.id,
    required this.matriculaUsuario,
    required this.dataHora,
    required this.tipo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['matricula_usuario'] = Variable<String>(matriculaUsuario);
    map['data_hora'] = Variable<DateTime>(dataHora);
    map['tipo'] = Variable<String>(tipo);
    return map;
  }

  RegistrosCompanion toCompanion(bool nullToAbsent) {
    return RegistrosCompanion(
      id: Value(id),
      matriculaUsuario: Value(matriculaUsuario),
      dataHora: Value(dataHora),
      tipo: Value(tipo),
    );
  }

  factory Registro.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Registro(
      id: serializer.fromJson<int>(json['id']),
      matriculaUsuario: serializer.fromJson<String>(json['matriculaUsuario']),
      dataHora: serializer.fromJson<DateTime>(json['dataHora']),
      tipo: serializer.fromJson<String>(json['tipo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'matriculaUsuario': serializer.toJson<String>(matriculaUsuario),
      'dataHora': serializer.toJson<DateTime>(dataHora),
      'tipo': serializer.toJson<String>(tipo),
    };
  }

  Registro copyWith({
    int? id,
    String? matriculaUsuario,
    DateTime? dataHora,
    String? tipo,
  }) => Registro(
    id: id ?? this.id,
    matriculaUsuario: matriculaUsuario ?? this.matriculaUsuario,
    dataHora: dataHora ?? this.dataHora,
    tipo: tipo ?? this.tipo,
  );
  Registro copyWithCompanion(RegistrosCompanion data) {
    return Registro(
      id: data.id.present ? data.id.value : this.id,
      matriculaUsuario: data.matriculaUsuario.present
          ? data.matriculaUsuario.value
          : this.matriculaUsuario,
      dataHora: data.dataHora.present ? data.dataHora.value : this.dataHora,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Registro(')
          ..write('id: $id, ')
          ..write('matriculaUsuario: $matriculaUsuario, ')
          ..write('dataHora: $dataHora, ')
          ..write('tipo: $tipo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, matriculaUsuario, dataHora, tipo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Registro &&
          other.id == this.id &&
          other.matriculaUsuario == this.matriculaUsuario &&
          other.dataHora == this.dataHora &&
          other.tipo == this.tipo);
}

class RegistrosCompanion extends UpdateCompanion<Registro> {
  final Value<int> id;
  final Value<String> matriculaUsuario;
  final Value<DateTime> dataHora;
  final Value<String> tipo;
  const RegistrosCompanion({
    this.id = const Value.absent(),
    this.matriculaUsuario = const Value.absent(),
    this.dataHora = const Value.absent(),
    this.tipo = const Value.absent(),
  });
  RegistrosCompanion.insert({
    this.id = const Value.absent(),
    required String matriculaUsuario,
    required DateTime dataHora,
    required String tipo,
  }) : matriculaUsuario = Value(matriculaUsuario),
       dataHora = Value(dataHora),
       tipo = Value(tipo);
  static Insertable<Registro> custom({
    Expression<int>? id,
    Expression<String>? matriculaUsuario,
    Expression<DateTime>? dataHora,
    Expression<String>? tipo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (matriculaUsuario != null) 'matricula_usuario': matriculaUsuario,
      if (dataHora != null) 'data_hora': dataHora,
      if (tipo != null) 'tipo': tipo,
    });
  }

  RegistrosCompanion copyWith({
    Value<int>? id,
    Value<String>? matriculaUsuario,
    Value<DateTime>? dataHora,
    Value<String>? tipo,
  }) {
    return RegistrosCompanion(
      id: id ?? this.id,
      matriculaUsuario: matriculaUsuario ?? this.matriculaUsuario,
      dataHora: dataHora ?? this.dataHora,
      tipo: tipo ?? this.tipo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (matriculaUsuario.present) {
      map['matricula_usuario'] = Variable<String>(matriculaUsuario.value);
    }
    if (dataHora.present) {
      map['data_hora'] = Variable<DateTime>(dataHora.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RegistrosCompanion(')
          ..write('id: $id, ')
          ..write('matriculaUsuario: $matriculaUsuario, ')
          ..write('dataHora: $dataHora, ')
          ..write('tipo: $tipo')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $RegistrosTable registros = $RegistrosTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [registros];
}

typedef $$RegistrosTableCreateCompanionBuilder =
    RegistrosCompanion Function({
      Value<int> id,
      required String matriculaUsuario,
      required DateTime dataHora,
      required String tipo,
    });
typedef $$RegistrosTableUpdateCompanionBuilder =
    RegistrosCompanion Function({
      Value<int> id,
      Value<String> matriculaUsuario,
      Value<DateTime> dataHora,
      Value<String> tipo,
    });

class $$RegistrosTableFilterComposer
    extends Composer<_$AppDatabase, $RegistrosTable> {
  $$RegistrosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get matriculaUsuario => $composableBuilder(
    column: $table.matriculaUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dataHora => $composableBuilder(
    column: $table.dataHora,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RegistrosTableOrderingComposer
    extends Composer<_$AppDatabase, $RegistrosTable> {
  $$RegistrosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get matriculaUsuario => $composableBuilder(
    column: $table.matriculaUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dataHora => $composableBuilder(
    column: $table.dataHora,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RegistrosTableAnnotationComposer
    extends Composer<_$AppDatabase, $RegistrosTable> {
  $$RegistrosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get matriculaUsuario => $composableBuilder(
    column: $table.matriculaUsuario,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dataHora =>
      $composableBuilder(column: $table.dataHora, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);
}

class $$RegistrosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RegistrosTable,
          Registro,
          $$RegistrosTableFilterComposer,
          $$RegistrosTableOrderingComposer,
          $$RegistrosTableAnnotationComposer,
          $$RegistrosTableCreateCompanionBuilder,
          $$RegistrosTableUpdateCompanionBuilder,
          (Registro, BaseReferences<_$AppDatabase, $RegistrosTable, Registro>),
          Registro,
          PrefetchHooks Function()
        > {
  $$RegistrosTableTableManager(_$AppDatabase db, $RegistrosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RegistrosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RegistrosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RegistrosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> matriculaUsuario = const Value.absent(),
                Value<DateTime> dataHora = const Value.absent(),
                Value<String> tipo = const Value.absent(),
              }) => RegistrosCompanion(
                id: id,
                matriculaUsuario: matriculaUsuario,
                dataHora: dataHora,
                tipo: tipo,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String matriculaUsuario,
                required DateTime dataHora,
                required String tipo,
              }) => RegistrosCompanion.insert(
                id: id,
                matriculaUsuario: matriculaUsuario,
                dataHora: dataHora,
                tipo: tipo,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RegistrosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RegistrosTable,
      Registro,
      $$RegistrosTableFilterComposer,
      $$RegistrosTableOrderingComposer,
      $$RegistrosTableAnnotationComposer,
      $$RegistrosTableCreateCompanionBuilder,
      $$RegistrosTableUpdateCompanionBuilder,
      (Registro, BaseReferences<_$AppDatabase, $RegistrosTable, Registro>),
      Registro,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$RegistrosTableTableManager get registros =>
      $$RegistrosTableTableManager(_db, _db.registros);
}
