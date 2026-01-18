import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_app_1/501_custom_textstyle.dart';
import 'package:test_app_1/502_custom_sizebox.dart';
import 'package:get/get.dart';

class SafeAreaExample extends StatefulWidget {
  @override
  State<SafeAreaExample> createState() {
    // TODO: implement createState
    return SafeAreaExampleState();
  }
}

class SafeAreaExampleState extends State<SafeAreaExample> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Colors.blue,
      body: SafeArea(
        top: true, // apply padding at top? (default: true)
        bottom: true, // apply padding at bottom? (default: true)
        left: true, // apply padding at left? (default: true)
        right: true, // apply padding at right? (default: true)
        minimum: EdgeInsets.all(10), // extra minimum padding
        maintainBottomViewPadding:
            true, // keep bottom padding even when keyboard opens
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //customSizeBox(customHeight: 222),
            ElevatedButton(
              onPressed: () {},
              child: Text("Go Next Page", style: customTextStyle()),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(onPressed: () {}),
    );
  }
}

class GetHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Get Home Page here"),
        backgroundColor: Colors.teal,
      ),

      body: Column(
        children: [
          customSizeBox(customHeight: 11),
          ElevatedButton(
            onPressed: () {
              Get.toNamed('/first');
            },
            child: Text(
              "1. Go GetFirstPage able to back",
              style: customTextStyle(),
            ),
          ),

          customSizeBox(customHeight: 55),
          ElevatedButton(
            onPressed: () {
              Get.offNamed('/second');
            },
            child: Text(
              "2. Go to Second page NOT  BACK",
              style: customTextStyle(),
            ),
          ),

          customSizeBox(customHeight: 44),

          ElevatedButton(
            onPressed: () {
              Get.toNamed(
                '/third',
                arguments: {"id": 2210997285, "name": "Dipak Rajput"},
              );
            },
            child: Text(
              "3. Go Third page With Some data",
              style: customTextStyle(),
            ),
          ),
        ],
      ),
    );
  }
}

class GetFirstPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("1. First Page ", style: customTextStyle()),
        backgroundColor: Colors.tealAccent,
      ),
    );
  }
}

class GetSecondPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("2. Second page", style: customTextStyle()),
        backgroundColor: Colors.teal,
      ),
    );
  }
}

class GetThirdPage extends StatelessWidget {
  final dataFromPreviousPage = Get.arguments;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "3. Third page With Data from previous page",
          style: customTextStyle(),
        ),
        backgroundColor: Colors.blueGrey,
      ),

      body: Column(
        children: [
          customSizeBox(customHeight: 44),
          Text(
            "Id is:-  ${dataFromPreviousPage['id']}",
            style: customTextStyle(),
          ),
          Text(
            "Name is:-  ${dataFromPreviousPage['name']}",
            style: customTextStyle(),
          ),
        ],
      ),
    );
  }
}
