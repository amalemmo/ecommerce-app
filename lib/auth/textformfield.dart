import 'package:flutter/material.dart';
class customtextformfield extends StatelessWidget {
  final String hinttext;
  final TextEditingController mycontroller;
  String?Function(String?)?validator;
 customtextformfield ({super.key,
required this.mycontroller,required this.hinttext,
required this.validator});
  @override
  Widget build(BuildContext context) {
    return  TextFormField(
      validator: validator,
      controller: mycontroller,
      decoration: InputDecoration(
          hintText: hinttext,
          hintStyle: TextStyle(fontSize: 14,
              color: Colors.grey),
          contentPadding:EdgeInsets.symmetric(vertical: 5,horizontal: 10),
          filled: true,
          fillColor: Colors.white38,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
            borderSide: BorderSide(color: Colors.black12),),
          enabledBorder: OutlineInputBorder(borderSide: BorderSide(
              color: Colors.black12),
              borderRadius: BorderRadius.circular(50))
      ),
    );
  }}