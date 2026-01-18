import 'package:flutter/cupertino.dart';
import 'package:noteapps/models/note_model.dart';

class NotesProvider with ChangeNotifier{
   List<NoteModel> notes=[];
   void addNote(NoteModel note){
     notes.add(note);
     notifyListeners();
   }
   void deleteNode (NoteModel note){
     notes.remove(note);
     notifyListeners();
   }
}