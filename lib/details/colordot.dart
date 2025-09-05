import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/home/itemmodel.dart';

import 'package:ecommerce/details/detailsscreen_body.dart';

class Colordot extends StatelessWidget {
  Colordot({super.key,required this.itemmodel,
  this.color,
  this.isSelected=false});
  Itemmodel itemmodel;
  final Color? color;
  bool isSelected;


  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: EdgeInsets.all(2.5),
      margin: EdgeInsets.only(top: 5,
          right: 5),
      height: 24,
      width: 24,
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
              color: isSelected ? color! : Colors.transparent,
          )
      ),
      child: DecoratedBox(decoration: BoxDecoration(
          color: color!,
          shape: BoxShape.circle
      )),
    );}}