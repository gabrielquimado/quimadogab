import 'package:flutter/material.dart';
import '../sqlDatabase/databaseHelper.dart';
import 'LoginScreen.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
class SignupScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {

    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignupScreenHome()
    );
    throw UnimplementedError();
  }
}

class SignupScreenHome extends StatefulWidget{
  @override
  State<SignupScreenHome> createState() => _SignupScreenHomeState();
}

class _SignupScreenHomeState extends State<SignupScreenHome> {
  var hidePassword1 = true;
  var hidePassword2 = true;
  // create controller variables
  var fullNameControlla = TextEditingController();
  var userNameControlla = TextEditingController();
  var password1Controlla = TextEditingController();
  var password2Controlla = TextEditingController();

  void showHidePassword1() {
    if (hidePassword1 == true) {
      setState(() {
        hidePassword1 = false;
      });
    } else {
      setState(() {
        hidePassword1 = true;
      });
    }
  }
  void showHidePassword2() {
    if (hidePassword2 == true) {
      setState(() {
        hidePassword2 = false;
      });
    } else {
      setState(() {
        hidePassword2 = true;
      });
    }
  }
  void displayInputs(){
    var fullName = fullNameControlla.text;
    var userName = userNameControlla.text;
    var password1 = password1Controlla.text;
    var password2 = password2Controlla.text;

    print("The fullname is $fullName");
    print("The username is $userName");
    print("The password1 is $password1");
    print("The password2 is $password2");
  }
  void inputValidations() async{
    if(fullNameControlla.text.isEmpty){
      AwesomeDialog(
          width: 300,
          context: context,
          title: 'Error',
          desc: 'Full name is required',
          dialogType: DialogType.error,
          btnOkOnPress: (){}).show();
    }
    else if(userNameControlla.text.isEmpty){
      AwesomeDialog(
          width: 300,
          context: context,
          title: 'Error',
          desc: 'Username is required',
          dialogType: DialogType.error,
          btnOkOnPress: (){}).show();
    }
    else if(password1Controlla.text.isEmpty){
      AwesomeDialog(
          width: 300,
          context: context,
          title: 'Error',
          desc: 'Password is required',
          dialogType: DialogType.error,
          btnOkOnPress: (){}).show();
    }
    else if(password2Controlla.text.isEmpty){
      AwesomeDialog(
          width: 300,
          context: context,
          title: 'Error',
          desc: 'Confirm password',
          dialogType: DialogType.error,
          btnOkOnPress: (){}).show();
    }
    else if(password1Controlla.text != password2Controlla.text){
      AwesomeDialog(
          width: 300,
          context: context,
          title: 'Error',
          desc: 'Password is inconsistent',
          dialogType: DialogType.error,
          btnOkOnPress: (){}).show();
    }
    else{
      final result = await DatabaseHelper().insertStudent(fullNameControlla.text, userNameControlla.text, password1Controlla.text);
      if(result > 0){
        AwesomeDialog(
            width: 300,
            context: context,
            title: 'Success',
            desc: 'User successfully registered!',
            dialogType: DialogType.error,
            btnOkOnPress: (){}).show();
      }
      else{
        AwesomeDialog(
            width: 300,
            context: context,
            title: 'Error',
            desc: 'There is an error adding user',
            dialogType: DialogType.error,
            btnOkOnPress: (){}).show();
      }
    }
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
              child: Text('Please Login to continue',
                style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.black
                ),
              )
          ),
          //Text Field for Username
          SizedBox(
            width: MediaQuery.of(context).size.width/2,
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: TextField(
                controller: fullNameControlla,
                decoration: InputDecoration(
                    prefixIcon: Icon(Icons.supervised_user_circle),
                    label: Text('Full Name'),
                    border: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Colors.teal
                        )
                    )
                ),
              ),
            ),
          ),
          //Text field for Password
          SizedBox(
            width: MediaQuery.of(context).size.width/2,
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: TextField(
                controller: userNameControlla,
                obscureText: true,
                decoration: InputDecoration(
                    suffixIcon: IconButton(
                      onPressed: (){

                      },
                      icon: Icon(Icons.remove_red_eye),
                    ),
                    label: Text('Username'),
                    border: OutlineInputBorder(
                    )
                ),
              ),
            ),
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width/2,
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: TextField(
                controller: password1Controlla,
                obscureText: hidePassword1,
                decoration: InputDecoration(
                    prefixIcon: Icon(Icons.password),
                    suffixIcon: IconButton(
                      icon: Icon(
                        Icons.visibility_off
                      ),
                      onPressed: () {
                       showHidePassword1();
                      },
                    ),
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ),

          SizedBox(
            width: MediaQuery.of(context).size.width/2,
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: TextField(
                controller: password2Controlla,
                obscureText: hidePassword2,
                decoration: InputDecoration(
                    prefixIcon: Icon(Icons.password),
                    suffixIcon: IconButton(
                      onPressed: (){
                        showHidePassword2();
                      },
                      icon: Icon(Icons.remove_red_eye),
                    ),
                    label: Text('Confirm Password'),
                    border: OutlineInputBorder(
                    )
                ),
              ),
            ),
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width/2,
            height: MediaQuery.of(context).size.height/18,
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: ElevatedButton(
                  style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.purple)
                  ),
                  onPressed: (){
                    displayInputs();
                    inputValidations();
                  },
                  child: Text('Signup',
                    style: TextStyle(
                        color: Colors.white
                    ),
                  )
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('No Account'),
              TextButton(
                onPressed: (){

                  Navigator.of(context).push(MaterialPageRoute(builder:(BuildContext context)=>LoginScreen()));},
                child: Text('Signup'),
              ),
            ],
          ),
        ],
      ),
    );

  }
}