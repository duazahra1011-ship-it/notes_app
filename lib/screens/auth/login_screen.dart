import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/provider/my_auth_provider.dart';
import 'package:notes_app/screens/utils/routes.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login"),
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
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: (){
                            Navigator.pushNamed(context, RouteHelper.forgotPassword);
                          },
                          child: Text('Forgot Password',
                            style: TextStyle(
                              color: Colors.blueAccent,
                            ),),
                        ),
                      ],
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ElevatedButton(
                      onPressed: (){
                        if (formKey.currentState!.validate()){
                          provider.login(email.text, password.text);
                        }
                      },
                      child: Text("Login",style: TextStyle(
                          fontWeight: FontWeight.bold
                      ),)
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have any account? "),
                    GestureDetector(
                      onTap: (){
                        Navigator.pushNamed(context, RouteHelper.register);
                      },
                      child: Text("Register Now",style: TextStyle(
                          color: Colors.blueAccent
                      ),),
                    )
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
