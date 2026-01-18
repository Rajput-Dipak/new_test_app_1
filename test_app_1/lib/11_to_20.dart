import 'package:flutter/material.dart';
import 'package:test_app_1/501_custom_textstyle.dart';
import 'package:test_app_1/502_custom_sizebox.dart';

class ElevenToTwentyWidgetsExample extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return ElevenToTwentyWidgetsExampleState();
  }
}

class ElevenToTwentyWidgetsExampleState extends State<StatefulWidget> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("11 to 20 Widgets Example"),
        backgroundColor: Colors.amber,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            customSizeBox(customHeight: 11),
            Text("11  ListView ------", style: customTextStyle()),
            Container(
              height: 400,
              width: 500,
              color: Colors.blue,
              child: ListView(
                children: [
                  Text("ListView here", style: customTextStyle()),

                  Container(height: 200, width: 100, color: Colors.amberAccent),

                  ElevatedButton(
                    onPressed: () {},
                    child: Text("ElevatedButtonß"),
                  ),
                ],
              ),
            ),

            customSizeBox(customHeight: 111),
            Text("12  Expanded Widget", style: customTextStyle()),
            Container(
              height: 300,
              width: 500,
              color: Colors.teal,
              child: Row(
                children: [
                  Expanded(
                    flex: 4,
                    child: Container(
                      height: 150,
                      width: 150,
                      color: Colors.tealAccent,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(
                      height: 150,
                      width: 150,
                      color: Colors.purple,
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      height: 150,
                      width: 150,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),

            customSizeBox(customHeight: 111),
            Text("13  Padding  and Margin widget---------"),
            Container(
              margin: EdgeInsets.only(left: 150),
              height: 200,
              width: 250,
              color: Colors.blueGrey,
              child: Padding(
                padding: EdgeInsets.only(top: 55),
                child: Text("Margin", style: customTextStyle()),
              ),
            ),

            customSizeBox(customHeight: 111),
            Text("14  ListTile widget---------", style: customTextStyle()),
            Container(
              height: 500,
              color: Colors.red,

              child: ListView.builder(
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text("Title"),
                    subtitle: Text("Subtitle"),
                    trailing: Text("Triailing"),
                  );
                },
                itemCount: 10,
              ),
            ),

            customSizeBox(customHeight: 111),
            Text("15  CircleAvatar Widget --------", style: customTextStyle()),
            CircleAvatar(
              minRadius: 111,
              maxRadius: 150,
              backgroundColor: Colors.green,
              child: Image.asset("assets/gibley1.png", fit: BoxFit.fill),
            ),

            CircleAvatar(
              minRadius: 100,
              maxRadius: 150,
              backgroundColor: Colors.green,

              child: Column(
                children: [
                  Container(
                    height: 200,
                    width: 200,
                    child: Image.asset("assets/gibley1.png"),
                  ),
                  Text("Royal Royce"),
                ],
              ),
            ),

            customSizeBox(customHeight: 111),
            Text("16  Card Widget------", style: customTextStyle()),

            Card(
              elevation: 11,
              shadowColor: Colors.red,
              child: Text("Card", style: customTextStyle()),
            ),

            customSizeBox(customHeight: 111),
            Text(
              "17  GridView.count and GridVew.extent",
              style: customTextStyle(),
            ),

            Container(
              height: 300,
              child: GridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 11,
                    crossAxisSpacing: 11,
                children: [
                  Container(height: 100, width: 150, color: Colors.teal),
                  Container(height: 100, width: 150, color: Colors.yellow),
                  Container(height: 100, width: 150, color: Colors.red),
                  Container(height: 100, width: 150, color: Colors.green),
                  Container(height: 100, width: 150, color: Colors.blueGrey),
                  Container(height: 100, width: 150, color: Colors.green),
                ],
              ),
            ),

            Text("-----------------"),

            Container(
              height: 300,
              child: GridView.extent(maxCrossAxisExtent: 200,
              children: [
                Container(
                  color: Colors.teal,
                ),
                Container(
                  color: Colors.yellow,
                ),
                Container(
                  color: Colors.teal,
                ),
                Container(
                  color: Colors.green,
                ),
                Container(
                  color: Colors.blueGrey,
                ),

              ],),
            ),

            customSizeBox(customHeight: 111),
            Text("18  Stack widget ---------", style: customTextStyle(),),
            Stack(
              children: [
                Container(
                  height: 300,
                  width: 300,
                  color: Colors.yellow,
                ),

                Container(
                  height: 200,
                  width: 200,
                  color: Colors.blueGrey,
                ),
                Positioned(
                    top: 20,
                    child: Text("Stack"))
              ],
            ),


            customSizeBox(customHeight: 111),
            Text("19  Wrap Widget --------", style: customTextStyle(),),

            Container(
              color: Colors.blue,
              height: 200,
              width: 140,
              child: Wrap(
                spacing: 11,
                runSpacing: 11,
                direction: Axis.horizontal,
                children: [
                  Text('data'),
                  Text('data'),
                  Text('data'),
                  Text('data'),
                  Text('data'),
                  Text('data'),

                ],
              ),
            ),

            customSizeBox(customHeight: 111),
            Text("20  SizedBox all types ---------", style: customTextStyle(),),
            customSizeBox(customHeight: 50),
            //Text("Defalut--"),
            SizedBox(
              height: 100,
              width: 150,
              child: Text("Default"),

            ),

            SizedBox.square(
              dimension: 110,
              child: Container(
                color: Colors.green,
                child: Text("SizedBox.squire"),
              ),
            ),

            customSizeBox(customHeight: 50),

            Container(
              height: 100,
              width: 150,
              color: Colors.yellow,
              child: SizedBox.expand(
                child: ElevatedButton(onPressed: (){}, child: Text("button")),
              ),
            ),



            SizedBox(height: 50,),
              Container(
                height: 100,
                width: 200,
                color: Colors.teal,
                child: SizedBox.shrink(
                  child: ElevatedButton(onPressed: (){}, child: Text("Box")),
                ),
              ),


            customSizeBox(customHeight: 500),
          ],
        ),
      ),
    );
  }
}
