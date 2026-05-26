import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/provider/my_auth_provider.dart';
import 'package:notes_app/provider/note_provider.dart';
import 'package:notes_app/screens/utils/routes.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    Provider.of<NotesProvider>(context,listen: false).getNotes();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        actions: [
          IconButton(
          onPressed: (){

            showDialog(context: context,
            builder: (context)=>AlertDialog(
              title: Text("Logout"),
              content: Text("Are you sure you want to Logout?"),
              actions: [
                TextButton(onPressed: (){
                  Navigator.pop(context);
                },
                    child: Text("Cancel")
                ),
                TextButton(onPressed: (){
                  Navigator.pop(context);
                  Provider.of<MyAuthProvider>(context,listen: false).logout();
                  },
                    child: Text("Yes")
                )
              ],
            )
            );

          }, icon: Icon(Icons.logout))
        ],
      ),
      body: Consumer<NotesProvider>(
        builder: (context,provider,child) {
          return provider.loading? Center(child: CircularProgressIndicator(),):
              provider.notes.isEmpty? Center(child: Text("Empty"),):
          ListView(
            children: [
              for (var note in provider.notes)
                ListTile(
                  onTap: (){
                    Navigator.pushNamed(context, RouteHelper.updateNote,arguments: note);
                  },
                  leading: Icon(CupertinoIcons.book),
                  title: Text(note.title),
                  subtitle: Text(note.desc),
                  trailing: IconButton(
                      onPressed: (){
                            provider.delNote(note);
                      }, icon: Icon(CupertinoIcons.delete)),
                )
            ],
          );
        }
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
        Navigator.pushNamed(context, RouteHelper.addNote);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
