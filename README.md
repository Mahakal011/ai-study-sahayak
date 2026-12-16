# AI Study Sahayak

A simple, modern study companion app built with Flutter and Serverpod to help students manage their doubts, notes, and learn daily study tips.

## Problem Statement

Students often struggle to organize their doubts and learning notes across multiple subjects. They need a quick, easy-to-use way to save their questions, search through them, and get daily learning tips to improve their study habits.

## Features

- **Daily Study Trick**: Get a fresh study/exam tip every day that changes based on the date, covering topics like retention, the Pomodoro technique, mind mapping, and more.
- **Add Study Notes**: Quickly save your doubts and learning points with a title, subject, and detailed note text.
- **Search & Organize**: Search across all your notes by subject or keyword with case-insensitive matching.
- **Easy Access**: All notes are displayed with the most recent first, with friendly date labels (Aaj, Kal, etc.).
- **Error Handling**: Graceful error messages and retry options if the server is unreachable.

## Tech Stack

- **Frontend**: Flutter (Dart)
- **Backend**: Serverpod (Dart)
- **Database**: PostgreSQL
- **Cache**: Redis
- **Deployment**: Serverpod Cloud

## Project Structure

```
ai_study_sahayak/
├── ai_study_sahayak_server/      # Serverpod server
│   └── lib/src/study_notes/
│       ├── study_note.spy.yaml   # StudyNote model definition
│       └── study_note_endpoint.dart  # API endpoints
├── ai_study_sahayak_client/       # Generated client library
├── ai_study_sahayak_flutter/      # Flutter mobile/web app
│   └── lib/screens/
│       └── study_home_screen.dart # Main app UI
└── pubspec.yaml                    # Workspace configuration
```

## How It Works

### Backend Endpoints (study_note)

1. **addNote(title, subject, noteText)**: Creates a new study note with validation and server-side timestamp
2. **listNotes()**: Returns all saved notes, newest first
3. **searchNotes(query)**: Searches notes by title, subject, or content (case-insensitive)
4. **dailyTrick()**: Returns a daily study tip from a built-in list of 7+ tricks, based on the current date

### Frontend

- **Daily Trick Card**: Displays the daily study tip at the top of the home screen
- **Search Bar**: Real-time search across all notes
- **Notes List**: Scrollable list showing title, subject, text, and date
- **Add Note Dialog**: Form to create new notes with validation
- **Empty State**: Friendly message when no notes exist
- **Error Handling**: Toast notifications and retry buttons for network errors

## Installation & Setup

### Prerequisites
- Flutter 3.44.4+
- Dart 3.12.2+
- PostgreSQL (for local development)
- Serverpod CLI

### Local Development

1. Clone the repository and navigate to the project root:
   ```bash
   cd ai_study_sahayak
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Start the Serverpod server:
   ```bash
   cd ai_study_sahayak_server
   serverpod start
   ```

4. In another terminal, run the Flutter app:
   ```bash
   cd ai_study_sahayak_flutter
   flutter run
   ```

## Database Schema

**Table: study_note**
| Column | Type | Description |
|--------|------|-------------|
| id | INT (PK) | Primary key |
| title | VARCHAR | Note title |
| subject | VARCHAR | Subject name |
| noteText | TEXT | The doubt or note content |
| createdAt | TIMESTAMP | Creation timestamp (server-set) |

## Deployment

This app is deployed and running live at:  
**https://ai-study-sahayak.serverpod.space/**

### To Deploy Your Own

1. Set up a Serverpod Cloud account
2. Configure `scloud.yaml` with your cloud credentials
3. Run:
   ```bash
   cd ai_study_sahayak_server
   serverpod cloud deploy
   ```

## API Usage Examples

### Add a Note
```dart
final note = await client.studyNote.addNote(
  'Quadratic Formula',
  'Math',
  'How to derive the quadratic formula?'
);
```

### Get All Notes
```dart
final notes = await client.studyNote.listNotes();
```

### Search Notes
```dart
final results = await client.studyNote.searchNotes('integration');
```

### Get Daily Trick
```dart
final trick = await client.studyNote.dailyTrick();
```

## Features Not Included (By Design)

- User authentication/login
- Note editing or deletion
- Sharing/collaboration
- Notifications
- Settings or customization

This keeps the app simple, focused, and easy to understand as a learning project.

## Future Enhancements

- User accounts and cloud sync
- Note categories and tags
- Study streak tracking
- Voice-to-text note creation
- Reminders for revision
- Export notes as PDF

## Contributing

This is a learning project. Feel free to fork, modify, and build upon it!

## License

MIT License – feel free to use this code for learning or as a starting point for your projects.

---

**Made with ❤️ for students who want to master their studies.**
