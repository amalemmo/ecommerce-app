import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/home/hometap.dart';
import 'package:ecommerce/home/cart_screen.dart';
import 'package:ecommerce/home/profile/account_screen.dart';

class Homescreen extends StatefulWidget {
  Homescreen({super.key});
  static const String routeName="home";

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  List<Widget>taps=[
    Hometap(),
    Addtocart(),
    Accountscreen()
  ];

  int selectedidex=0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: CupertinoColors.black,
        title: Text(" Hello With Nike",style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 23,
        ),),

      ),
      body: taps[selectedidex],
      bottomNavigationBar:BottomNavigationBar(
          backgroundColor:Colors.black ,

          unselectedItemColor: Colors.grey,
          selectedItemColor: Colors.white,
          currentIndex: selectedidex,
          onTap: (x){
            setState(() {
              selectedidex=x;
            });
          },
          items:[
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined,color: Colors.white,),label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined,color: Colors.white,),label: "Cart"),
            BottomNavigationBarItem(icon: Icon(Icons.account_circle_outlined,color: Colors.white,),label: "Profile"),

          ]
      ) ,
    );
  }
}
