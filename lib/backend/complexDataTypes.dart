class ComplexDataTypes{
  void displayGrades(){
    List<int> grades = [1, 2, 3, 4];
    for(int i = 0; i < grades.length; i++){
      int grade = grades[i];
      print("$i : $grade");
    }
  }
  void displayMap(){
    List<Map<String, dynamic>> userAccounts = [
      {"id" : 1, "username" : "gab", "password" : "gab123"},
      {"id" : 2, "username" : "xeus", "password" : "xeus123"},
      {"id" : 3, "username" : "xey", "password" : "xey123"}
    ];
    for(int i = 0 ; i <= userAccounts.length - 1; i++){
      var id = userAccounts[i]["id"];
      var username = userAccounts[i]["username"];
      var password = userAccounts[i]["password"];
      print("id: $id, username: $username, password: $password");
    }
  }
}