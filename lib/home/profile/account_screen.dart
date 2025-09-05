import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'accontscreen_Body.dart';

class Accountscreen extends StatelessWidget {
  const Accountscreen({super.key});
  static const String routeName="Profile";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Profile")),
      ),
      body: AccontscreenBody(),
    );
  }
}
