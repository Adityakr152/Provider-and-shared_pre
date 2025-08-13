import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_login_sinup/RegisterScreen.dart';
import 'package:provider_login_sinup/profile_screen.dart';
import 'package:provider_login_sinup/provider_page.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<ProviderPage>(context,listen: false);
    return SafeArea(child: Scaffold(
      appBar: AppBar(title: Text("Login Page"),backgroundColor: Colors.blueAccent,),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 30,),
            Center(
              child: Container(
                width: 380,
                height: 350,
                color: Colors.blueGrey,
                child: Column(
                  children: [
                    SizedBox(height: 20,),
                    SizedBox(
                      width: 350,
                      height: 60,
                      child: TextField(
                        controller: provider.nameController,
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
                      child: ElevatedButton(onPressed:  () async {
                        var status=await provider.loginNow();
                        if(status){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen(),));
                        }else{
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login filled"),));
                               }


                      }, child: Text("Login")),
                    ),
                    TextButton(onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterScreen(),));
                    }, child: Text("Don't  have an account? Register"))



                  ],
                ),
              ),
            )
          ],
        ),
      ),
    ));
  }
}
