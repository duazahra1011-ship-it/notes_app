class NoteModal {
  String title,id,desc,userId;
  DateTime createdAt;

  NoteModal(this.title,this.id,this.desc,this.createdAt,this.userId);

  factory NoteModal.fromMap(
      Map<String,dynamic>   map) => NoteModal(
      map['title'],
      map['id'],
      map['desc'],
    DateTime.parse(map['created_at']),
    map['user_id'],

  );

  Map<String,dynamic> toMap()=>{
    "title": title,
    "id": id,
    "desc": desc,
    "user_id":userId,
    "created_at": createdAt.toString()
  };

}