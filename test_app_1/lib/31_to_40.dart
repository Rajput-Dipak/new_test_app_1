import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_app_1/501_custom_textstyle.dart';
import 'package:test_app_1/502_custom_sizebox.dart';
import 'package:get/get.dart';

class ThirtyOneToFortyWidgetsExample extends StatefulWidget {
  @override
  State<ThirtyOneToFortyWidgetsExample> createState() {
    return ThirtyOneToFortyWidgetsExampleState();
  }
}

class ThirtyOneToFortyWidgetsExampleState
    extends State<ThirtyOneToFortyWidgetsExample> {
  bool? checkBoxValue = false;

  final List<Map<String, dynamic>> checkBoxList = [
    {"title": "CheckBox 1", "value": false},
    {"title": "CheckBox 2", "value": false},
    {"title": "CheckBox 3", "value": false},
    {"title": "CheckBox 4", "value": false},
    {"title": "CheckBox 5", "value": false},
  ];

  int timerCount = 0;

  List<String> dropDownItemsElements = <String>[
    "Kela",
    "Apple",
    "Orange",
    "Cheri",
    "Grapes",
  ];

  String selectedDropdownItem = "Kela";

  String? radioGroupValue = "male";
  String? radioListTileGroupValue = "Fuck";
  bool switchValue = false;

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("31 To 40 Widgets Example"),
        backgroundColor: Colors.blueGrey,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            customSizeBox(customHeight: 11),
            Text("31  CheckBox ------", style: customTextStyle()),

            Checkbox(
              //checkColor: Colors.green,
              value: checkBoxValue,
              onChanged: (newValue) {
                checkBoxValue = newValue;
                setState(() {});
              },
            ),

            customSizeBox(customHeight: 111),
            Text("32  CheckBoxListTile", style: customTextStyle()),

            Container(
              padding: EdgeInsets.all(22),
              height: 350,
              width: double.infinity,
              child: ListView.builder(
                itemCount: checkBoxList.length,
                itemBuilder: (context, index) {
                  return CheckboxListTile(
                    title: Text("${checkBoxList[index]['title']}"),
                    value: checkBoxList[index]['value'],
                    onChanged: (changedValue) {
                      checkBoxList[index]['value'] = changedValue;
                      setState(() {});
                    },
                  );
                },
              ),
            ),

            customSizeBox(customHeight: 111),
            Text("33   Chip -----", style: customTextStyle()),

            Chip(
              label: Text("Chip heere"),
              labelStyle: TextStyle(color: Colors.blue),
              avatar: Icon(Icons.person),

              deleteIcon: Icon(Icons.cancel, color: Colors.red),

              onDeleted: () {},

              autofocus: true,
              elevation: 1,
            ),

            customSizeBox(customHeight: 111),
            Text(
              "34  Timer.periodic function, which cal again and agian with a paricular time as we provide --------",
              style: customTextStyle(),
            ),
            ElevatedButton(
              onPressed: () {
                Timer.periodic(Duration(seconds: 1), (timer) {
                  debugPrint("Timer.periodic function called");
                  timerCount++;
                  setState(() {});
                });
              },
              child: Text("Start timmer $timerCount"),
            ),

            customSizeBox(customHeight: 111),
            Text(
              "35  Future.delay function, which execute after some time delay as we provided",
              style: customTextStyle(),
            ),

            ElevatedButton(
              onPressed: () {
                Future.delayed(Duration(seconds: 4), () {
                  debugPrint("Future.delayed called after 4 secons");
                });
              },
              child: Text("Future.delay"),
            ),

            customSizeBox(customHeight: 111),
            Text(
              "36  DropDown button, when we want to show out multiple content in small size then use Dwopdown button insted of check box ----",
              style: customTextStyle(),
            ),

            DropdownButton(
              value: selectedDropdownItem,
              items:
                  dropDownItemsElements.map((valueFromList) {
                    return DropdownMenuItem<String>(
                      value: valueFromList,
                      child: Text("$valueFromList"),
                    );
                  }).toList(),
              onChanged: (chengedValues) {
                selectedDropdownItem = chengedValues.toString();
                debugPrint("$selectedDropdownItem");
                setState(() {});
              },
            ),

            customSizeBox(customHeight: 111),

            Text(
              "37  Radio Buttons when we have small number of items -------",
              style: customTextStyle(),
            ),
            Radio(
              value: "male",
              groupValue: radioGroupValue,
              onChanged: (selectedValue) {
                radioGroupValue = selectedValue;
                debugPrint(radioGroupValue);
                setState(() {});
              },
            ),
            Radio(
              value: "female",
              groupValue: radioGroupValue,
              onChanged: (selectedValue) {
                radioGroupValue = selectedValue;
                debugPrint(radioGroupValue);
                setState(() {});
              },
            ),
            Radio(
              value: "3G",
              groupValue: radioGroupValue,
              onChanged: (selectedValue) {
                radioGroupValue = selectedValue;
                debugPrint(radioGroupValue);
                setState(() {});
              },
            ),

            RadioListTile(
              title: Text("Fuck"),
              value: "Fuck",
              groupValue: radioListTileGroupValue,
              onChanged: (newValue) {
                radioListTileGroupValue = newValue;
                debugPrint(radioListTileGroupValue);
                setState(() {});
              },
            ),
            RadioListTile(
              title: Text("Suck"),
              value: "Suck",
              groupValue: radioListTileGroupValue,
              onChanged: (newValue) {
                radioListTileGroupValue = newValue;
                debugPrint(radioListTileGroupValue);
                setState(() {});
              },
            ),

            customSizeBox(customHeight: 111),
            Text("38  Swi  tch", style: customTextStyle()),

            Switch(
              value: switchValue,
              onChanged: (newValue) {
                switchValue = newValue;
                print(switchValue);

                if (switchValue == true) {
                  Get.changeTheme(ThemeData.dark());
                } else {
                  Get.changeTheme(ThemeData.light());
                }
                setState(() {});
              },
            ),

            customSizeBox(customHeight: 111),
            Text(
              "39  InteractiveViewer are used for zoom in or zoom out funcanality of any its child widget ----",
              style: customTextStyle(),
            ),

            InteractiveViewer(
              child: Container(
                height: 200,
                width: 250,
                color: Colors.green,
                child: Image.asset('assets/gibley1.png'),
              ),
            ),


            customSizeBox(customHeight: 111),
            Text("40  ", style: customTextStyle(),),


            Text("9 AlertDialog used for showing alert box"),
            SizedBox(height: 50,),

            ElevatedButton(
              onPressed: (){
                showDialog(
                  //barrierColor: Colors.red,
                  //barrierDismissible: false,
                    barrierLabel: "F dede xxxxxxxxxxxxxxx",
                    useSafeArea: false,
                    context: context,
                    builder: (context){
                      return AlertDialog(
                        scrollable: true,
                        backgroundColor: Colors.tealAccent,
                        iconColor: Colors.yellow,
                        shadowColor: Colors.red,
                        content: Text("Content here"),
                        title: Text("this is the Title"),
                        titlePadding: EdgeInsets.only(left: 30),
                        icon: Icon(Icons.quick_contacts_dialer_outlined),

                        actions: [
                          TextButton(
                              onPressed: (){
                                Navigator.pop(context);
                              },
                              child: Text("Yes")
                          ),
                          TextButton(
                              onPressed: (){
                                Navigator.pop(context);
                              },
                              child: Text("Yes")
                          ),

                          TextButton(
                              onPressed: (){
                                //Get.back();
                                Navigator.pop(context);
                              },
                              child: Text("No")
                          ),
                          TextButton(
                              onPressed: (){
                                //Get.back();
                                Navigator.pop(context);
                              },
                              child: Text("No")
                          ),
                        ],
                      );
                    }
                );
              },
              child: Text("Show AlertDialog"),
            ),


            customSizeBox(customHeight: 500),
          ],
        ),
      ),
    );
  }
}
