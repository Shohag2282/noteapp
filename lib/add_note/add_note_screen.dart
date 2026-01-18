
import 'package:flutter/material.dart';
import 'package:noteapps/provider/notes/notes_provider.dart';
import 'package:provider/provider.dart';

import '../models/note_model.dart';

class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  TextEditingController title = TextEditingController();
  TextEditingController desc = TextEditingController();
  GlobalKey<FormState>formkey= GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Note"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: formkey,
          child: Column(
            spacing: 20,
            children: [
              TextFormField(
                controller: title,
                decoration: InputDecoration(
                  hintText: 'Title',
                ),
              ),
              TextFormField(
                controller: desc,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'description',
                ),
              ),
              ElevatedButton(onPressed: (){
                 if (formkey.currentState!.validate()){
                    NoteModel note = NoteModel(title.text,desc.text);
                    Provider.of<NotesProvider>(context,listen:false).addNote(note);
                    Navigator.pop(context);
                 }
              },
                  child: Text("saved")
              ),
            ],
          ),
        ),
      ),
    );
  }
}
