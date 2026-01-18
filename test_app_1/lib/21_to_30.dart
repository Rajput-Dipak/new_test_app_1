import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_app_1/501_custom_textstyle.dart';
import 'package:test_app_1/502_custom_sizebox.dart';

class TwentyOneToThirtyWidgetsExample extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return TwentyOneToThirtyWidgetsExampleState();
  }
}

class TwentyOneToThirtyWidgetsExampleState extends State<StatefulWidget> {
  RangeValues _currentRangeValues = RangeValues(1, 100);

  List myMapArray = [
    {"name": "Dipak Rajput", "Contact": "9805934007", "Msg": "hey"},

    {"name": "Santosh Rajput", "Contact": "45345345345", "Msg": "Fuck"},

    {"name": "Kuldip Rajput", "Contact": "0000000000", "Msg": "gulab"},

    {"name": "Suraj Rajput", "Contact": "555555555555", "Msg": "hhhahahahhh"},

    {"name": "Dipak Rajput", "Contact": "9805934007", "Msg": "hey"},

    {"name": "Santosh Rajput", "Contact": "45345345345", "Msg": "Fuck"},

    {"name": "Kuldip Rajput", "Contact": "0000000000", "Msg": "gulab"},

    {"name": "Suraj Rajput", "Contact": "555555555555", "Msg": "hhhahahahhh"},
  ];

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("21 to 30 Widgets Example"),
        backgroundColor: Colors.blueGrey,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            customSizeBox(customHeight: 11),
            Text("21  RichText ------", style: customTextStyle()),

            RichText(
              text: TextSpan(
                // defaul style which apply all text in childreen
                style: TextStyle(fontSize: 22, color: Colors.black),
                children: [
                  TextSpan(text: "Fuck up"),
                  TextSpan(
                    text: " Suck up",
                    style: TextStyle(color: Colors.green),
                  ),
                  TextSpan(
                    text: "Flutter",
                    style: TextStyle(
                      fontSize: 44,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),

            customSizeBox(customHeight: 111),
            Text("22  Icon Widget --------", style: customTextStyle()),
            Icon(Icons.flutter_dash, size: 111, color: Colors.blue),

            customSizeBox(customHeight: 111),
            Text("23  Positioned Widget -----------", style: customTextStyle()),
            Container(
              height: 300,
              width: 300,
              color: Colors.green,
              child: Stack(
                children: [
                  Positioned(
                    top: 33,
                    child: Text("Positioned", style: customTextStyle()),
                  ),
                ],
              ),
            ),

            customSizeBox(customHeight: 111),
            Text("24  ConstrainedBox", style: customTextStyle()),

            ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: 300,
                maxWidth: 300,
                minHeight: 222,
                minWidth: 250,
              ),

              child: ElevatedButton(onPressed: () {}, child: Text("Button")),
            ),

            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 101, maxHeight: 100),
              child: Text(
                "Fuc Fuc FucFuc Fuc FucFuc Fuc FucFuc Fuc FucFuc Fuc FucFuc Fuc FucFuc Fuc Fuc",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  overflow: TextOverflow.fade,
                ),
              ),
            ),

            customSizeBox(customHeight: 111),
            Text("25  RangeSlider -------", style: customTextStyle()),

            RangeSlider(
              values: _currentRangeValues,
              min: 0,
              max: 100,
              divisions: 10,
              labels: RangeLabels(
                _currentRangeValues.start.round().toString(),
                _currentRangeValues.end.round().toString(),
              ),
              onChanged: (RangeValues values) {
                setState(() {
                  _currentRangeValues = values;
                });
              },
            ),
            Text(
              "Selected Range: ${_currentRangeValues.start.round()} - ${_currentRangeValues.end.round()}",
              style: TextStyle(fontSize: 16),
            ),

            customSizeBox(customHeight: 111),
            Text("26  ListWheelScrollView", style: customTextStyle()),

            Container(
              height: 500,
              width: double.infinity,
              child: ListWheelScrollView(
                itemExtent: 100,
                children: [
                  Container(width: 400, color: Colors.teal),
                  Container(width: 400, color: Colors.orange),
                  Container(width: 400, color: Colors.pink),
                  Container(width: 400, color: Colors.blue),
                  Container(width: 400, color: Colors.green),
                  Container(width: 400, color: Colors.greenAccent),
                  Container(width: 400, color: Colors.black),
                  Container(width: 400, color: Colors.red),
                ],
              ),
            ),

            customSizeBox(customHeight: 111),

            Text("27  ClipRRect Widget -----", style: customTextStyle()),
            SizedBox(height: 50),

            ClipRRect(
              borderRadius: BorderRadius.only(topRight: Radius.circular(111)),
              child: Image.asset(
                "assets/gibley1.png",
                height: 350,
                width: 300,
                fit: BoxFit.fill,
              ),
            ),

            SizedBox(height: 50),
            ClipRRect(
              borderRadius: BorderRadius.only(topLeft: Radius.circular(242)),
              child: Text("ClipRRect", style: TextStyle(fontSize: 44)),
            ),

            customSizeBox(customHeight: 111),
            Text("28  Gradient ----", style: customTextStyle()),

            Container(
              height: 200,
              width: 350,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.greenAccent, Colors.red, Colors.blue],
                ),
              ),
            ),

            customSizeBox(customHeight: 11),
            Container(
              height: 200,
              width: 350,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  // X , Y axis
                  begin: FractionalOffset(0.2, 0.9),
                  // X , Y axis
                  end: FractionalOffset(0.5, 0.2),

                  // Stopes are used to decide how many portion occupie the particular color
                  stops: [0.1, 0.8],
                  colors: [
                    Color(0xff30cfd0),
                    Color(0xff330867), //022 Morpheus DenGet .PNG#30cfd0→#330867
                  ],
                ),
              ),
            ),

            customSizeBox(customHeight: 11),
            Container(
              height: 200,
              width: 350,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topCenter,
                  // X , Y axis
                  // Stopes are used to decide how many portion occupie the particular color
                  stops: [0.1, 0.8],
                  colors: [
                    Color(0xff30cfd0),
                    Color(0xff330867), //022 Morpheus DenGet .PNG#30cfd0→#330867
                  ],
                ),
              ),
            ),

            customSizeBox(customHeight: 111),
            Text("29  Mapping List into Widgets", style: customTextStyle()),

            Container(
              height: 500,
              width: double.infinity,

              child: ListView(
                children:
                    myMapArray.map((values) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListTile(
                          leading: Icon(
                            Icons.person,
                            color: Colors.green,
                            size: 55,
                          ),

                          title: Text("${values["name"]}"),
                          subtitle: Text("${values["Contact"]}"),
                          trailing: Text(
                            "${values["Msg"]}",
                            style: TextStyle(color: Colors.red.shade300),
                          ),
                        ),
                      );
                    }).toList(),
              ),
            ),

            customSizeBox(customHeight: 111),
            Text("30  Tooltip", style: customTextStyle()),
            Tooltip(
              message: "Tooltip here",
              constraints: BoxConstraints(minHeight: 222),
              child: CircleAvatar(),
            ),

            customSizeBox(customHeight: 500),
          ],
        ),
      ),
    );
  }
}
