import 'package:sqflite/sqflite.dart' as sql;

class DatabaseHelper {
  //Initialize Variable for Database file
  static final _dbName = 'student.db';

  //Initialize private database connection link/nullable
  sql.Database? _db;

  //create a private method to open the Database file
  Future<sql.Database?> _database() async {
    final existing = _db;
    if (existing != null) return existing;
    //Get the path of Database file
    final path = await sql.getDatabasesPath(); //emulated/0/
    //emulated/o/student.db, C:\flutter\student.db
    //Initialize variable to hold the returned value of Database Configuration
    final db = await sql.openDatabase(
      //Path of Database file
        '$path/_dbName',
        //Version of Database
        version: 1,
        //Property that calls the construction of Database TABLE
        onCreate: (db, version) async {
          //Query to Construct student Table;
          await db.execute("""
        CREATE TABLE IF NOT EXISTS students(
        id INTEGER PRIMARY KEY,
        fullName TEXT,
        username TEXT,
        password TEXT,
        dateAdded DATETIME NOT NULL CURRENT_TIMESTAMP
        )
        """);
          //You can add another table construction below
          //
        }
    );
    _db = db;
    return _db;
  }

  //Method to insert data to students table CREATE
  Future<int> insertStudent(String fullName, String username,
      String password) async {
    //Initialize database Connection Link
    final db = await _database();
    //Prepare pair of data('columnName': sourceFromParameter)
    final data = {
      'fullName': fullName,
      'username': username,
      'password': password
    };
    return await db!.insert('students', data);
  }

  //method to Read Data from the Table
  Future<List<Map<String, dynamic>>> getAllStudents() async {
    //Initialize database connection Link
    final db = await _database();
    //Query to get all data from a students table
    // return await db!.rawQuery("SELECT * FROM students ORDER BY fullName");
    return await db!.query('students', orderBy: 'fullName ASC');
  }

  //Method to update data into the students table - UPDATE
  Future<int> updateStudent(int studentID, String fullName, String username,
      String password) async {
    //Initialize Database Connection Link
    final db = await _database();
    //Prepare updated data
    final data = {
      'fullName': fullName,
      'username': username,
      'password': password
    };
    //Execute the update to change data of a student with id coming from the parameter
    return await db!.update(
        'students', data, where: 'id = ?', whereArgs: ['studentID']);
  }
    //return await db!.rawUpdate("UPDATE students SET fullName = ?, username = ?, password = ? VALUES('$fullName', '$username', ")

  //Method to delete student
  Future<int> deleteStudent(int id) async {
    //Initialize
    final db = await _database();
    return await db!.delete('students', where: 'id = ?', whereArgs: ['$id']);
    //return await db.rowDelete("DELETE FROM students WHERE id = '$id'");
  }
  Future<List<Map<String, dynamic>>> loginUser(String username, String password) async {
    final db = await _database();
    return await db!.query('students', where: 'username = ? AND password = ?', whereArgs: [username, password]);


  }

  }

