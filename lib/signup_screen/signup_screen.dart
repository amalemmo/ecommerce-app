
import 'package:flutter/material.dart';

import '../auth/textformfield.dart';
import 'package:ecommerce/home/hometap.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

class SignupScreen extends StatefulWidget {
  static const String routeName="Signup";

  const SignupScreen({super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController username = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState>formstate=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:Container(
        child:
        ListView(children: [
          Column(children: [Container(height: 50,),
            Container(
              width: 70,
              height: 70,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(color: Colors.grey),
              child: Image(image:  AssetImage("image/Market-PNG-Image.png"),
                height: 40,
              ) ,),
            Container(height: 20,),
            Container(
              alignment: Alignment.topRight,
              child: Form(
                key: formstate,
                child: Column(children: [
                  const  Text("Signup",style: TextStyle(fontSize: 30,
                      fontWeight: FontWeight.bold),
                      textAlign: TextAlign.left),
                  Container(height: 10,),
                  const   Text("Signup to continue using app",
                      style: TextStyle(color: Colors.grey),
                      textAlign: TextAlign.left ),
                  Container(height: 20,),
                  const  Text("USername", textAlign: TextAlign.left),
                  Container(height: 10,),
                  customtextformfield(mycontroller:username,
                      hinttext: "Enter your username",
                      validator: (val){
                        if(val==""){
                          return "cant be empty";
                        }}),
                  Container(height: 10,),
                  const  Text("Email", textAlign: TextAlign.left),
                  Container(height: 10,),
                  customtextformfield(mycontroller:email,
                      hinttext: "Enter your email",
                      validator: (val){
                        if(val==""){
                          return "cant be empty";
                        }}),
                  Container(height: 10,),
                  const Text("Password", textAlign: TextAlign.left),
                  Container(height: 10,),
                  customtextformfield(mycontroller:password,
                      hinttext: "Enter your password",
                      validator: (val){
                        if(val==""){
                          return "cant be empty";
                        }}),
                  Container(
                    margin:EdgeInsets.only(top: 10,bottom: 20),
                    alignment: Alignment.topRight,
                    child: Text("forget password",
                      style: TextStyle(fontSize: 14),),
                  ),
                  MaterialButton(
                    height: 40,
                    color: Colors.blue,
                    textColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)
                    ),
                    onPressed: ()async{
                   if(formstate.currentState!.validate()){
                     try {
                       final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
                         email: email.text,
                         password: password.text,
                       );
                       FirebaseAuth.instance.currentUser!.sendEmailVerification();
                       Navigator.of(context).pushReplacementNamed("login");
                     } on FirebaseAuthException catch (e) {
                       if (e.code == 'weak-password') {
                         AwesomeDialog(
                           context: context,
                           dialogType: DialogType.error,
                           borderSide: const BorderSide(
                             color: Colors.green,
                             width: 2,
                           ),
                           width: 280,
                           buttonsBorderRadius: const BorderRadius.all(
                             Radius.circular(2),
                           ),
                           headerAnimationLoop: false,
                           animType: AnimType.bottomSlide,
                           title: 'wrong',
                           desc: ' weak password',
                           showCloseIcon: true,

                         ).show();
                       } else if (e.code == 'email-already-in-use') {
                         AwesomeDialog(
                           context: context,
                           dialogType: DialogType.error,
                           borderSide: const BorderSide(
                             color: Colors.green,
                             width: 2,
                           ),
                           width: 280,
                           buttonsBorderRadius: const BorderRadius.all(
                             Radius.circular(2),
                           ),
                           headerAnimationLoop: false,
                           animType: AnimType.bottomSlide,
                           title: 'wrong',
                           desc: ' email is already use',
                           showCloseIcon: true,

                         ).show();
                       }
                     } catch (e) {
                       print(e);
                     }
                   }
                },
                    child: Text("Signup"),),
                  Container(height: 20,),
                  Text("Or Login",textAlign:TextAlign.center,),
                  MaterialButton(
                    height: 40,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    color: Colors.red,
                    textColor: Colors.white
                    ,onPressed: (){
                    Navigator.of(context).pushNamed('login');
                  },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center
                      ,children: [
                      Text("Signup"),
                      Image(image: AssetImage("image/683d9a1a8150ee8b29bfd25d46804605.png",),
                        width: 20,)
                    ],),),
                  Row(children: [
                    Text(" have an account?",style: TextStyle(color: Colors.orange,
                        fontWeight: FontWeight.bold),),
                    Text("Login"),
                  ],)

                ],),
              ),),
          ],)

        ],),),
    );}}