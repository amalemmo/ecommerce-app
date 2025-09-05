import 'package:flutter/cupertino.dart';

class CustomButton extends StatelessWidget {
  const CustomButton ({Key?key});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
    width: 200,
    decoration: BoxDecoration(color: Color(0xFF69A03A),
    borderRadius: BorderRadius.circular(8))
    ,
      child: Center(child: Center(
        child: Text("Next",
        style: TextStyle(fontSize: 20,
        fontWeight: FontWeight.w500),),
      ),
        ),
    );}}
