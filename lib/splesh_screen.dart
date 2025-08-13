import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_login_sinup/RegisterScreen.dart';
import 'package:provider_login_sinup/login_screen.dart';
import 'package:provider_login_sinup/profile_screen.dart';
import 'package:provider_login_sinup/provider_page.dart';

class SpleshScreen extends StatefulWidget {
  const SpleshScreen({super.key});

  @override
  State<SpleshScreen> createState() => _SpleshScreenState();

}

class _SpleshScreenState extends State<SpleshScreen> {
  @override
  void initState() {

    super.initState();

    checkStatus();
  }

  checkStatus()async{
    var status =await Provider.of<ProviderPage>(context, listen: false).cheklogin();
    Future.delayed(Duration(seconds: 3), () {
      if(status==true){
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => ProfileScreen(),),(route) => false,);
      }else{
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => LoginScreen(),),(route) => false,);

      }
    },);

  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Image.asset("images/splesh.jpg")
        ],),
      ),
    ));

  }
}
