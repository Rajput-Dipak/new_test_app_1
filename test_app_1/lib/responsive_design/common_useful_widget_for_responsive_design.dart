import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CommonUsefulWidgetForResponsiveDesign extends StatefulWidget {
  @override
  State<CommonUsefulWidgetForResponsiveDesign> createState() {
    // TODO: implement createState
    return CommonUsefulWidgetForResponsiveDesignState();
  }
}

class CommonUsefulWidgetForResponsiveDesignState
    extends State<CommonUsefulWidgetForResponsiveDesign> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Responsive Design Wisgets"),
        backgroundColor: Colors.blueGrey,
      ),

      // Expanded Widget use only inside Row, Column and flex Widget
      //it take all avilable space and expand fully by default

      // body: Column(
      //   children: [
      //     Text("hey"),
      //     Expanded(
      //       flex: 1,
      //       child: Container(
      //           height: 111,
      //           width: 222,
      //           child: Text("Expanded"), color: Colors.blue),
      //     ), Expanded(
      //       flex: 2,
      //       child: Container(
      //           height: 111,
      //           width: 222,
      //           child: Text("Expanded"), color: Colors.teal),
      //     ),
      //
      //     Text("Hello")
      //   ],
      // ),



      // Flexible widget is similar to Expanded but it take only space that it's child
      // is required, not all space like Expanded
      // body: Column(
      //   children: [
      //     Flexible(
      //
      //         child: Container(
      //           child: Text(""" hey i am dipak
      //           from laha
      //           i want to go mela"""),
      //              color: Colors.blue)),
      //
      //     Expanded(
      //         //flex: 5,
      //         child: Container(color: Colors.blueGrey)),
      //   ],
      // ),



      // Aspect ration give space to it's child on the basis of given ration width/height
      // it not depend on screen size
      // body: Center(
      //   child: AspectRatio(aspectRatio: 5/2,
      //   child: Container(color: Colors.green,),),
      // ),




      // Wrap widget similar to Row and Column but the diffirence is when chuldreen of wrap
      // widget is not adjust then it go to next line and adjust properly

      // body: Wrap(
      //   spacing: 1,
      //   runSpacing: 3,
      //   children: [
      //     Container(
      //       height: 111,
      //       width: 111,
      //       color: Colors.pink,
      //     ),
      //     Container(
      //       height: 111,
      //       width: 111,
      //       color: Colors.lightGreenAccent,
      //     ),
      //     Container(
      //       height: 111,
      //       width: 111,
      //       color: Colors.orange,
      //     ),
      //     Container(
      //       height: 111,
      //       width: 111,
      //       color: Colors.purpleAccent,
      //     ),
      //     Container(
      //       height: 111,
      //       width: 111,
      //       color: Colors.teal,
      //     ),
      //     Container(
      //       height: 111,
      //       width: 111,
      //       color: Colors.blueGrey,
      //     ),
      //
      //
      //   ],
      // ),



        //it makes sure that the child fits nicely inside the parent box without overflowing.
        // It automatically resizes (scales up or down) the child to make it fit perfectly.
       // body:  Column(
       //   children: [
       //     Container(
       //       width: 100,
       //       height: 100,
       //       color: Colors.blue,
       //       child: Text(
       //         "Flutter is amazing!",
       //         style: TextStyle(fontSize: 30),
       //       ),
       //     ),
       //     SizedBox(height: 11,),
       //
       //     Container(
       //        width: 100,
       //        height: 100,
       //        color: Colors.blue,
       //        child: FittedBox(
       //          fit: BoxFit.contain,
       //          child: Text(
       //            "Flutter is amazing!",
       //            style: TextStyle(fontSize: 30),
       //          ),
       //        ),
       //      ),
       //
       //     SizedBox(height: 21,),
       //     Container(
       //       width: 200,
       //       height: 100,
       //       color: Colors.black12,
       //       child: FittedBox(
       //         fit: BoxFit.cover,
       //         // fit: BoxFit.none,
       //         child: Image.asset('assets/gibley1.png'),
       //       ),
       //     )
       //
       //   ],
       // )



      body: Row(
        children: [
          Text("heloo"),
          Spacer(
            flex: 3,
          ),
          Text("hii"),
        ],
      )





















    );
  }
}
