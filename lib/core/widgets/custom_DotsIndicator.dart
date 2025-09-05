import 'package:flutter/material.dart';
import 'package:dots_indicator/dots_indicator.dart';
class customDotsIndicator extends StatelessWidget {
  const customDotsIndicator ({Key?key,required this.dotsindex});
  final double ?dotsindex;
  @override
  Widget build(BuildContext context) {
    return  DotsIndicator(decorator: DotsDecorator(activeColor:Color(0xFF69A03A),
        color: Colors.transparent,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: Color(0xFF69A03A),)))
      ,dotsCount:3,
      position: dotsindex!,
    );
  }}