import 'package:ecommerce/addtocart/cart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/home/itemmodel.dart';
import 'package:ecommerce/addtocart/CartItemCard.dart';
import 'package:ecommerce/details/detailsscreen_body.dart';

class addtocartBody extends StatefulWidget {
  addtocartBody({super.key,});

  @override
  State<addtocartBody> createState() => _addtocartBodyState();
}

class _addtocartBodyState extends State<addtocartBody> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ListView.builder(
      itemCount: democart.length
      ,itemBuilder: (context,index)=>
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Dismissible(
              direction: DismissDirection.endToStart,
                key:Key(democart[index].itemmodel.id.toString()),
                background: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                      color: Color(0xFFFFE6E6),
                      borderRadius: BorderRadius.circular(15)),
                  child: Row(children: [
                    Spacer(),
                    Icon(Icons.delete)
                  ],),
                ),
                onDismissed: (direction){
                setState(() {
                  democart.removeAt(index);
                });
                },
                child: Cartitemcard(cart:democart[index],)),
          ),),
    ) ;}}