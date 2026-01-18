import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app_1/main.dart';

class SplashPage extends StatefulWidget {
  @override
  State<SplashPage> createState() {
    // TODO: implement createState
    return SplashPageState();
  }
}

class SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    Timer(
      Duration(seconds: 4),
          () {
        Get.off(MyHomePage());   // if you navigate with widget
        // OR
        // Get.offNamed('/Homepage'); // if you use named route
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Colors.green,

      body: Center(
        child: Text(
          "SPLASH PAGE",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
