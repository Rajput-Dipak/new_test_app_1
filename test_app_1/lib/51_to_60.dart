


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_app_1/501_custom_textstyle.dart';
import 'package:test_app_1/502_custom_sizebox.dart';
import 'package:fluttertoast/fluttertoast.dart';

class FiftyOneToSixtyWidgetsExample extends StatefulWidget{
  @override
  State<FiftyOneToSixtyWidgetsExample> createState() {
    // TODO: implement createState
    return FiftyOneToSixtyWidgetsExampleState();
  }
}

class FiftyOneToSixtyWidgetsExampleState extends State<FiftyOneToSixtyWidgetsExample>{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("51 to 60 Widgets Example"),
        backgroundColor: Colors.indigo,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            customSizeBox(customHeight: 11),


            Text("51  Alignment widget is used to align it's child to a specific posotion", style: customTextStyle(),),
            Container(
              height: 200,
              width: 200,
              color: Colors.teal,
              child: Align(
                // alignment: Alignment.topLeft,

                alignment: Alignment(.04, 0.6),
                child: Text("Alignment wid  get"),
              ),
            ),



            SizedBox(height: 111,),
            Text("52  Spacer widget is used for filll the abilable space between widgets", style: customTextStyle(),),
            SizedBox(height: 50,),

            Container(
              height: 200,
              width: 300,
              color: Colors.white,

              child: Column(
                children: [
                  Text("Spacer"),
                  Spacer(
                    flex: 2,
                  ),
                  Text("Used for"),
                  Spacer(
                    flex: 1,
                  ),
                  Text("avialable space"),
                ],
              ),
            ),




            SizedBox(height: 111,),
            Text("53  LimiteBox is used to Control max and min height and width of it's child widget", style: customTextStyle(),),
            Container(
              height: 300,
              width: double.infinity,
              color: Colors.white,

              child: LimitedBox(
                maxHeight: 100,
                maxWidth: 11,
                child: Column(
                  children: [
                    Text("Child 1"),
                    Text("Child 2"),
                    Text("Child 2"),
                    Text("Child 2"),
                    Text("Child 2"),
                    Text("Child 2"),
                    Text("Child 2"),
                    Text("Child 2"),
                    Text("Child 2"),
                    Text("Child 2"),
                    Text("Child 2"),

                  ],
                ),
              ),


            ),

            ConstrainedBox(
                constraints: BoxConstraints(
              maxHeight: 120,
              maxWidth: 132
            ),

              child: Container(
                height: 423,
                width: 442,
                color: Colors.red,
              ),
            ),



            SizedBox(height: 100,),
            Text("54  Intrinsic height and width are used to give similar height and width of it's child, which have unbounded height and width like row , column list etc", style: customTextStyle(),),
            SizedBox(height: 50),


            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,

