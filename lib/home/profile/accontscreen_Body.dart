import 'package:ecommerce/home/profile/progilepic.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'Profilemenu.dart';

class AccontscreenBody extends StatelessWidget {
  const AccontscreenBody({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(15),
      child: Column(
        children: [
        Center(child: Progilepic()),
        SizedBox(height: 15,),
          Profilemenu(press: () {  }, text:
              'My Account', icon: Icon(Icons.person,
          size: 15,),),
          SizedBox(height: 20,),
          Profilemenu(press: () {  }, text:
          'Notification', icon: Icon(Icons.person,
            size: 15,),),
          SizedBox(height: 20,),
          Profilemenu(press: () {  }, text:
          'Setting', icon: Icon(Icons.person,
            size: 15,),),
          SizedBox(height: 20,),
          Profilemenu(press: () {  }, text:
          'Help Center', icon: Icon(Icons.person,
            size: 15,),),
          Profilemenu(press: () {  }, text:
          'Log Out', icon: Icon(Icons.person,
            size: 15,),),
           ])
    );
  }
}
