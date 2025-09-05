import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/home/itemmodel.dart';

import 'package:ecommerce/details/detailsscreen_body.dart';

class Checkourcard extends StatelessWidget {
  Checkourcard({super.key,});
  static const String routeName="details";

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15,horizontal: 30),
      height: 174,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(topLeft:
          Radius.circular(30),
              topRight: Radius.circular(30)),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                offset: Offset(0, -15),
                blurRadius: 20,
                color: Color(0xFFDADADA).withOpacity(0.15)
            )
          ]
      ),
      child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(children: [
              Container(
                padding: EdgeInsets.all(10),
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: Color(0xFFF5F6F9),
                  borderRadius: BorderRadius.circular(10)
                ),
                child: Icon(Icons.receipt),
              ),
              Spacer(),
              Text("Add voucher code"),
              SizedBox(width: 10,),
              Icon(Icons.arrow_forward_ios,size: 12,color: Colors.blueAccent,)
             ],),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              Text.rich(TextSpan(text: "Total:\n",
              children: [
                TextSpan(text: "\$337.7",
                style: TextStyle(fontSize: 16,
                color: Colors.black))
              ])),
            SizedBox(width: 50,
            child: TextButton(onPressed: (){},
                child:Text("Check Out")),)],)
          ],
        ),

    );}}