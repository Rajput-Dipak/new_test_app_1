import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_app_1/501_custom_textstyle.dart';
import 'package:test_app_1/502_custom_sizebox.dart';

class OneToTenWidgetsExample extends StatefulWidget {
  @override
  State<OneToTenWidgetsExample> createState() {
    // TODO: implement createState
    return OneToTenWidgetsExampleState();
  }
}

class OneToTenWidgetsExampleState extends State<OneToTenWidgetsExample> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("1 to 10 Widgets example"),
        backgroundColor: Colors.teal,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            customSizeBox(customHeight: 10),
            Text(
              "  1  Container Widgets -------------------",
              style: customTextStyle(),
            ),

            customSizeBox(customHeight: 50),

            Container(
              height: 200,
              width: 300,
              padding: EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.black, width: 5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange,
                    blurRadius: 12,
                    spreadRadius: 5,
                  ),
                ],
                gradient: LinearGradient(
                  colors: [Colors.teal, Colors.tealAccent],
                ),
              ),

              child: Center(child: Text("Hell0", style: customTextStyle())),
            ),

            customSizeBox(customHeight: 111),
            Text("2  Text Widget ---------------", style: customTextStyle()),
            customSizeBox(customHeight: 11),

            Text(
              "Flutter Engineer",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                backgroundColor: Colors.tealAccent,
                letterSpacing: 5,
                wordSpacing: 55,
              ),
            ),

            customSizeBox(customHeight: 111),
            Text("3  TextButton widget ------------", style: customTextStyle()),
            customSizeBox(customHeight: 11),

            TextButton(
              onPressed: () {},
              onLongPress: () {},
              autofocus: false,

              child: Text("TextButton", style: customTextStyle()),
            ),


            customSizeBox(customHeight: 111),
            Text("4  Elevated Button -----------", style: customTextStyle(),),
            customSizeBox(customHeight: 11),

            ElevatedButton(
              child: Text("Eleveted button"),
              onPressed: () {
                print("Eleveted button Tapped");
              },
              onLongPress: () {
                print("this is longedPress called");
              },
              // style: ButtonStyle(
              //   backgroundColor: Colors.teal,
              // ),
            ),



            customSizeBox(customHeight: 111),
            Text("5  OutLinedButton ---------", style: customTextStyle(),),
            customSizeBox(customHeight: 11),

            OutlinedButton(onPressed: (){},
                child: Text("OutLinedButton", style: customTextStyle(),)),


            customSizeBox(customHeight: 111),
            Text("6  image use case(asset.image) -----------", style: customTextStyle(),),
            customSizeBox(customHeight: 11),
            Container(
              height: 300,
              width: 400,
              child: Image.asset("assets/gibley1.png", fit: BoxFit.fill,),
            ),





            customSizeBox(customHeight: 111),
            Text("7  Row widget ------------", style: customTextStyle(),),
            customSizeBox(customHeight: 11),
        Container(
          height: 150,
          width: 400,
          color: Colors.green.shade100,
          child: Row(
            spacing: 22,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("A", style: customTextStyle(),),
              Text("B", style: customTextStyle()),
              Text("C", style: customTextStyle()),


            ],
          ),
        ),
            customSizeBox(customHeight: 111),
            Text("8  Column widget ------------", style: customTextStyle(),),
            customSizeBox(customHeight: 11),
        Container(
          height: 350,
          width: 400,
          color: Colors.purple,
          child: Column(
            spacing: 22,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("A", style: customTextStyle(),),
              Text("B", style: customTextStyle()),
              Text("C", style: customTextStyle()),


            ],
          ),
        ),


            customSizeBox(customHeight: 111),
            Text("9  InkWell widget ---------", style: customTextStyle(),),
            customSizeBox(customHeight: 11),

            InkWell(
              onLongPress: (){
                debugPrint("InkWell Called here-----");
              },
              onTap: (){
                debugPrint("-------=========7erqweew================");
              },

              child: Container(
                height: 100,
                  width: 100,
                color: Colors.blueGrey,
              ),
            ),


            customSizeBox(customHeight: 111),
            Text("10  SingleChildScrollView ----------", style: customTextStyle(),),
            customSizeBox(customHeight: 11),

            Container(
              height: 200,
                width: double.infinity,
                color: Colors.green.shade300,

              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Container(
                      height: 150,
                      width: 200,
                      color: Colors.purple,
                    ),Container(
                      height: 100,
                      width: 200,
                      color: Colors.green,
                    ),Container(
                      height: 150,
                      width: 100,
                      color: Colors.blueGrey,
                    ),Container(
                      height: 100,
                      width: 100,
                      color: Colors.blue,
                    ),
                
                
                  ],
                ),
              ),
            ),



            customSizeBox(customHeight: 500),
          ],
        ),
      ),
    );
  }
}
