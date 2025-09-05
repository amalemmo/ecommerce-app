import 'package:ecommerce/addtocart/cart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/addtocart/addtocartBody.dart';
import 'package:ecommerce/home/itemmodel.dart';

import 'package:ecommerce/details/detailsscreen_body.dart';
import 'package:ecommerce/addtocart/CheckOurCard.dart';

class Addtocart extends StatelessWidget {
  Addtocart({super.key,});

  static const String routeName="cart";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(children: [
          Text("Your Cart",style: TextStyle(
              color: Colors.black
          ),),
          Text("${democart.length} items",style: TextStyle(
              color: Colors.black54))
        ],),
      ),
      body: addtocartBody(),
      bottomNavigationBar:Checkourcard(),
    );}}