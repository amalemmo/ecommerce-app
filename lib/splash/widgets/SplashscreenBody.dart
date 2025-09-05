import 'package:ecommerce/login/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';


class SplashScreenBody extends StatefulWidget {
  const SplashScreenBody({super.key});

  @override
  State<SplashScreenBody> createState() => _SplashScreenBodyState();
}

class _SplashScreenBodyState extends State<SplashScreenBody> with SingleTickerProviderStateMixin{
  AnimationController? animationController;
  Animation?fadingAnimation;
  @override
  void initState() {
    animationController=AnimationController(vsync:this,duration: Duration(milliseconds: 600));
    fadingAnimation=Tween<double>(begin: 0.2,end: 1).animate(animationController!);
    animationController?.repeat(reverse: true);
    gotonextscreen();
      }
@override
void dispose(){
    animationController?.dispose();
    super.dispose();
}
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Spacer(),
       AnimatedBuilder (
         animation: fadingAnimation!,
         builder: (context,_)=>Opacity(
           opacity: fadingAnimation?.value,
           child: Text("Fruit Market",
             style: TextStyle(fontSize: 52,
                 color: Colors.white,
                 fontWeight: FontWeight.w700,
                 fontFamily: 'Poppins'),),),

          ),
        Container(
            width: double.infinity,child: Image(image: AssetImage("image/—Pngtree—fresh fruit_9033423.png"),))
      ],),
    );}

  void gotonextscreen() {
Future.delayed(Duration(seconds: 3),(){
 Get.to(()=>LoginScreen(),transition: Transition.fade);
});
}}