import 'dart:async';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart' as sqflite;


class NotesDatabase {
  static final NotesDatabase instance= NotesDatabase._init();

NotesDatabase._init();
static sqflite.Database?_database;



Future<sqflite.Database> get database async{

  if(_database != null) return _database!;
    
    _database = await _initDB('notes.db');
    return _database!;
  }
}






 Future<sqflite.Database> _initDB(String filePath)
async{
final dpPath = await sqflite.getDatabasesPath();
final path= join(dpPath,filePath);

return await sqflite.openDatabase(


  path,
  version:1,
  onCreate:_createDB,
);




}



Future _createDB(sqflite.Database db,int version) async{


  await db.execute('''
    CREATE TABLE notes(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NUll,
      description TEXT NOT NULL,
      date TEXT NOT NULL,
    )'''
  );

}



  // This is the corrected 'addNote' function
  Future<int> addNote(String title, String description, String date, int color) async {
    final db = await instance.database;
    return await db.insert('notes', {
      'title': title,
      'description': description,
      'date': date,
      'color': color,
    });
  }

  // This is the corrected 'getNotes' function
  Future<List<Map<String, dynamic>>> getNotes() async {
    final db = await instance.database;
    // Fixed the missing closing quote in the 'orderBy' clause
    return await db.query('notes', orderBy: 'date DESC');
  }

  // This is the corrected 'updateNote' function
  Future<int> updateNote(int id, String title, String description, String date, int color) async {
    final db = await instance.database;
    // Fixed the function call, parameter types, and added 'return await'
    return await db.update(
      'notes',
      {
        'title': title,
        'description': description,
        'date': date,
        'color': color,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // It's also good practice to have a delete function
  Future<int> deleteNote(int id) async {
    final db = await instance.database;
    return await db.delete(
        'notes',
        where: 'id = ?',
        whereArgs: [id],
    );
  }
