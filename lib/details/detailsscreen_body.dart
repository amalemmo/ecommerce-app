import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/home/itemmodel.dart';
import 'package:ecommerce/details/colordot.dart';
import 'package:ecommerce/details/ColorAndSize.dart';
import 'package:ecommerce/details/description.dart';
import 'package:ecommerce/addtocart/AddToCart.dart';
import 'package:ecommerce/addtocart/addtocartBody.dart';

import '../home/cart_screen.dart';

class Detailsscreen_Body extends StatelessWidget {
  Detailsscreen_Body({super.key,required this.itemmodel});
  Itemmodel itemmodel;
  static const String routeName="details";

  @override
  Widget build(BuildContext context) {
    Size size=MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(children: [
        SizedBox(
          height: size.height,
          child: Stack(
            children: [
              Container(
                padding: EdgeInsets.only(top: 160,
                left: 20),
                height: 600,
                margin: EdgeInsets.only(top: 262),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(24),
                  topRight: Radius.circular(24))
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  Colorandsize(itemmodel: itemmodel),
                    SizedBox(height: 20,),
                    Description(itemmodel: itemmodel),
                    SizedBox(height: 60,),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 120),
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(0.8)
                      ),
                      child: TextButton(onPressed: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Addtocart()),
                        );
                      }, child: Text("add to cart",
                      style: TextStyle(color: Colors.white,
                      fontSize: 20),)),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text("Aristocratic Hand Bag",
                    style: TextStyle(color: Colors.white),),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(itemmodel.name,
                    style: TextStyle(
                      fontSize: 30,
                        color: Colors.white,
                      fontWeight: FontWeight.bold),),
                  ),
                    Padding(
                      padding: const EdgeInsets.all(2),
                      child: Row(children: [
                        RichText(text: TextSpan(children: [
                          TextSpan(text: "price\n"),
                          TextSpan(text: "\$${itemmodel.price}",
                          style: TextStyle(fontSize: 35,
                          color: Colors.black87,
                          fontWeight: FontWeight.bold))
                        ])),
                        SizedBox(width: 40,),
                        Expanded(child: Image(
                            image: AssetImage(itemmodel.Image,),
                          fit: BoxFit.fill ))
                      ],),
                    ),

                ],),
              )
            ],
          ),
        ),

      ],
      ),
    );}}