                children: [
                  Container(
                    height: 100,
                    width: 70,
                    color: Colors.greenAccent,
                  ),
                  Container(
                    height: 260,
                    width: 50,
                    color: Colors.pink,
                  ),
                  Container(
                    height: 50,
                    width: 110,
                    color: Colors.teal,
                  ),
                ],
              ),
            ),




            SizedBox(height: 100,),
            Text("55 Dismissible Widget", style: customTextStyle(),),
            SizedBox(height: 50,),

            Dismissible(
              key: Key("1"),

              background: Center(child: Text("This is Baground")),
              secondaryBackground: Text("This is secondry Baground"),
              direction: DismissDirection.horizontal,
              resizeDuration: Duration(seconds: 4),

              onDismissed: (direction){

                debugPrint("widget Dismissed");
              },

              confirmDismiss: (direction) async {
                return await showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text("Delete?"),
                    content: Text("Are you sure?"),
                    actions: [
                      TextButton(
                        child: Text("Cancel"),
                        onPressed: () => Navigator.of(context).pop(false),
                      ),
                      TextButton(
                        child: Text("Yes"),
                        onPressed: () => Navigator.of(context).pop(true),
                      ),
                    ],
                  ),
                );
              },

              child: Container(
                height: 100,
                width: 400,
                color: Colors.yellow,
              ),
            ),

            SizedBox(height: 100,),

            SizedBox(height: 50,),

            Dismissible(
              key: Key("2"),
              child: Container(
                height: 100,
                width: 400,
                color: Colors.yellow,
              ),
            ),



            SizedBox(height: 100,),
            Text("56  ShaderMask widget is used to apply gradient of any widget", style: customTextStyle(),),
            SizedBox(height: 50,),


            ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: (myValues){
                return LinearGradient(
                    begin: Alignment.topLeft,
                    colors: [
                      Colors.teal,
                      Colors.red,
                      Colors.greenAccent
                    ]
                ).createShader(myValues);
              },

              child: Text("ShaderMask", style: TextStyle(fontSize: 66, fontWeight: FontWeight.bold),),
            ),





            SizedBox(height: 100,),
            Text("57 Transform Widget is used to rotate, Scale and align a specific position to it's child"),
            SizedBox(height: 50,),
            Text("TransForm.Rotate widget"),
            SizedBox(height: 50,),

            Transform.rotate(
              alignment: Alignment.center,
              angle: 0.6, // Rotate almost 90 degree which provide in radian
              origin: Offset(0, 0),
              child: Container(
                height: 200,
                width: 200,
                color: Colors.blue,
              ),
            ),


            SizedBox(height: 100,),
            Text("TransForm.Scale widget"),

            Transform.scale(

               // scaleX: 3,
               // scaleY: 0.9, // provide in gradian
              scale: 1.0,
              child:  Container(
                height: 100,
                width: 100,
                color: Colors.teal,
              ),
            ),



            SizedBox(
              height: 100,
            ),
            Text("TransForm.Transform is used to set the position of it's child widget in  x or y direction"),
            SizedBox(height: 50,),

            Container(
              height: 400,
              width: 400,
              color: Colors.deepPurple,
              child: Transform.translate(
                offset: Offset(33, 111),
                child: Text("Transform.translate",
                  style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                      color: Colors.yellow
                  ),),
              ),
            ),

            SizedBox(height: 150,),
            Text("58 AboutDialog is used to show the information about app, like verison, name, logo, licence etc", style: customTextStyle(),),
            SizedBox(height: 50,),

            ElevatedButton(onPressed: (){
              showAboutDialog(
                  context: context,
                  applicationName: "AboutDialog",
                  applicationIcon: FlutterLogo(),
                  applicationVersion: "1.0",


                  children: [

                    Text("Child1"),
                    Icon(Icons.face),
                    Text("Child2"),
                  ]
              );
            },
                child: Text("Show AboutDialog")
            ),





            SizedBox(height: 100,),
            Text("59  SnackBar is used to show pop-up message for sort time", style: customTextStyle(),),
            SizedBox(height: 50,),


            ElevatedButton(onPressed: (){
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: Colors.teal,
                    elevation: 22,
                    //margin: EdgeInsets.all(22),
                    padding: EdgeInsets.all(12),

                    showCloseIcon: true,
                    dismissDirection: DismissDirection.horizontal,
                    clipBehavior: Clip.antiAlias,
                    action: SnackBarAction(
                        label: "Action",
                        onPressed: (){
                          debugPrint("SnackBar Action printed");
                        }
                    ),

                    behavior: SnackBarBehavior.fixed,
                    //shape:
                    //width: 222,
                    content: Text("Item deleted"),
                    duration: Duration(seconds: 3),
                  )
              );
            },
                child: Text("ShowSnackBar")
            ),




            SizedBox(height: 100,),
            Text("60 Showing flutter Tost message", style: customTextStyle(),),
            SizedBox(height: 50,),



            ElevatedButton(
              onPressed: () {
                Fluttertoast.showToast(
                  msg: "Hello, this is a Flutter Toast!",
                  toastLength: Toast.LENGTH_SHORT,       // or Toast.LENGTH_LONG
                  gravity: ToastGravity.BOTTOM,          // TOP, CENTER, BOTTOM
                  timeInSecForIosWeb: 1,
                  backgroundColor: Colors.black54,
                  textColor: Colors.white,
                  fontSize: 16.0,
                );
              },
              child: Text("Show Toast"),
            ),



            customSizeBox(customHeight: 555),
          ],
        ),
      ),
    );
  }
}