import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_login_sinup/provider_page.dart';

import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<ProviderPage>(context,listen: false);
    return SafeArea(child: Scaffold(
      appBar: AppBar(title: Text("RegisterScreen"),backgroundColor: Colors.blueAccent,),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 30,),
            Container(
              width: double.infinity,
              height: 350,
              color: Colors.blueAccent,
              child: Column(
                children: [
                  SizedBox(height: 20,),
                  SizedBox(

                    width: 350,
                    height: 60,
                    child: TextField(
                      controller:provider.nameController,
                      decoration: InputDecoration(hintText: "Enter name",border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                    ),
                  ),

                  SizedBox(
                    width: 350,
                    height: 60,
                    child: TextField(
                      controller: provider.emailController,
                      decoration: InputDecoration(hintText: "Enter email",border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                    ),
                  ),

                  SizedBox(
                    width: 350,
                    height: 60,
                    child: TextField(
                      controller: provider.passwordController,
                      decoration: InputDecoration(hintText: "Enter password",border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                    ),

                  ),
                  SizedBox(height: 30,),
                  Container(
                    height: 60,width: 200,
                    child: ElevatedButton(onPressed:  () {
                      provider.registerNow();
                      Navigator.push(context, MaterialPageRoute(builder: (context) =>LoginScreen() ,));

                    }, child: Text("Register Screen")),
                  ),
                  TextButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                  }, child: Text("Already  have an account? Login"))




                ],
              ),
            )
          ],
        ),
      ),
    ));
  }
}
