import 'package:flutter/material.dart';
import 'package:noteapps/provider/notes/notes_provider.dart';
import 'package:provider/provider.dart';

import 'add_note/add_note_screen.dart';
import 'home/home_screen.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (context)=>NotesProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          '/':(context)=>HomeScreen(),
          '/addNote':(context)=>AddNoteScreen(),
        },
      ),

    );
  }
}