/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

/// A study note with a doubt or learning point.
abstract class StudyNote
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  StudyNote._({
    this.id,
    required this.title,
    required this.subject,
    required this.noteText,
    required this.createdAt,
  });

  factory StudyNote({
    int? id,
    required String title,
    required String subject,
    required String noteText,
    required DateTime createdAt,
  }) = _StudyNoteImpl;

  factory StudyNote.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudyNote(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      subject: jsonSerialization['subject'] as String,
      noteText: jsonSerialization['noteText'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = StudyNoteTable();

  static const db = StudyNoteRepository._();

  @override
  int? id;

  /// The title of the note.
  String title;

  /// The subject of the note.
  String subject;

  /// The doubt or note text.
  String noteText;

  /// When the note was created.
  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StudyNote]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StudyNote copyWith({
    int? id,
    String? title,
    String? subject,
    String? noteText,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudyNote',
      if (id != null) 'id': id,
      'title': title,
      'subject': subject,
      'noteText': noteText,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudyNote',
      if (id != null) 'id': id,
      'title': title,
      'subject': subject,
      'noteText': noteText,
      'createdAt': createdAt.toJson(),
    };
  }

  static StudyNoteInclude include() {
    return StudyNoteInclude._();
  }

  static StudyNoteIncludeList includeList({
    _is.WhereExpressionBuilder<StudyNoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyNoteTable>? orderBy,
    _is.OrderByListBuilder<StudyNoteTable>? orderByList,
    StudyNoteInclude? include,
  }) {
    return StudyNoteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudyNote.t),
      orderByList: orderByList?.call(StudyNote.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudyNoteImpl extends StudyNote {
  _StudyNoteImpl({
    int? id,
    required String title,
    required String subject,
    required String noteText,
    required DateTime createdAt,
  }) : super._(
         id: id,
         title: title,
         subject: subject,
         noteText: noteText,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StudyNote]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StudyNote copyWith({
    Object? id = _Undefined,
    String? title,
    String? subject,
    String? noteText,
    DateTime? createdAt,
  }) {
    return StudyNote(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      subject: subject ?? this.subject,
      noteText: noteText ?? this.noteText,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StudyNoteUpdateTable extends _is.UpdateTable<StudyNoteTable> {
  StudyNoteUpdateTable(super.table);

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> subject(String value) => _is.ColumnValue(
    table.subject,
    value,
  );

  _is.ColumnValue<String, String> noteText(String value) => _is.ColumnValue(
    table.noteText,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class StudyNoteTable extends _is.Table<int?> {
  StudyNoteTable({super.tableRelation}) : super(tableName: 'study_note') {
    updateTable = StudyNoteUpdateTable(this);
    title = _is.ColumnString(
      'title',
      this,
    );
    subject = _is.ColumnString(
      'subject',
      this,
    );
    noteText = _is.ColumnString(
      'noteText',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final StudyNoteUpdateTable updateTable;

  /// The title of the note.
  late final _is.ColumnString title;

  /// The subject of the note.
  late final _is.ColumnString subject;

  /// The doubt or note text.
  late final _is.ColumnString noteText;

  /// When the note was created.
  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    title,
    subject,
    noteText,
    createdAt,
  ];
}

class StudyNoteInclude extends _is.IncludeObject {
  StudyNoteInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => StudyNote.t;
}

class StudyNoteIncludeList extends _is.IncludeList {
  StudyNoteIncludeList._({
    _is.WhereExpressionBuilder<StudyNoteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StudyNote.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StudyNote.t;
}

class StudyNoteRepository {
  const StudyNoteRepository._();

  /// Returns a list of [StudyNote]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<StudyNote>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyNoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyNoteTable>? orderBy,
    _is.OrderByListBuilder<StudyNoteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StudyNote>(
      where: where?.call(StudyNote.t),
      orderBy: orderBy?.call(StudyNote.t),
      orderByList: orderByList?.call(StudyNote.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StudyNote]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `StudyNote.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<StudyNote>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyNoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyNoteTable>? orderBy,
    _is.OrderByListBuilder<StudyNoteTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StudyNote>(
      where: where?.call(StudyNote.t),
      orderBy: orderBy?.call(StudyNote.t),
      orderByList: orderByList?.call(StudyNote.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StudyNote] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<StudyNote?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyNoteTable>? where,
    int? offset,
    _is.OrderByBuilder<StudyNoteTable>? orderBy,
    _is.OrderByListBuilder<StudyNoteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StudyNote>(
      where: where?.call(StudyNote.t),
      orderBy: orderBy?.call(StudyNote.t),
      orderByList: orderByList?.call(StudyNote.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StudyNote] by its [id] or null if no such row exists.
  Future<StudyNote?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StudyNote>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StudyNote]s in the list and returns the inserted rows.
  ///
  /// The returned [StudyNote]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyNote>> insert(
    _is.DatabaseSession session,
    List<StudyNote> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StudyNote>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StudyNote] and returns the inserted row.
  ///
  /// The returned [StudyNote] will have its `id` field set.
  Future<StudyNote> insertRow(
    _is.DatabaseSession session,
    StudyNote row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StudyNote>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StudyNote]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [StudyNote]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyNote>> upsert(
    _is.DatabaseSession session,
    List<StudyNote> rows, {
    required _is.ColumnSelections<StudyNoteTable> conflictColumns,
    _is.ColumnSelections<StudyNoteTable>? updateColumns,
    _is.WhereExpressionBuilder<StudyNoteTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StudyNote>(
      rows,
      conflictColumns: conflictColumns(StudyNote.t),
      updateColumns: updateColumns?.call(StudyNote.t),
      updateWhere: updateWhere?.call(StudyNote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StudyNote] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [StudyNote] will have its `id` field set.
  Future<StudyNote?> upsertRow(
    _is.DatabaseSession session,
    StudyNote row, {
    required _is.ColumnSelections<StudyNoteTable> conflictColumns,
    _is.ColumnSelections<StudyNoteTable>? updateColumns,
    _is.WhereExpressionBuilder<StudyNoteTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StudyNote>(
      row,
      conflictColumns: conflictColumns(StudyNote.t),
      updateColumns: updateColumns?.call(StudyNote.t),
      updateWhere: updateWhere?.call(StudyNote.t),
      transaction: transaction,
    );
  }

  /// Updates all [StudyNote]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyNote>> update(
    _is.DatabaseSession session,
    List<StudyNote> rows, {
    _is.ColumnSelections<StudyNoteTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StudyNote>(
      rows,
      columns: columns?.call(StudyNote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StudyNote]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StudyNote> updateRow(
    _is.DatabaseSession session,
    StudyNote row, {
    _is.ColumnSelections<StudyNoteTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StudyNote>(
      row,
      columns: columns?.call(StudyNote.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StudyNote] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StudyNote?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StudyNoteUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StudyNote>(
      id,
      columnValues: columnValues(StudyNote.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StudyNote]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyNote>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StudyNoteUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<StudyNoteTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyNoteTable>? orderBy,
    _is.OrderByListBuilder<StudyNoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StudyNote>(
      columnValues: columnValues(StudyNote.t.updateTable),
      where: where(StudyNote.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudyNote.t),
      orderByList: orderByList?.call(StudyNote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StudyNote]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyNote>> delete(
    _is.DatabaseSession session,
    List<StudyNote> rows, {
    _is.OrderByBuilder<StudyNoteTable>? orderBy,
    _is.OrderByListBuilder<StudyNoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StudyNote>(
      rows,
      orderBy: orderBy?.call(StudyNote.t),
      orderByList: orderByList?.call(StudyNote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StudyNote].
  Future<StudyNote> deleteRow(
    _is.DatabaseSession session,
    StudyNote row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StudyNote>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyNote>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudyNoteTable> where,
    _is.OrderByBuilder<StudyNoteTable>? orderBy,
    _is.OrderByListBuilder<StudyNoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StudyNote>(
      where: where(StudyNote.t),
      orderBy: orderBy?.call(StudyNote.t),
      orderByList: orderByList?.call(StudyNote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyNoteTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StudyNote>(
      where: where?.call(StudyNote.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StudyNote] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudyNoteTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StudyNote>(
      where: where(StudyNote.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
