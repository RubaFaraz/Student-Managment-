import 'package:counterapp/model_student.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as path;
String tableName="StudentTable";
String Id="id";
String Name="name";
String Email="email";

class DatabaseStudent
{


  //Database get database=>_database;
  static DatabaseStudent? databaseStudent;
   DatabaseStudent.construtorname();
  factory DatabaseStudent()
  {
    if(databaseStudent==null)
      {
        databaseStudent=DatabaseStudent.construtorname();
      }
    return databaseStudent!;
  }




static Database? _database;
  Future<Database> get database async
  {
    if(_database==null)
      {
        _database=await initializedatabase();
      }
        return _database!;

  }


  Future<Database> initializedatabase() async {
    var databasePath = await getDatabasesPath();
    var getfullPath = path.join(databasePath, 'student.db');

    try {
      return await openDatabase(
        getfullPath,
        version: 1,
        onCreate: (db, version) async {
          await db.execute(
              "CREATE TABLE $tableName($Id INTEGER PRIMARY KEY AUTOINCREMENT, $Name TEXT, $Email TEXT)"
          );
        },
      );
    } catch (e) {
      print("Error initializing database: $e");
      rethrow; // Let caller handle the error
    }
  }


  Future<bool> Addrecord(Modelstudent ms) async
  {
   try
       {
         Database db=await database;
         int result=await db.insert(tableName, ms.toMap());

         print("Total recordsasdasda sdojjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjasdajsdjas = $result");
         return true;
       }
       catch(e)
    {
      print("Error is adding record $e");
      return false;
    }
  }

 Future<bool> Deleterecord(String id) async
  {
    try
    {
      Database db=await database;
      int result=await db.delete(tableName,
          where: "$Id=?",
          whereArgs: [id]);
return true;

    }
    catch(e)
    {
      print("Error is Deleting record $e");
return false;
    }
  }

  Future<bool> Update(Modelstudent ms) async
  {
    try
    {
      Database db=await database;
      int result=await db.update(tableName, ms.toMap(),
          where: "$Id=?",
          whereArgs: [ms.id]);
      print("Total record update $result");
      return true;
    }
    catch(e)
    {
      print("Error is updating record $e");
      return false;
    }
  }

  Future<bool> DeleteAllrecord() async {
    try
    {
      Database db=await database;
      int result=await db.delete(tableName);
      print("Total record deleted $result");
      return true;

    }
    catch(e)
    {
      print("Error is Deleting all record $e");
      return false;
    }

  }
  Future<List<Modelstudent>> GetAllrecords() async
  {
    List<Modelstudent> listmodelstd=[];
    try
    {
      Database db=await database;
      List<Map<String,dynamic>> ls =await db.query(tableName);
      for(var student in ls)
        {
          listmodelstd.add(Modelstudent.fromMap(student));
        }
    }
    catch(e)
    {
      print("Error is adding record $e");

    }
    return listmodelstd;
  }
  Future<Modelstudent?> GetSinglerecord(String id) async
  {
    try
    {
      Database db=await database;
       List<Map<String,dynamic>> ls =await db.query(tableName);
       for(var student in ls)
         {
           if(student[Id]==id)
             {
               return Modelstudent.fromMap(student);
             }
         }
    }
    catch(e)
    {
      print("Error is adding record $e");
      return null;
    }
  }
}