import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_app_1/501_custom_textstyle.dart';
import 'package:test_app_1/502_custom_sizebox.dart';

class MappingListIntoWidgets extends StatefulWidget {
  @override
  State<MappingListIntoWidgets> createState() {
    // TODO: implement createState
    return MappingListIntoWidgetsState();
  }
}

class MappingListIntoWidgetsState extends State<MappingListIntoWidgets> {
  var myArrayListData = [
    "Joney Since",
    "Miya Didi",
    "Soney Liyoney",
    "Dipak",
    "Suraj",
    "Raj",
    "Binay",
    "Mohan",
    "Rockey",
    "Rabi Bhosadi Wala",
    "KP mother Ducker",
    "Lauro",
    "Sutri",
  ];

  List myMapData = [
    {'name': 'Joney Since', 'phone': 443348383832, 'unread': 33},

    {'name': 'Miya didi', 'phone': 444444444, 'unread': 55},
    {'name': 'Sunny lioney', 'phone': 9993434343, 'unread': 88},

    {'name': 'Harsh', 'phone': 111114322222, 'unread': 22},

    {'name': 'Pawan', 'phone': 674345343423, 'unread': 11},

    {'name': 'Suresh', 'phone': 350000004333, 'unread': 33},

    {'name': 'Wkwal', 'phone': 9900023232322, 'unread': 21},

    {'name': 'Rajesh', 'phone': 84637383733, 'unread': 29},

    {'name': 'Bipensir', 'phone': 6453453245345, 'unread': 42},

    {'name': 'Raghaw', 'phone': 564543347423435, 'unread': 72},
  ];

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Mapping list into Widgets", style: customTextStyle()),
        backgroundColor: Colors.teal,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            customSizeBox(customHeight: 22),
            Text(
              "1. if we want to build simi lar ui pattern with diffirent content, then we map our list data with map function,  map function iterata over list and give the data of each index one by one",
              style: customTextStyle(),
            ),

            customSizeBox(customHeight: 11),

            Container(
              height: 555,
              color: Colors.blueGrey.shade300,
              child: ListView(
                children:
                    myArrayListData.map((valueFromList) {
                      return Padding(
                        padding: EdgeInsets.all(11),
                        child: Container(
                          color: Colors.tealAccent,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(valueFromList),
                          ),
                        ),
                      );
                    }).toList(),
              ),
            ),

            customSizeBox(customHeight: 111),
            Container(
              height: 555,
              // color: Colors.green.shade300,
              child: ListView(
                children: myMapData.map((myMapData){
                  return ListTile(
                    leading: Icon( Icons.person),
                    title: Text(myMapData['name'].toString()),
                    subtitle: Text(myMapData['phone'].toString()),
                    trailing: CircleAvatar(
                      radius: 13,
                      child: Text(myMapData['unread'].toString()),
                    ),
                  );
                }).toList(),
              ),
            ),


            customSizeBox(customHeight: 555),
          ],
        ),
      ),
    );
  }
}
