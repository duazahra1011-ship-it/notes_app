import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/provider/my_auth_provider.dart';
import 'package:provider/provider.dart';

import '../utils/routes.dart';


class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController email = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Register"),
      ),
      body: Consumer<MyAuthProvider>(
        builder: (context,provider,child){
          return provider.loading? Center(child: CircularProgressIndicator(),):
          Form(
            key: formKey,
            child: ListView(
              children: [
                SizedBox(height: 20,),
                Image.asset("assets/images/logo.jpg",height: 100,width: 100,),
                SizedBox(height: 20,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextFormField(
                    controller: name,
                    decoration: InputDecoration(
                        hintText: "name",
                        prefixIcon: Icon(CupertinoIcons.person),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)
                        )
                    ),
                    validator: (value){
                      if (value == null || value.isEmpty){
                        return "Please enter name";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 20,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextFormField(
                    controller: email,
                    decoration: InputDecoration(
                        hintText: "Email",
                        prefixIcon: Icon(CupertinoIcons.envelope),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)
                        )
                    ),
                    validator: (value){
                      if (value == null || value.isEmpty){
                        return "Please enter email";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 20,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Consumer<MyAuthProvider>(
                    builder: (context,provider,child){
                      return TextFormField(
                        controller: password,
                        obscureText: provider.isNotShow,
                        decoration: InputDecoration(
                            hintText: "password",
                            prefixIcon: Icon(CupertinoIcons.lock),
                            suffixIcon: GestureDetector(
                                onTap: (){
                                  provider.isNotShown();
                                },
                                child:provider.isNotShow? Icon(CupertinoIcons.eye_slash):Icon(CupertinoIcons.eye)
                            ),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10)
                            )
                        ),
                        validator: (value){
                          if (value == null || value.isEmpty){
                            return "Please enter password";
                          }
                          if(value.length < 6){
                            return "Please choose strong password";
                          }
                          return null;
                        },
                      );
                    },
                  ),
                ),
                SizedBox(height: 20,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ElevatedButton(
                      onPressed: (){
                        if (formKey.currentState!.validate()){
                          provider.register(name.text.trim(), email.text.trim(), password.text.trim());
                        }
                      },
                      child: Text("Register",style: TextStyle(
                          fontWeight: FontWeight.bold
                      ),)
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have any account? "),
                    GestureDetector(
                      onTap: (){
                        Navigator.pushNamed(context, RouteHelper.login);
                      },
                      child: Text("Login Now",style: TextStyle(
                          color: Colors.blueAccent
                      ),),
                    )
                  ],
                )
              ],
            ),
          );
        },
      )
    );
  }
}
