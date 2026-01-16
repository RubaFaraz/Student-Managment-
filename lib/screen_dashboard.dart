import 'package:counterapp/database_student.dart';
import 'package:counterapp/model_student.dart';
import 'package:counterapp/screen_add_update_record.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as path;

class ScreenDashboard extends StatefulWidget {
  const ScreenDashboard({super.key});

  @override
  State<ScreenDashboard> createState() => _ScreenDashboardState();
}

class _ScreenDashboardState extends State<ScreenDashboard> {
  DatabaseStudent db=DatabaseStudent();
  Future<List<Modelstudent>>? futurestudent;
  

  @override
  void initState() {
super.initState();
loadData();
  }
  loadData()
  {
    futurestudent= db.GetAllrecords();
    setState(() {

    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.greenAccent,
      floatingActionButton: FloatingActionButton(onPressed: () async{
       await Navigator.push(context, MaterialPageRoute(builder: (context)=>ScreenAddUpdateRecord()));
       loadData();

      } ,child: Icon(Icons.add),),
      appBar: AppBar(
        title: Text("Dashboard"),
        backgroundColor: Colors.orange,
      ),

      body: Container(
        decoration: BoxDecoration(


        ),

          child: Column(

            children: [
              Expanded(
                child: FutureBuilder(

                  future: futurestudent,

                  builder: (context,AsyncSnapshot<List<Modelstudent>> snapshot)
                  {
                      if(snapshot.hasData)
                        {
                          return ListView.builder(


                            itemCount: snapshot.data!.length,
                            itemBuilder: (context,index)
                            {
                              return Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  border: BoxBorder.all()
                                ),
                                child: ListTile(
                                  onTap:  () async
                                  {
                                    await Navigator.push(context, MaterialPageRoute(builder: (context)=>ScreenAddUpdateRecord(modelstudent: snapshot.data![index],)));
                                    loadData();
                                  },
                                  title: Text(snapshot.data![index].name),
                                    subtitle: Text(snapshot.data![index].email),
                                    trailing: IconButton(onPressed: ()
                                        {

                                          db.Deleterecord(snapshot.data![index].id.toString()).then((onvalue)
                                          {

                                            if(onvalue)
                                              {
                                                setState(() {
                                                  futurestudent=db.GetAllrecords();

                                                });
                                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Item deleted")));
                                              }

                                          });

                                        }, icon: Icon(Icons.delete)),
                                    leading: Icon(Icons.not_started_rounded),
                                  ),
                              );

                            }
                          );



                        }
                      return Center(child: CircularProgressIndicator(),);

                  },


                ),
              ),
              // Expanded(child: ScreenAddUpdateRecord()),
            ],
          ),
        ),

    );


  }
}
