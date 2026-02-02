



import 'package:flutter/material.dart';
import 'package:myapp/database/notes_database.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<Map<String, dynamic>> notes = [];

  @override
  void initState() {
    super.initState();
    _fetchNotes();
  }

  Future<void> _fetchNotes() async {
    final fetchNotes =await NotesDatabase.instance.getNotes();
    setState((){
      notes = fetchNotes;
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}