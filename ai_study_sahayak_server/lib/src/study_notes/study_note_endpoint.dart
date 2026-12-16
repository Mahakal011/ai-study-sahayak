import '../generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

/// Endpoint for managing study notes and providing daily study tricks.
class StudyNoteEndpoint extends Endpoint {
  /// A list of study tricks that change daily.
  static const List<String> _studyTricks = [
    'Revise concepts in 24 hours for better retention!',
    'Use the Pomodoro technique: 25 minutes study, 5 minutes break.',
    'Write notes by hand for 25% better memory recall.',
    'Teach the concept to someone else to test your understanding.',
    'Group related topics together using mind maps.',
    'Practice previous year question papers regularly.',
    'Take breaks between subjects to keep your mind fresh.',
  ];

  /// Add a new study note to the database.
  Future<StudyNote> addNote(
    Session session,
    String title,
    String subject,
    String noteText,
  ) async {
    // Trim and validate inputs
    final trimmedTitle = title.trim();
    final trimmedSubject = subject.trim();
    final trimmedNoteText = noteText.trim();

    if (trimmedTitle.isEmpty || trimmedSubject.isEmpty || trimmedNoteText.isEmpty) {
      throw ArgumentError('Title, subject, and note text cannot be empty');
    }

    // Create and save the note
    final note = StudyNote(
      title: trimmedTitle,
      subject: trimmedSubject,
      noteText: trimmedNoteText,
      createdAt: DateTime.now(),
    );

    await session.db.insertRow(note);
    return note;
  }

  /// Get all study notes, newest first.
  Future<List<StudyNote>> listNotes(Session session) async {
    final notes = await StudyNote.db.find(
      session,
      orderBy: (n) => n.createdAt,
    );
    return notes.reversed.toList();
  }

  /// Search for study notes by query (title, subject, or note text).
  /// An empty query returns all notes.
  Future<List<StudyNote>> searchNotes(Session session, String query) async {
    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty) {
      return await listNotes(session);
    }

    final lowerQuery = trimmedQuery.toLowerCase();
    final allNotes = await StudyNote.db.find(
      session,
      orderBy: (n) => n.createdAt,
    );

    final filtered = allNotes.where((note) {
      return note.title.toLowerCase().contains(lowerQuery) ||
          note.subject.toLowerCase().contains(lowerQuery) ||
          note.noteText.toLowerCase().contains(lowerQuery);
    }).toList();
    
    return filtered.reversed.toList();
  }

  /// Return a daily study trick based on the current date.
  Future<String> dailyTrick(Session session) async {
    final now = DateTime.now();
    final dayOfYear = int.parse(now.difference(DateTime(now.year)).inDays.toString());
    final index = dayOfYear % _studyTricks.length;
    return _studyTricks[index];
  }
}
