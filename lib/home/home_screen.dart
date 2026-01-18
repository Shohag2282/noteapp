
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:noteapps/models/note_model.dart';
import 'package:noteapps/provider/notes/notes_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Notes"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Consumer<NotesProvider>(
        builder: (context,provider,child) {
          return provider.notes.isEmpty? Center(child: Text("Empty")):
          ListView(
            children: [
              for(NoteModel note in provider.notes)
                ListTile(
                  title: Text(note.title),
                  subtitle: Text(note.desc),
                  leading: Icon(CupertinoIcons.book),
                  trailing: IconButton(
                    onPressed: (){
                      provider.deleteNode(note);
                    },
                    icon: Icon(Icons.delete),
                  ),
                )
            ],
          );
        }
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
                     Navigator.pushNamed(context, '/addNote');
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
