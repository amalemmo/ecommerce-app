import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/home/itemmodel.dart';

import 'package:ecommerce/details/detailsscreen_body.dart';

class Description extends StatelessWidget {
  Description({super.key,required this.itemmodel});
  Itemmodel itemmodel;


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(itemmodel.description,
        style: TextStyle(height: 1.5,
            fontSize: 18),),
    );}}