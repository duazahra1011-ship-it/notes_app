import 'package:firebase_auth/firebase_auth.dart';

class UserModal{
  String name,email,id;
  DateTime createdAt;

  UserModal(this.name,this.email,this.id,this.createdAt);

  Map<String,dynamic> toMap() =>{
    "id": id,
    "name": name,
    "email": email,
    "created_at": createdAt.toString()
  };
}