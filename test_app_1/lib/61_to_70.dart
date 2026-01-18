

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_app_1/501_custom_textstyle.dart';
import 'package:test_app_1/502_custom_sizebox.dart';

class SixtyOneToSeventyWidgetsExample extends StatefulWidget{
  @override
  State<SixtyOneToSeventyWidgetsExample> createState() {
    // TODO: implement createState
    return SixtyOneToSeventyWidgetsExampleState();
  }
}

class SixtyOneToSeventyWidgetsExampleState extends State<SixtyOneToSeventyWidgetsExample>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("61 to 70 Widgets Examople"),
        backgroundColor: Colors.red,
      ),


      body: SingleChildScrollView(
        child: Column(
          children: [
            customSizeBox(customHeight: 11),
            Text("61  ", style: customTextStyle(),)
          ],
        ),
      ),
    );
  }
}