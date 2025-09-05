import 'package:ecommerce/home/itemmodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../details/details_screen.dart';
class Itemcard extends StatelessWidget {
  final Function? press;
  Itemmodel itemmodel;
   Itemcard({super.key,
  this.press,
    required this.itemmodel});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context,MaterialPageRoute(builder: (context) => Detailsscreen(itemmodel: itemmodel),));
      },
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(1),
              height: 180,
              width: 190,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16)
              ),
              child: Image(image: AssetImage(itemmodel.Image),
                height: 100,width: 200,),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 1,bottom: 2,right: 5,left: 5),
              child: Text(itemmodel.name,
                style: TextStyle(color: Colors.black54,),),
            ),
            Padding(
            padding: const EdgeInsets.only(top: 1,bottom: 2,right: 5,left: 5),
              child: Text("\$${itemmodel.price}",style: TextStyle(
                  fontWeight: FontWeight.bold
              ),),
            )
          ],
        ),
      ),
    );}}