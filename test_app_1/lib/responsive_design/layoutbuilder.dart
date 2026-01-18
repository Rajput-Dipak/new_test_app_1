//import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ResponsiveWithLayoutBuilder extends StatefulWidget {
  @override
  State<ResponsiveWithLayoutBuilder> createState() {
    // TODO: implement createState
    return ResponsiveWithLayoutBuilderState();
  }
}

class ResponsiveWithLayoutBuilderState
    extends State<ResponsiveWithLayoutBuilder> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, boxconstraints) {
          double screenMaxHeight = boxconstraints.maxHeight;
          double screenMaxWidth = boxconstraints.maxWidth;
          if (screenMaxWidth <= 600) {
            return LayoutBuilderMobileView();
          } else if (screenMaxWidth <= 1200) {
            return LauoutBuilderTabView();
          } else {
            return Text("DESKTOP");
          }
        },
      ),
    );
  }
}




class LayoutBuilderMobileView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("M O B I L E"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),

      body: LayoutBuilder(
        builder: (context, boxconstrainst) {
          double screenMaxHeight = boxconstrainst.maxHeight;
          double screenMaxWidth = boxconstrainst.maxWidth;

          return SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: screenMaxHeight * 0.3,
                  width: screenMaxWidth * 0.5,
                  color: Colors.blue,
                ),
                SizedBox(height: screenMaxHeight * 0.1),
                Container(
                  height: screenMaxHeight * 0.3,
                  width: screenMaxWidth * 0.5,
                  color: Colors.green,
                ),
                SizedBox(height: screenMaxHeight * 0.1),
                Container(
                  height: screenMaxHeight * 0.3,
                  width: screenMaxWidth * 0.5,
                  color: Colors.tealAccent,
                ),

                SizedBox(height: screenMaxHeight * 0.1),
                Container(
                  height: screenMaxHeight * 0.3,
                  width: screenMaxWidth * 0.5,
                  color: Colors.teal,
                ),
            
                Text(
                  "Hey Mobile",
                  style: TextStyle(fontSize: screenMaxWidth * 0.05),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}




class LauoutBuilderTabView extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("TABVIEW", style: TextStyle(fontSize: 22),),
        backgroundColor: Colors.blueGrey,
      ),
      body: LayoutBuilder(builder: (context, boxconstraints){
        double screenMaxHeight = boxconstraints.maxHeight;
        double screenMaxWidth = boxconstraints.maxWidth;
        return SingleChildScrollView(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      height: screenMaxHeight * 0.3,
                      width: screenMaxWidth * 0.5,
                      color: Colors.blue,
                    ),
                    SizedBox(height: screenMaxHeight * 0.1),
                    Container(
                      height: screenMaxHeight * 0.3,
                      width: screenMaxWidth * 0.5,
                      color: Colors.green,
                    ),
                    SizedBox(height: screenMaxHeight * 0.1),
                    Container(
                      height: screenMaxHeight * 0.3,
                      width: screenMaxWidth * 0.5,
                      color: Colors.tealAccent,
                    ),
                
                    SizedBox(height: screenMaxHeight * 0.1),
                    Container(
                      height: screenMaxHeight * 0.3,
                      width: screenMaxWidth * 0.5,
                      color: Colors.teal,
                    ),
                
                
                  ],
                ),
              ),
              SizedBox(width: screenMaxWidth * 0.03,),
              Column(
                children: [

                  Text("Tab", style: TextStyle(fontSize: screenMaxWidth * 0.1),),
                  Container(
                    height: screenMaxWidth * 0.7,
                    width: screenMaxWidth * 0.4,
                    color: Colors.teal,
                  ),


                  // Container(
                  //   child: Expanded(child: Text("hey")),
                  // )
                ],
              )
            ],
          ),
        );
      }),
    );
  }
}