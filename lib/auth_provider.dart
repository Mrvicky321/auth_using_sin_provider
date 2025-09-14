import 'package:auth_using_sin_provider/login_screen.dart';
import 'package:auth_using_sin_provider/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  var nameController = TextEditingController();
  var phoneController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  String name = "";
  String email = "";
  bool obscurePassword = true;

  void login(BuildContext context)async{
    var sharePreference =await SharedPreferences.getInstance(); // object created
    var email= sharePreference.getString("email_key");
    var pass= sharePreference.getString("password_key");
    if(email == emailController.text.trim() && pass == passController.text.trim()){
      sharePreference.setBool("login_status_key", true);
      Navigator.push(context, MaterialPageRoute(builder: (context) =>ProfileScreen() ,));
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login successfully")));

    }else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login failed")));
    }
  }



  signup(BuildContext context)async {
    try {
      var sharePreference = await SharedPreferences.getInstance();
      await sharePreference.setString(
          "name_key", nameController.text.toString());
      await sharePreference.setString(
          "email_key", emailController.text.toString());
      await sharePreference.setString(
          "password_key", passController.text.toString());
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => LoginScreen(),));
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Registration Successful!")));
    }
    catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Registration failed!")));
    }
  }


  updatePasswordShowHide(){
    obscurePassword = !obscurePassword;
    notifyListeners();
  }



  getData() async {
    var sharePreference = await SharedPreferences
        .getInstance(); // object created
    name = sharePreference.getString("name_key").toString();
    email = sharePreference.getString("email_key").toString();
    notifyListeners();
  }
}