import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/home/itemmodel.dart';
class Cart{
  Itemmodel itemmodel;
  int numOfItem;
  Cart({
    required this.itemmodel,
  required this.numOfItem,
  }
  );}
List<Cart> democart=[
  Cart( itemmodel:listitems[0], numOfItem: 2),
  Cart( itemmodel:listitems[1], numOfItem: 1),
  Cart( itemmodel:listitems[3], numOfItem: 1)
];