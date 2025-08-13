import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProviderPage with ChangeNotifier {

  final nameController=TextEditingController();
  final emailController=TextEditingController();
  final passwordController=TextEditingController();

  var name="";
  var email="";

  Future<bool> cheklogin() async {
    var sharepref= await SharedPreferences.getInstance();
    var Status= sharepref.getBool("log_status_key");
    return Status??false;
  }

  getProfile()async{
    var sharedPref =await SharedPreferences.getInstance();
    name = sharedPref.getString("name_key")??"";
    email = sharedPref.getString("email_key")??"";
    notifyListeners();
  }



  Future<bool> loginNow()async {
    var sharepref = await SharedPreferences.getInstance();

     name = sharepref.getString("name_key") ?? "";
    email = sharepref.getString("email_key") ?? "";
    var password = sharepref.getString("password_key");
    if (email == emailController.text.toString() &&
        password == passwordController.text.toString()) {
      sharepref.setBool("log_status_key", true);
      return true;
    } else {
      return false;
    }
  }
   registerNow() async {
     var sharedPref =await SharedPreferences.getInstance();
     sharedPref.setString("name_key", nameController.text.toString());
     sharedPref.setString("email_key", emailController.text.toString());
     sharedPref.setString("password_key", passwordController.text.toString());


   }


  }

