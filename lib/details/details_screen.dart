import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/home/itemmodel.dart';

import 'package:ecommerce/details/detailsscreen_body.dart';

class Detailsscreen extends StatelessWidget {
  Detailsscreen({super.key,required this.itemmodel});
  Itemmodel itemmodel;
  static const String routeName="details";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        elevation: 1,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back,
            color: Colors.white)),
        actions: [
          IconButton(onPressed: (){}, icon:Icon(Icons.search,
          color: Colors.white,)),
          IconButton(onPressed: (){}, icon:Icon(Icons.add_shopping_cart,
          color: Colors.white,)),
          SizedBox(width: 10,)
        ],
      ),
      body: Detailsscreen_Body(itemmodel: itemmodel),
    );}}