import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Progilepic extends StatelessWidget {
  const Progilepic({super.key});
  @override
  Widget build(BuildContext context) {
    return  SizedBox(
        height: 115,
        width: 115,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(
                  "image/pngtree-man-avatar-image-for-profile-png-image_13001882.png"),),
            Positioned(
              bottom: 5,
              right: -4,
              child: SizedBox(height: 46,
                width: 46,
                child: IconButton(
                    color: Color(0xFFF5F6F9),
                    onPressed: (){}, icon: Container(
                  width: 80,
                  height: 80,
                  decoration:BoxDecoration(
                      borderRadius: BorderRadius.circular(50)
                      ,border: Border.all(color: Colors.black),
                      color: Colors.white
                  ),
                  child: Icon(Icons.camera_alt,
                      color: Colors.black),
                )),),
            )
          ],
        ),) ;
  }
}
