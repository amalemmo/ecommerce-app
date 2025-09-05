import 'package:ecommerce/home/body.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/home/body.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Hometap extends StatelessWidget {
  static const String routeName="hometap";
  const Hometap({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(onPressed: (){},
            icon: Icon(Icons.arrow_back)),
        actions: [
          IconButton(onPressed: (){},
              icon: Icon(Icons.search,
                color: Colors.black,)),
          IconButton(onPressed: (){},
              icon: Icon(Icons.shopping_cart,
                color: Colors.black,)),
          IconButton(onPressed: ()async{
            GoogleSignIn googleSignIn=GoogleSignIn();
            googleSignIn.disconnect();
            await FirebaseAuth.instance.signOut();
            Navigator.pushReplacementNamed(context, "login");
          },
              icon: Icon(Icons.exit_to_app,
                color: Colors.black,)),
          SizedBox(width: 20,)
        ],
      ),
      body:  HomeBody(),
    );

  }
}
