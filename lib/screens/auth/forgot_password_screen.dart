import 'package:flutter/material.dart';
import 'package:notes_app/provider/my_auth_provider.dart';
import 'package:provider/provider.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  TextEditingController email = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Forgot Password'),
        centerTitle: true,
      ),
      body: Consumer<MyAuthProvider>(
        builder: (context,provider,child){
          return provider.loading? Center(child: CircularProgressIndicator(),):
          Column(
            children: [
              TextFormField(
                controller: email,
                decoration: InputDecoration(
                    hintText: 'Enter Email Address',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10)
                    )
                ),
              ),
              SizedBox(height: 15,),
              ElevatedButton(onPressed: (){
                provider.forgotPassword(email.text);
              },
                  child: Text("Reset Password")
              )
            ],
          );
        },
      )
    );
  }
}
