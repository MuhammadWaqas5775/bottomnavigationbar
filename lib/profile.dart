import 'package:flutter/material.dart';
class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.pop(context);
      },
      child: Scaffold(
      body: Center(
        child: Text("Favourites",style: TextStyle(fontSize: 50),),

      ),
      ),
    );
  }
}