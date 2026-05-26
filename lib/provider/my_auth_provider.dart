import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/main.dart';
import 'package:notes_app/modal/user_modal.dart';
import 'package:notes_app/screens/utils/routes.dart';
import 'package:notes_app/screens/utils/show_messages.dart';

class MyAuthProvider with ChangeNotifier{
  bool isNotShow = false;
  bool loading = false;
  FirebaseAuth auth = FirebaseAuth.instance;
  FirebaseFirestore db =  FirebaseFirestore.instance;

   MyAuthProvider(){
     nextScreen();
   }
  isNotShown(){
  isNotShow = !isNotShow;
  notifyListeners();
  }
  void nextScreen()async{
    await Future.delayed(Duration(seconds: 3));
    if (auth.currentUser == null) {
      Navigator.pushReplacementNamed(navigatorKey.currentContext!, RouteHelper.login);
    }else{
      Navigator.pushReplacementNamed(navigatorKey.currentContext!, RouteHelper.home);
    }
  }


  login(String email,String password)async{
    _loading(true);
    try{
    await auth.signInWithEmailAndPassword(email: email, password: password);
    Navigator.pushNamedAndRemoveUntil(navigatorKey.currentContext!, RouteHelper.home, (route)=>false);
    }on FirebaseAuthException catch(e){
      showMsg(e.message);
    }
    catch (e){
    showMsg(e.toString());

    }finally{
      _loading(false);
    }

  }

  register(String name,String email,String password)async{
    _loading(true);
    try{
      final result = await auth.createUserWithEmailAndPassword(email: email.trim(), password: password.trim());
      UserModal user = UserModal(name, email, result.user!.uid, DateTime.now());
      await db.collection("users").doc(result.user!.uid).set(
        user.toMap(),
      );
      Navigator.pushNamedAndRemoveUntil(navigatorKey.currentContext!, RouteHelper.home, (route)=>false);
    }on FirebaseAuthException catch(e){
      showMsg(e.message);
    }
    catch (e){
      showMsg(e.toString());

    }finally{
      _loading(false);
    }
  }

  forgotPassword(String email)async{
    _loading(true);
    try{
    await auth.sendPasswordResetEmail(email: email);
    }on FirebaseAuthException catch(e){
      showMsg(e.message);
    }
    catch (e){
      showMsg(e.toString());

    }finally{
      _loading(false);
    }
  }

  logout()async{
    try{
    await auth.signOut();
    Navigator.pushNamedAndRemoveUntil(navigatorKey.currentContext!, RouteHelper.login, (route)=>false);
    }on FirebaseAuthException catch(e){
      showMsg(e.message);
    }
    catch (e){
      showMsg(e.toString());

    }
  }

  _loading(value){
    loading = value;
    notifyListeners();
  }

}