import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'accontscreen_Body.dart';

class Profilemenu extends StatelessWidget {
  String text;
 final Icon icon;
  final VoidCallback press;
   Profilemenu({super.key,
  required this.press,
  required this.text,
 required this.icon
  });
  @override
  Widget build(BuildContext context) {
    return  Container(
        height: 60,
        decoration: BoxDecoration(
            color: Color(0xFFFFF2F8),
            borderRadius: BorderRadius.circular(50)
        ),
        child: Container(
          margin: EdgeInsets.all(10),
          child: Row(
            children: [
              SizedBox(
                height: 20,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5,
                      vertical: 2),
                  child:  Icon(Icons.person),
                ),
              ),

              SizedBox(width: 10,),
              Expanded(
                child: Text(text,
                  style: TextStyle(
                    color: Colors.black,
                  ),),),
              IconButton(onPressed:press,
                icon: Icon(Icons.arrow_forward_ios,size: 15,),)
            ],),
        ),);
  }
}
