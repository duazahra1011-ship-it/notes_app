import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:notes_app/main.dart';
import 'package:notes_app/modal/note_modal.dart';
import 'package:notes_app/screens/utils/show_messages.dart';

class NotesProvider with ChangeNotifier{
  List<NoteModal> notes = [];
  bool loading = false;
  FirebaseAuth auth = FirebaseAuth.instance;
  FirebaseFirestore db = FirebaseFirestore.instance;


  getNotes()async{
    notes.clear();
    _loading(true);
  try{
     final result =await db
         .collection("notes")
         .where('user_id',isEqualTo: auth.currentUser!.uid)
         .get();
     for (var doc in result.docs){
       NoteModal note = NoteModal.fromMap(doc.data());
       notes.add(note);

     }
     notifyListeners();
  }on FirebaseAuthException catch(e){
    showMsg(e.message);
  }
  catch (e){
    showMsg(e.toString());
  }
  finally{
    _loading(false);
  }
  }
  void addNote(String title,String desc)async{
    _loading(true);
    String id = DateTime.now().millisecondsSinceEpoch.toString();
    try{
      NoteModal note = NoteModal(title, id, desc, DateTime.now(), auth.currentUser!.uid);
      await db.collection("notes").doc(id).set(
        note.toMap(),
      );
      getNotes();
      Navigator.pop(navigatorKey.currentContext!);

    }on FirebaseAuthException catch (e){
      showMsg(e.message);
    }
    catch (e){
      showMsg(e.toString());
    }finally{
      _loading(false);
    }
  }
  void updateNote(String title,String desc,String noteId)async{
    _loading(true);
    try{
    await db.collection("notes").doc(noteId).update({
      'title': title,
      'desc': desc
    });
    getNotes();
    Navigator.pop(navigatorKey.currentContext!);

    }on FirebaseAuthException catch (e){
      showMsg(e.message);
    }
    catch (e){
      showMsg(e.toString());
    }finally{
      _loading(false);
    }
  }
  void delNote(NoteModal note)async{
    try{
    await db.collection("notes").doc(note.id).delete();
    getNotes();
    }on FirebaseAuthException catch (e){
      showMsg(e.message);
    }
    catch (e){
      showMsg(e.toString());
    }finally{

    }
  }
  _loading(value){
    loading = value;
    notifyListeners();
  }
}