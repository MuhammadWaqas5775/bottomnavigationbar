import 'package:flutter/material.dart';
class Contacts extends StatelessWidget {
  const Contacts({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.pop(context);
      },
      child: Scaffold(
      body: Center(
        child: Text("Explore",style: TextStyle(fontSize: 50),),

      ),
      ), );
  }
}
