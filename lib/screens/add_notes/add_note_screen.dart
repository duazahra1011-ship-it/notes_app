import 'package:flutter/material.dart';
import 'package:notes_app/provider/note_provider.dart';
import 'package:provider/provider.dart';

class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  TextEditingController title = TextEditingController();
  TextEditingController desc = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add notes"),
        centerTitle: true,
      ),
      body: Consumer<NotesProvider>(
        builder: (context,provider,child){
          return provider.loading? Center(child: CircularProgressIndicator(),):
          Form(
            key: formKey,
            child: ListView(
              children: [
                SizedBox(height: 50,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextFormField(
                    controller: title,
                    decoration: InputDecoration(
                        hintText: "Title",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)
                        )
                    ),
                    validator: (value){
                      if (value == null || value.isEmpty){
                        return "Please enter title";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 20,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextFormField(
                    controller: desc,
                    maxLines: 5,
                    decoration: InputDecoration(
                      hintText: "Description",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)
                      ),
                    ),
                    validator: (value){
                      if (value == null || value.isEmpty){
                        return "Please enter description";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 20,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ElevatedButton(
                    onPressed: (){
                      if (formKey.currentState!.validate()){
                        provider.addNote(title.text,desc.text);
                      }

                    },
                    child: Text("Add Note"),),
                )
              ],
            ),
          );
        },
      )
    );
  }
}
