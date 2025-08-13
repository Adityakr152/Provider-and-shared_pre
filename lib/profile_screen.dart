import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_login_sinup/RegisterScreen.dart';
import 'package:provider_login_sinup/provider_page.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<ProviderPage>(context, listen: false).getProfile();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text("Profile Page"),backgroundColor: Colors.blueAccent,),
        floatingActionButton: FloatingActionButton(onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterScreen(),));
        },child: Icon(Icons.add),
        ),
        body: Column(
          children: [
            Consumer<ProviderPage>(builder: (context, value, child) {
              return Text(value.name,style: TextStyle(fontSize: 20),);
            },),
            Consumer<ProviderPage>(builder: (context, value, child) {
              return Text(value.email,style: TextStyle(fontSize: 20));
            },)
          ],
        ),
      ),
    );
  }
}