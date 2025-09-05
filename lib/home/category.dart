import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class Category extends StatefulWidget {
  Category({super.key});
  @override
  State< Category> createState() => _CategoryState();
}

class _CategoryState extends State< Category> {
  List<String>category=[
    "Hand Bag",
    "Jewellery",
    "FootWear",
    "Dress",
    "shose"
  ];
  int selecteditem=0;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: SizedBox(
        height: 25,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
        itemCount: category.length
        ,itemBuilder: (context,index)=>
        GestureDetector(
        onTap: (){
          setState(() {
            selecteditem=index;
          });
        },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child:
               Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   Expanded(
                     child: Text(category[index],
                               style: TextStyle(
                        fontWeight: FontWeight.bold,
                               color: Colors.black54,
                               fontSize: 18,),),
                   ),

                   Container(
                     margin: EdgeInsets.only(top: 5),
                     height: 2,
                     width: 30,
                     color:selecteditem==index? Colors.black:Colors.transparent,
                   )
                 ],
               ),
            ),
        ),
        ),
      ),
    ); }}
