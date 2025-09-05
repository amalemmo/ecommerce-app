
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../auth/textformfield.dart';
import 'loginscreen_body.dart';
import 'package:awesome_dialog/awesome_dialog.dart';


class LoginScreen extends StatefulWidget {
  static const String routeName="login";

 const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
TextEditingController email = TextEditingController();
TextEditingController password = TextEditingController();
GlobalKey<FormState>formstate=GlobalKey<FormState>();
Future  signInWithGoogle() async {
  final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
  if(googleUser==null){
    return;
  }
  final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication;
  final credential = GoogleAuthProvider.credential(
    accessToken: googleAuth?.accessToken,
    idToken: googleAuth?.idToken,
  );
  await FirebaseAuth.instance.signInWithCredential(credential);
  Navigator.of(context).pushReplacementNamed("home");
}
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
                const  Text("login",style: TextStyle(fontSize: 30,
                  fontWeight: FontWeight.bold),
                  textAlign: TextAlign.left),
              Container(height: 10,),
                const   Text("login to continue using app",
                  style: TextStyle(color: Colors.grey),
                  textAlign: TextAlign.left ),
              Container(height: 20,),
                const  Text("Email", textAlign: TextAlign.left),
                Container(height: 10,),
                customtextformfield(mycontroller:email,
                    hinttext: "Enter your email",
                validator: (val){
                  if(val==""){
                    return "cant be empty";
                  }
                },),
                Container(height: 10,),
                         const Text("Password", textAlign: TextAlign.left),
                Container(height: 10,),
                customtextformfield(mycontroller:password,
                    hinttext: "Enter your password",
                    validator: (val){
                      if(val==""){
                        return "cant be empty";
                      }}),
                InkWell(
                  onTap: ()async{
                    if(email.text==""){
                      AwesomeDialog(
                        context: context,
                        dialogType: DialogType.info,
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
                        desc: ' الرجاء كتابة البريد الالكتروني',
                        showCloseIcon: true,
                      ).show();
                      return;
                    }
                   try{
                     await FirebaseAuth.instance.
                     sendPasswordResetEmail(email: email.text);
                     AwesomeDialog(
                       context: context,
                       dialogType: DialogType.success,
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
                       desc: ' تم ارسال رسالة إلى البريد الالكتروني',
                       showCloseIcon: true,

                     ).show();
                   }catch(e){
                     AwesomeDialog(
                       context: context,
                       dialogType: DialogType.info,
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
                       desc: 'الرجاء التأكد من أن البريد الالكتروني الذي أدخلته صحيح',
                       showCloseIcon: true,

                     ).show();
                   }
                  },
                  child: Container(
                  margin:EdgeInsets.only(top: 10,bottom: 20),
                      alignment: Alignment.topRight,
                    child: Text("forget password",
                    style: TextStyle(fontSize: 14),),
                  ),
                ),
                MaterialButton(
                  height: 40,
                color: Colors.blue,
                textColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)
                ),
                onPressed: ()async {
                    if(formstate.currentState!.validate()){
                      try {
                        final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
                            email: email.text,
                            password: password.text
                        );
                       if(credential.user!.emailVerified){
                         Navigator.pushReplacementNamed(context, "home");
                       }else{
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
                           desc: ' الرجاء التوجه إلى البريد الالكتروني للتحقق',
                           showCloseIcon: true,

                         ).show();
                       }
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'user-not-found') {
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
                            desc: ' user not found',
                            showCloseIcon: true,

                          ).show();

                        }
                        else if (e.code == 'wrong-password'){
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
                            desc: ' wrong password user',
                            showCloseIcon: true,

                          ).show();
                        }
                      }


                    }
                },
                  child: Text("login"),),
                Container(height: 20,),
                Text("Or Login",textAlign:TextAlign.center,),
                MaterialButton(
                height: 40,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                color: Colors.red,
                textColor: Colors.white
                ,onPressed: (){
                  Navigator.of(context).pushNamed('Signup');
                },
                child: Row(
                mainAxisAlignment: MainAxisAlignment.center
                ,children: [
                    Text("login"),
                MaterialButton(
                  child: Row(children: [
                    Image(image: AssetImage("image/683d9a1a8150ee8b29bfd25d46804605.png",),
                      width: 20,),
                  ],),onPressed: (){
                  signInWithGoogle();
                },
                )
                ],),),
                Row(children: [
                  Text("don't have an account?",style: TextStyle(color: Colors.orange,
                  fontWeight: FontWeight.bold),),
                  Text("Register"),

                ],)

                        ],),
            ),),
          ],)

        ],),),
    );}}