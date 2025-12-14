import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();

  factory DatabaseHelper() => _instance;

  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDatabase();
    return _database!;
  }

  Future<Database> initDatabase() async {
    String path = join(await getDatabasesPath(), 'bible_verses.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(
      'CREATE TABLE Verses(id INTEGER PRIMARY KEY, verse TEXT, book TEXT, chapter TEXT, verseNumber TEXT, date TEXT)',
    );
  }

  Future<int> insertVerse(Map<String, dynamic> verse) async {
    final Database db = await database;
    return await db.insert('Verses', verse);
  }

  Future<Map<String, dynamic>?> getLatestVerse() async {
    final Database db = await database;
    final List<Map<String, dynamic>> maps =
        await db.query('Verses', orderBy: 'id DESC', limit: 1);
    if (maps.isNotEmpty) {
      return maps.first;
    }
    return null;
  }

  Future<void> deleteAllVerses() async {
    final Database db = await database;
    await db.delete('Verses');
  }

  Future<Map<String, String?>> fetchRandomBibleVerse() async {
    final response = await http.get(Uri.parse(
        'https://api.scripture.api.bible/v1/bibles/king%20james%20version%20/passages/random?content-type=json&include-notes=false&include-titles=true&include-chapter-numbers=true&include-verse-numbers=true&include-verse-spans=true&use-org-id=false'));
    if (response.statusCode == 200) {
      print(
          response.body); // Print the full response body to check its structure
      final jsonResponse = jsonDecode(response.body);
      if (jsonResponse is List && jsonResponse.isNotEmpty) {
        final verse = jsonResponse[0]['text'] as String?;
        final book = jsonResponse[0]['bookname'] as String?;
        final chapter = jsonResponse[0]['chapter']?.toString();
        final verseNumber = jsonResponse[0]['verse']?.toString();
        print(
            'verse: $verse, book: $book, chapter: $chapter, verseNumber: $verseNumber');
        return {
          'verse': verse,
          'book': book,
          'chapter': chapter,
          'verseNumber': verseNumber,
        };
      } else {
        print('Unexpected JSON structure: $jsonResponse');
        return {
          'verse': 'Verse not available',
          'book': 'Book not available',
          'chapter': '0',
          'verseNumber': '0',
        };
      }
    } else {
      print('Failed to load Bible verse. Status code: ${response.statusCode}');
      throw Exception('Failed to load Bible verse');
    }
  }
}
