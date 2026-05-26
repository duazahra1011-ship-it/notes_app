import 'package:flutter/material.dart';
import 'package:notes_app/modal/note_modal.dart';
import 'package:notes_app/screens/add_notes/add_note_screen.dart';
import 'package:notes_app/screens/auth/forgot_password_screen.dart';
import 'package:notes_app/screens/auth/register_screen.dart';
import 'package:notes_app/screens/home/home_screen.dart';
import 'package:notes_app/screens/splash/splash_screen.dart';
import 'package:notes_app/screens/update_notes/update_note_screen.dart';

import '../auth/login_screen.dart';

class RouteHelper{
  static String splash = '/';
  static String login = '/login';
  static String register = '/register';
  static String home = '/home';
  static  String addNote = '/addNote';
  static String forgotPassword = '/forgotPassword';
  static const String updateNote = '/updateNote';

  static  routes(){
    return{
      splash : (context)=>SplashScreen(),
      login : (context)=>LoginScreen(),
      register : (context)=>RegisterScreen(),
      home : (context)=>HomeScreen(),
      addNote : (context)=>AddNoteScreen(),
      forgotPassword : (context)=>ForgotPasswordScreen()
    };
  }

  static onGenerateRoutes (RouteSettings settings){
    switch(settings.name){
      case updateNote:{
        NoteModal note = settings.arguments as NoteModal;
        return MaterialPageRoute(
          builder: (context)=>UpdateNoteScreen(note: note,),
        );
      }

    }
  }
}

