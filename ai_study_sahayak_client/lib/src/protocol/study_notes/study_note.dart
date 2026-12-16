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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// A study note with a doubt or learning point.
abstract class StudyNote
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// The title of the note.
  String title;

  /// The subject of the note.
  String subject;

  /// The doubt or note text.
  String noteText;

  /// When the note was created.
  DateTime createdAt;

  /// Returns a shallow copy of this [StudyNote]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
