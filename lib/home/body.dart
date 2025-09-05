import 'package:ecommerce/home/itemmodel.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';


import 'category.dart';
import 'itemcard.dart';
import 'package:ecommerce/details/details_screen.dart';

class HomeBody extends StatelessWidget {
  static const String routeName="hometap";
  const HomeBody({super.key});
  @override
  Widget build(BuildContext context) {
    return
     Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FirebaseAuth.instance.currentUser!.emailVerified?
       Column(
         children: [
           Padding(
             padding: const EdgeInsets.symmetric(horizontal: 8.0),child:
           Text("women",style: TextStyle(
               color: Colors.black,
               fontWeight: FontWeight.bold,
               fontSize: 20
           ),),

           ),
           Category(),
           Expanded(child: Padding(
               padding: const EdgeInsets.symmetric(horizontal: 10),
               child: GridView.builder(itemCount: listitems.length,
                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                     crossAxisCount: 2,
                     childAspectRatio: 0.75),
                 itemBuilder: (context,index)=>
                     Itemcard(itemmodel: listitems[index] ,
                     ),
               )),
           )
         ],
       ):TextButton(
    onPressed: (){
      FirebaseAuth.instance.currentUser!.sendEmailVerification();
    },
    child: Text("please verify email"))
      ],
    );}}

