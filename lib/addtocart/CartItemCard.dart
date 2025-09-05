import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/home/itemmodel.dart';
import 'package:ecommerce/details/colordot.dart';
import 'package:ecommerce/details/ColorAndSize.dart';
import 'package:ecommerce/details/description.dart';
import 'package:ecommerce/addtocart/addtocartBody.dart';
import 'package:ecommerce/addtocart/AddToCart.dart';
import 'package:ecommerce/addtocart/cart.dart';

class Cartitemcard extends StatelessWidget {
  final Cart cart;
  Cartitemcard({super.key,
  required this.cart});

  @override
  Widget build(BuildContext context) {
    Size size=MediaQuery.of(context).size;
    return  Row(children: [
      SizedBox(width: 30,
          child: AspectRatio(aspectRatio: 0.88,
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Color(0xFFF5F6F9),
                  borderRadius: BorderRadius.circular(15)
              ),
              child: Image(image: AssetImage(
                  cart.itemmodel.Image),
              ),),)),
      SizedBox(width: 30,),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start
        ,children: [
        Text(cart.itemmodel.name,
          style: TextStyle(
              fontSize: 16,
              color: Colors.black
          ),
          maxLines: 2,),
        SizedBox(height: 10,),
        Text.rich(TextSpan(
            text: "\$${cart.itemmodel.price}",
            style: TextStyle(fontWeight: FontWeight.w700,
                color: Colors.blueAccent),
            children: [
              TextSpan(text: "x${cart.numOfItem}"
                  ,style: TextStyle(color: Colors.blueAccent))
            ]
        ))
      ],)
    ],);}}