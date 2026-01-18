

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_app_1/501_custom_textstyle.dart';
import 'package:test_app_1/502_custom_sizebox.dart';
import 'package:quickalert/quickalert.dart';

class FrotyOneToFiftyWidgetsExample extends StatefulWidget{
  @override
  State<FrotyOneToFiftyWidgetsExample> createState() {
    // TODO: implement createState
    return FortyOneToFiftyWidgetsExampleState();
  }
}

class FortyOneToFiftyWidgetsExampleState extends State<FrotyOneToFiftyWidgetsExample>{

  int currentPageViewIndex = 0;
  bool isVisible = true;

  List<int> reOrderabelItems = List<int>.generate(11, (index) => index);
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("41 to 50 widgets Example"),
        backgroundColor: Colors.blue,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            customSizeBox(customHeight: 11),
            Text("41  quickAlert box provided by flutter", style: customTextStyle(),),



            SizedBox(height: 50,),

            ElevatedButton(
              onPressed: (){
                QuickAlert.show(
                  context: context,
                  type: QuickAlertType.success,
                  //title: "Fuck U beach",
                  text: "Hell mothu",
                  titleAlignment: TextAlign.start,
                  animType: QuickAlertAnimType.rotate,
                  customAsset: null,
                  cancelBtnText: "Cancel",
                  cancelBtnTextStyle: TextStyle(color: Colors.blue),
                  showCancelBtn: true,
                  autoCloseDuration: Duration(seconds: 5),
                  disableBackBtn: true,
                  onCancelBtnTap: (){

                  },
                  onConfirmBtnTap: (){
                    debugPrint("Confirmed tapped");
                  },
                );
              },
              child: Text("Show QuickAlert Dialog"),
            ),


            customSizeBox(customHeight: 111),
            Text("42  CircularProgres  sIndicator", style: customTextStyle(),),
            customSizeBox(customHeight: 44),


            CircularProgressIndicator(
              value: 0.8,
              backgroundColor: Colors.tealAccent,
              color: Colors.green,
              //valueColor:
              strokeWidth: 9,
              strokeAlign: 6.0,
              semanticsLabel: "Sementic lebel",
              semanticsValue: "Sementic value",

            ),

            customSizeBox(customHeight: 111),
            Text("43  PageView sidget use for swap multiple page without navigating", style: customTextStyle(),),


            SizedBox(height: 50,),

            Container(
              height: 600,
              width: double.infinity,
              color: Colors.white,


              child: PageView(

                onPageChanged: (currenIndex){
                  currentPageViewIndex = currenIndex;
                },

                scrollDirection: Axis.horizontal,
                pageSnapping: false,
                children: [
                  Container(
                    child: Center(child: Text("Page 1")),
                    color: Colors.pink,
                  ),
                  Container(
                    child: Center(child: Text("this is page 2")),
                    color: Colors.yellow,
                  ),
                  Container(
                    child: Center(child: Text("Welcome to last page")),
                    color: Colors.green,
                  )
                ],
              ),
            ),


            customSizeBox(customHeight: 111),

            Text("44 Visibility widget used to control the visibility of its child widgets", style: customTextStyle(),),



            Visibility(
              visible: isVisible,
              maintainState: true,
              maintainSize: true,
              maintainAnimation: true,
              maintainInteractivity: true,
              child: Container(
                height: 200,
                width: 300,
                color: Colors.green,
              ),
            ),
          ElevatedButton(onPressed: (){
              isVisible = !isVisible;
              setState(() {

              });
            },
                child: Text("Show/Hide")
            ),

            customSizeBox(customHeight: 111),

            Text("45  Normal BottomSheet ", style: customTextStyle(),),


            ElevatedButton(onPressed: (){
              showModalBottomSheet(
                  backgroundColor: Colors.teal,

                  context: context,
                  isDismissible: true,
                  builder: (context){
                    return Container(

                      height: 450,
                      width: 420,

                      child: Column(
                        children: [
                          InkWell(
                              onTap: (){},
                              child: Icon(Icons.flag, size: 64, color: Colors.green,)),
                          Text("Flutter Bottom sheet"),

                        ],
                      ),
                    );
                  }
              );
            },
              child: Text("Show BottomSheet"),
            ),



            SizedBox(height: 150,),
            Text("46 RefreshIndicator used to add refresh funcanality ina scrollable widget", style: customTextStyle(),),
            SizedBox(height: 50,),

            Container(
              height: 400,
              width: double.infinity,
              color: Colors.black12,

              child: RefreshIndicator(
                  child: ListView.builder(
                      itemCount: 34,
                      itemBuilder: (context, index){
                        return Text("hello g");
                      }
                  ),
                  onRefresh: () async {
                    await Future.delayed(Duration(seconds: 4));
                  }
              ),
            ),

            customSizeBox(customHeight: 111),

            Text("47  IndexStack Widget are used to populate each other and display only one at a time based on it's index", style: customTextStyle(),),
            Container(
              height: 200,
              width: 200,
              color: Colors.teal,
              child: IndexedStack(
                index: 1,
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    color: Colors.blue,
                  ),

                  Text("this is index 1"),

                  Container(
                    color: Colors.greenAccent,
                  )

                ],
              ),
            ),





            customSizeBox(customHeight: 111),
            Text("48 DataTable is used to Show data in tabular formate, where row represent heder and Column represent body data", style: customTextStyle(),),
            Container(
              height: 400,
              width: double.infinity,
              color: Colors.white,

              child: DataTable(
                  columns: [
                    DataColumn(label: Text("Id")),
                    DataColumn(label: Text("name")),
                    DataColumn(label: Icon(Icons.email))
                  ],
                  rows: [
                    DataRow(cells: [
                      DataCell(Text("7285")),
                      DataCell(Text("Dipak Rajput")),
                      DataCell(Text("chatur00000@gmail.com"))
                    ]),


                    DataRow(cells: [
                      DataCell(Text("xxx")),

                      DataCell(Row(children: [
                        Text("Soni "),
                        Text("Chut")
                      ])),

                      DataCell(Text("FuckSoni@gmail.com"))
                    ])
                  ]
              ),
            ),



            customSizeBox(customHeight: 111),


            Text("49  ClipOval mainly used for provide oval Shape of its child",style: customTextStyle(),),

            ClipOval(
              //clipBehavior: Clip.hardEdge,
              child: Container(
                height: 200,
                width: 250,
                color: Colors.purple,
              ),
            ),



            customSizeBox(customHeight: 111),
            Text("50  ReOrderableListView is used ot drag and drop out list item as we want", style: customTextStyle(),),


            Container(
              height: 400,
              width: double.infinity,
              color: Colors.white,

              child:
              ReorderableListView(
                  children: [
                    for(int i = 0; i < reOrderabelItems.length; i++)
                      ListTile(
                        key: Key(reOrderabelItems[i].toString()),
                        title: Text("item ${reOrderabelItems[i]}"),
                      )
                  ],
                  onReorder: (int oldIndex, int newIndex){

                    setState(() {
                      if(newIndex > oldIndex) {
                        newIndex -= 1;
                      }
                      final int item = reOrderabelItems[oldIndex];
                      reOrderabelItems.removeAt(oldIndex);
                      reOrderabelItems.insert(newIndex, item);
                    });

                    setState(() {

                    });
                  }
              ),
            ),
            customSizeBox(customHeight: 500),

          ],

        ),
      ),
    );
  }
}
