import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/home/itemmodel.dart';
import 'package:ecommerce/details/colordot.dart';
import 'package:ecommerce/details/detailsscreen_body.dart';

class Colorandsize extends StatelessWidget {
  Colorandsize({super.key,required this.itemmodel});
  Itemmodel itemmodel;


  @override
  Widget build(BuildContext context) {
    return   Row(children: [
      Column(
    mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("color"),
            Row(
              children: [
                Colordot(itemmodel: itemmodel,
                  color: Color(0xFF356C95),
                  isSelected: true,),
                Colordot(itemmodel: itemmodel,
                  color: Color(0xFFF8C078),),
                Colordot(itemmodel: itemmodel,
                  color: Color(0xFFA29B9B),),
              ],
            )
          ],
        ),
    SizedBox(width: 25,),

      Column(
          children: [
               RichText(text: TextSpan(children: [
                TextSpan(text: "Size\n",
                    style: TextStyle(color:Colors.black54)),
                TextSpan(text: "${itemmodel.size}cm",
                    style: TextStyle(color:
                    Colors.black,
                        fontWeight: FontWeight.w800,
                        fontSize: 24))
              ])),

          ],
        ),

    ],); }}