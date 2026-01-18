

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_app_1/501_custom_textstyle.dart';
import 'package:test_app_1/502_custom_sizebox.dart';

class UserInputUsingTextField extends StatefulWidget{
  @override
  State<UserInputUsingTextField> createState() {
    // TODO: implement createState
    return UserInputUsingTextFieldState();
  }
}

class UserInputUsingTextFieldState extends State<UserInputUsingTextField>{
  TextEditingController emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(

      appBar: AppBar(
        title: Text("User Input Using TextField"),
        backgroundColor: Colors.teal,
      ),

      body: Column(
       mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          customSizeBox(customHeight: 22),

         Container(
           width: 300,
           child:  TextField(
             controller: emailController,
           ),
         ),

          customSizeBox(customHeight: 22),
          ElevatedButton(onPressed: (){
            debugPrint("===============" + emailController.toString());
          },
              child: Text("Print Email", style: customTextStyle(),))
        ],
      ),
    );
  }
}