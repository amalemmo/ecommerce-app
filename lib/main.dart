import 'package:ecommerce/signup_screen/signup_screen.dart';
import 'package:ecommerce/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'addtocart/AddToCart.dart';
import 'home/cart_screen.dart' show Addtocart;
import 'home/home_screen.dart';
import 'home/hometap.dart';
import 'home/profile/account_screen.dart';
import 'login/login_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const Fruitsmarket());
}

class Fruitsmarket extends StatefulWidget {
  const Fruitsmarket({super.key});

  @override
  State<Fruitsmarket> createState() => _FruitsmarketState();
}

class _FruitsmarketState extends State<Fruitsmarket> {
  @override
  void initState() {
    FirebaseAuth.instance
        .authStateChanges()
        .listen((User? user) {
      if (user == null) {
        print('==================User is currently signed out!');
      } else {
        print('=======================User is signed in!');
      }
    });
    super.initState();
  }
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: ThemeData(fontFamily: 'Poppins'),
      home:( FirebaseAuth.instance.currentUser==null
          &&FirebaseAuth.instance.currentUser!.emailVerified)?LoginScreen():SplashScreen(),
      debugShowCheckedModeBanner: false,
      routes: {
        LoginScreen.routeName:(context)=>LoginScreen(),
        SignupScreen.routeName:(context)=>SignupScreen(),
        Hometap.routeName:(context)=>Hometap(),
        Homescreen.routeName:(context)=>Homescreen(),
        Addtocart.routeName:(context)=>Addtocart(),
        Accountscreen.routeName:(context)=>Accountscreen(),
        SplashScreen.routeName:(context)=> SplashScreen(),
      },
    );
  }
}
