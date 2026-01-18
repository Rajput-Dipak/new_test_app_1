import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DrawerAndEndDrawer extends StatefulWidget {
  State<DrawerAndEndDrawer> createState() {
    // TODO: implement createState
    return DrawerAndEndDrawerState();
  }
}

class DrawerAndEndDrawerState extends State<DrawerAndEndDrawer> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.teal),
      drawer: SafeArea(
        bottom: false,
        top: true,
        child: Drawer(
          backgroundColor: Colors.teal,
          child: Container(
            color: Colors.teal,
            height: 222,
            width: 222,
            child: Column(
              children: [

                Padding(
                  padding: const EdgeInsets.only(top: 8.0, left: 220 ),
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                      //Get.off(context);
                    },
                    icon: Icon(Icons.cancel, size: 40),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
