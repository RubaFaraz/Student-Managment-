import 'package:counterapp/database_student.dart';
import 'package:counterapp/model_student.dart';
import 'package:counterapp/screen_dashboard.dart';
import 'package:flutter/material.dart';

class ScreenAddUpdateRecord extends StatefulWidget {
  final Modelstudent? modelstudent;
  const ScreenAddUpdateRecord({super.key,this.modelstudent});

  @override
  State<ScreenAddUpdateRecord> createState() => _ScreenAddUpdateRecordState();
}

class _ScreenAddUpdateRecordState extends State<ScreenAddUpdateRecord> {
  List<Map<String,dynamic>> ls=[{}];
  DatabaseStudent dbstudent=DatabaseStudent();
String name="";
String email='';

  var namecontroller=TextEditingController();
  var emailcontroller=TextEditingController();


  @override
  void initState() {
    // TODO: implement initState
    if(widget.modelstudent!=null)
      {
       namecontroller.text= widget.modelstudent!.name;
       emailcontroller.text=widget.modelstudent!.email;
        setState(() {

        });
      }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.modelstudent==null ?  "Add record" : "Update record"),
        backgroundColor: Colors.purple,
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: 20,),
            TextFormField(
              decoration: InputDecoration(
                hintText: "Name",
              ),
              controller: namecontroller,


            ),
            SizedBox(height: 20),
            TextFormField(
              decoration: InputDecoration(
                hintText: "Email",

              ),
              controller: emailcontroller,
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: () {
              if(namecontroller.text.isNotEmpty && emailcontroller.text.isNotEmpty)
                {
                  name=namecontroller.text.toString();
                  email=emailcontroller.text.toString();
                }
              dbstudent.initializedatabase().then((onValue) async {
                if(widget.modelstudent!=null)
                  {
                    bool isupdated= await dbstudent.Update(Modelstudent(id: widget.modelstudent!.id, name: name, email: email));
                    if(isupdated)
                    {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Record updated")));
                      Navigator.pop(context);
                    }
                    else
                    {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                  }
                else
                  {
                    var isadded = await dbstudent.Addrecord(
                        Modelstudent(name: name, email: email));
                    if(isadded)
                    {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Record added successfullt")));
                      Navigator.pop(context);
                    }
                    else
                    {
                      AlertDialog(
                        title: Text("Item not added"),
                      );
                    }
                  }
              }

              );

            }, child: Text(widget.modelstudent==null ?  "add " : "Update")),
            ElevatedButton(onPressed: (){
              dbstudent.initializedatabase().then((onValue)
                  {
                    dbstudent.GetAllrecords().then((ls)=>
                        ls.forEach((action)=>print("${action.toMap()}"))

                    );
                  }
              );




            }, child: Text("Get record ")),
          ],
        ),
      ),
    );
  }
}
