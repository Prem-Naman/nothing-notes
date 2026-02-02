




import 'package:flutter/material.dart';

void main(){
  runApp(NotesApp())
}



class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
    Widget build(BuildContext context) {
        // Use parentheses () for the MaterialApp constructor
        return MaterialApp( 
          title: 'Notes App',
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.red,
              brightness: Brightness.dark,
            ),
          ), // Don't forget the closing parenthesis for ThemeData
          // Provide the widget for the home screen
          home: const MyHomePage() , 
        ); // Use a closing parenthesis  and a semicolon ;
      }
  }
