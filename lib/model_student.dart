class Modelstudent
{
  int? id;
  String name;
  String email;
  Modelstudent({this.id,required this.name,required this.email});


  Map<String,dynamic> toMap()
  {
    var map=<String,dynamic> {'id' : id,'name' : name, 'email' : email};
    return map;

  }

  factory Modelstudent.fromMap(Map<String,dynamic> mp)
  {
    return Modelstudent(id: mp['id'], name: mp['name'], email: mp['email']);

  }
}
