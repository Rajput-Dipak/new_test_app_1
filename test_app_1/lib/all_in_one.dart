//
// import 'dart:async';
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:my_first_app/main.dart';
//
// class SplashPage extends StatefulWidget{
//   @override
//   State<SplashPage> createState() => _SplashPageState();
// }
//
// class _SplashPageState extends State<SplashPage> {
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     Timer(Duration(microseconds: 100), (){
//
//       Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//               builder: (context){
//                 return MyHomePage(title: "Dipak Rajput");
//               }
//           )
//       );
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Scaffold(
//       body: Container(
//         color: Colors.greenAccent,
//         child: Center(
//           child: FaIcon(
//               FontAwesomeIcons.flutter,
//               size: 221,
//               color: Colors.teal
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
// =======================
//
//
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:my_first_app/ui_helper/util.dart';
//
// class CustomButton extends StatelessWidget {
//   final String? btnName;
//   final Color? bgColor;
//   final Icon? btnIcon;
//   final TextStyle? btnStyle;
//   final VoidCallback? callback;
//
//   CustomButton(
//       {required this.btnName,
//         this.bgColor = Colors.tealAccent,
//         this.btnIcon,
//         this.btnStyle,
//         this.callback});
//
//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: () {
//         callback!();
//       },
//       style: ElevatedButton.styleFrom(
//         backgroundColor: bgColor,
//         //shadowColor: Colors.black
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(11),
//         ),
//       ),
//       child: btnIcon != null
//           ? Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           btnIcon!,
//           Text(
//             btnName!,
//             style: btnStyle,
//           ),
//         ],
//       )
//           : Text(
//         btnName!,
//         style: btnStyle,
//       ),
//     );
//   }
// }
//
//
//
//
//
//
//
// ==
//
//
// import 'dart:ui';
//
// import 'package:flutter/material.dart';
//
// TextStyle style11()
// {
//   return TextStyle(
//       fontSize: 11,
//       color: Colors.orange,
//       fontWeight: FontWeight.bold
//   );
// }
//
// TextStyle customStyle({double tSize = 20.0,  FontWeight tWeight = FontWeight.normal, Color tColor = Colors.black}){
//   return TextStyle(
//     fontSize: tSize,
//     color: tColor,
//     fontWeight: tWeight,
//   );
// }
//
//
//
// =====================
//
//
//
//
//
//

//
//
//
//
// ================
//
//
//
//
//
//
//
//
//
//
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:my_first_app/ui_helper/util.dart';
//
// class myContainer extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Container(
//       height: 200,
//       width: double.infinity,
//       color: Colors.purple,
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           CircleAvatar(),
//           CircleAvatar(),
//           CircleAvatar(),
//           CircleAvatar(),
//
//         ],
//       ),
//     );
//   }
// }
//
//
//
// class myTexts extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//       children: [
//         Text("Simple Text", style: customStyle(),),
//         Text("Simple Text", style: customStyle(),),
//         Text("Simple Text", style: customStyle(),),
//       ],
//     );
//   }
// }
//
//
//
//
// class simpleContainer extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return customWidget();
//   }
// }
//
// Widget customWidget(){
//   return Container(
//     height: 400,
//     width: double.infinity,
//     color: Colors.teal,
//     child: Column(
//       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//       children: [
//         Text("This is simple Container Class", style: customStyle(),),
//
//         Container(
//           height: 100,
//           width: double.infinity,
//           color: Colors.red,
//         ),
//         Container(
//           height: 100,
//           width: double.infinity,
//           color: Colors.blue,
//         ),
//         Container(
//           height: 100,
//           width: double.infinity,
//           color: Colors.pink,
//         ),
//       ],
//     ),
//   );
// }
//
//
//
//
// ==============
//
//
//
//
//
//
//
//
//
//
//
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:my_first_app/ui_helper/util.dart';
//
// class IntroductionPage extends StatefulWidget{
//   var dataFromMainPage;
//   IntroductionPage(this.dataFromMainPage);
//
//   @override
//   State<IntroductionPage> createState() => _IntroductionPageState();
// }
//
// class _IntroductionPageState extends State<IntroductionPage> {
//   @override
//   Widget build(BuildContext context) {
//
//     // double myHeight = 100.0;
//     // double myWeight = 300;
//     // TODO: implement build
//     return Scaffold(
//
//       appBar: AppBar(
//         title: Text("Introduction page here"),
//       ),
//
//       body: Center(
//         child: Column(
//           children: [
//             FaIcon(
//               FontAwesomeIcons.google,
//               size: 221,
//               color: Colors.green,
//
//
//             ),
//
//             Text("Welcome ${widget.dataFromMainPage}", style: customStyle(),),
//
//
//
//             SizedBox(height: 50,),
//             // Text("Showing Animated Container"),
//             // SizedBox(height: 50,),
//             // AnimatedContainer(
//             //   height: myHeight,
//             //   width: myWeight,
//             //   color: Colors.pink,
//             //   duration: Duration(seconds: 3),
//             // ),
//             // SizedBox(height: 50,),
//             // ElevatedButton(onPressed: (){
//             //   myHeight = 400.0;
//             //   myWeight = 100.0;
//             //   setState(() {
//             //
//             //   });
//             //   print("height is: $myHeight");
//             //   print("Weight is: $myWeight");
//             // },
//             //
//             // child: Text("BTn"))
//
//
//
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
//
// ===============
//
//
//
//
//
//
//
//
//
//
//
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:my_first_app/splash_page.dart';
//
// class TabBarWidget extends StatelessWidget{
//
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return DefaultTabController(
//         initialIndex: 0,
//         animationDuration: Duration(seconds: 3),
//         length: 3,
//         child: Scaffold(
//
//           appBar: AppBar(
//             backgroundColor: Colors.tealAccent,
//             title: Text("TabBar Widget"),
//             bottom: TabBar(
//
//               indicatorColor: Colors.red,
//               indicatorWeight: 9,
//               dividerHeight: 7,
//               dividerColor: Colors.yellow,
//               labelColor: Colors.purple,
//               onTap: (value){},
//               tabs: [
//                 Tab(
//                   icon: Icon(Icons.chat),
//                   text: "Chats",
//                 ),
//
//                 Tab(
//                   icon: Icon(Icons.call),
//                   text: "Calls",
//                 ),
//
//                 Tab(
//                   icon: Icon(Icons.history),
//                   text: "History",
//                 )
//               ],
//             ),
//           ),
//
//
//           body: TabBarView(
//               children: [
//
//                 Center(
//                   child: Text("Chats here"),
//                 ),
//
//                 Center(
//                   child: Text("Calls here"),
//                 ),
//
//                 Center(
//                   child: Text("History here"),
//                 ),
//
//                 //SplashPage()
//               ]
//
//           ),
//         )
//     );
//   }
// }
//
//
//
// ==============
//
//
//
//
//
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// class BottomNavigationBarPage extends StatefulWidget{
//   @override
//   State<StatefulWidget> createState() {
//     // TODO: implement createState
//     return BottomNavigationBarState();
//   }
// }
//
// class BottomNavigationBarState extends State{
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: BottomHomepage(),
//     );
//   }
//
// }
//
// class BottomHomepage extends StatefulWidget{
//   @override
//   State<StatefulWidget> createState() {
//     // TODO: implement createState
//     return BottomHomepageState();
//   }
// }
//
// class BottomHomepageState extends State{
//   List pageViewBuilderColors = [
//     Colors.tealAccent,
//     Colors.teal,
//     Colors.blue,
//     Colors.green,
//     Colors.greenAccent,
//     Colors.lightGreenAccent,
//     Colors.yellow
//   ];
//
//   List pageViewBuilderContent = [
//     "This is page one",
//     "Welcome page  two",
//     "Fuck of page three",
//     "Ghatu four",
//     "Soni lioney",
//     "Joney since",
//     "Miya Khalipha"
//   ];
//
//   PageController myPageController = PageController();
//
//   int bottomNavigationBarSelectedIndex = 0;
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Scaffold(
//       appBar: AppBar(
//         automaticallyImplyLeading: true,
//         backgroundColor: Colors.blue,
//         title: Text("Bottom NavBar"),
//       ),
//
//
//
//
//
//
//       body: PageView(
//         controller: myPageController,
//         children: [
//           BottomNavigationBarPage1(),
//           BottomNavigationBarPage2(),
//           BottomNavigationBarPage3(),
//         ],
//       ),
//
//       bottomNavigationBar: BottomNavigationBar(
//           currentIndex: bottomNavigationBarSelectedIndex,
//           backgroundColor: Colors.blue.shade300,
//           iconSize: 30,
//           selectedItemColor: Colors.yellow,
//           unselectedItemColor: Colors.grey,
//           selectedFontSize: 16,
//           onTap: (currentIndex){
//             bottomNavigationBarSelectedIndex = currentIndex;
//             myPageController.jumpToPage(currentIndex);
//             setState(() {
//
//             });
//           },
//           items: [
//             BottomNavigationBarItem(
//                 icon: Icon(Icons.home),
//                 label: "Home"
//             ),
//
//             BottomNavigationBarItem(
//                 icon: Icon(Icons.search),
//                 label: "Search"
//             ),
//
//             BottomNavigationBarItem(
//                 icon: Icon(Icons.settings),
//                 label: "Setting"
//             ), BottomNavigationBarItem(
//                 icon: Icon(Icons.search),
//                 label: "Search"
//             ),
//
//             BottomNavigationBarItem(
//                 icon: Icon(Icons.settings),
//                 label: "Setting"
//             ),
//           ]
//       ),
//
//
//
//
//
//     );
//   }
// }
//
//
//
//
// class BottomNavigationBarPage1 extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Scaffold(
//       appBar: AppBar(),
//       body: Center(
//         child: Text("Home Page here"),
//       ),
//     );
//   }
// }
//
// class BottomNavigationBarPage2 extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Scaffold(
//       body: Center(
//         child: Text("Search what you want"),
//       ),
//     );
//   }
// }
//
// class BottomNavigationBarPage3 extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Scaffold(
//       body: Center(
//         child: Text("This is Setting Page"),
//       ),
//     );
//   }
// }
//
//
//
//
//
// ==============
//
//
//
//
//
//
//
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// class SilverAppBar extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Scaffold(
//       // appBar: AppBar(
//       //   backgroundColor: Colors.tealAccent,
//       // ),
//
//       body: CustomScrollView(
//         slivers:  [
//           SliverAppBar(
//             expandedHeight: 300.0, // AppBar ki height
//             floating: false, // Jab scroll kare to immediately show na ho
//             pinned: true, // Jab scroll kare to app bar hide na ho
//             //leading: Text("Hello Leading"),
//
//             actions: [
//               Icon(Icons.call_to_action, color: Colors.pink,),
//               Icon(Icons.arrow_forward)
//             ],
//             flexibleSpace: FlexibleSpaceBar(
//               title: Text("SliverAppBar Example"),
//               centerTitle: true,
//               background: Image.asset(
//                 "assets/images/Royalroyce4.png",
//                 fit: BoxFit.cover,
//               ),
//             ),
//
//             elevation: 31,
//             shadowColor: Colors.green,
//             surfaceTintColor: Colors.black,
//             backgroundColor: Colors.yellow,
//             foregroundColor: Colors.teal,
//             stretch: false,
//           ),
//           SliverList(
//             delegate: SliverChildBuilderDelegate(
//                   (context, index) => ListTile(
//                 title: Text("Item $index"),
//               ),
//               childCount: 50, // 50 list items
//             ),
//           ),
//
//           SliverToBoxAdapter(
//             child: Column(
//               children: [
//                 Container(
//                   height: 200,
//                   width: 200,
//                   color: Colors.purple,
//                 ),
//                 Container(
//                   height: 200,
//                   width: 200,
//                   color: Colors.greenAccent,
//                 ),
//                 Container(
//                   height: 200,
//                   width: 200,
//                   color: Colors.blue,
//                 ),
//                 Container(
//                   height: 200,
//                   width: 200,
//                   color: Colors.yellow,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
//
//
//
//
//
//
// ==============
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// class SafeAreaPage extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.blue,
//       ),
//       body: SafeArea(
//         // right: false,
//         //   bottom: false,
//
//           minimum: EdgeInsets.only(left: 88),
//           child: Text("Body")),
//     );
//
//
//     //return SafeArea(child: Text("Fuck"));
//   }
// }
//
//
//
//
//
//
//
//
// ==============
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:my_first_app/1_container.dart';
// import 'package:my_first_app/2_spliting%20_the_ui_into_widgets.dart';
// import 'package:my_first_app/3_intro_page.dart';
// import 'package:my_first_app/4_tabbar_widget.dart';
// import 'package:my_first_app/show_multiple_widgets.dart';
// import 'package:my_first_app/splash_page.dart';
// import 'package:my_first_app/ui_helper/create_custom_widgets.dart';
// import 'package:my_first_app/ui_helper/util.dart';
// import 'package:intl/intl.dart';
//
// import '5_bottom_navigation_bar.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Flutter Demo',
//
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal.shade400),
//         useMaterial3: true,
//
//         textTheme: TextTheme(
//           headlineLarge: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.brown),
//           headlineSmall: TextStyle(fontSize: 11, color: Colors.purpleAccent),
//           displayLarge: TextStyle(fontSize: 55, color: Colors.teal),
//         ),
//       ),
//
//       home: TestContainer(),
//       //const MyHomePage(title: 'Dipak Rajput'),
//     );
//   }
// }
//
// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});
//
//
//   final String title;
//
//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }
//
// class _MyHomePageState extends State<MyHomePage> {
//
//   var emailText = TextEditingController();
//   var passwordText = TextEditingController();
//   DateTime? selectedDate = DateTime.now();
//
//   var userInputTemporaryData = TextEditingController();
//
//   RangeValues _currentRangeValues = RangeValues(1, 100);
//
//
//   Widget build(BuildContext context) {
//
//     var time = DateTime.now();
//
//     List arrList = ["Dipak", "Suraj", "Santosh", "Chutpati", "XXX", "Land Lashun", "Miya Khalipha"];
//
//     var arrColor = [Colors.red, Colors.blue, Colors.pink, Colors.green,
//       Colors.black, Colors.teal, Colors.grey];
//
//
//     double myHeights = 100.0;
//     double myWeights = 250.0;
//     Color myColors = Colors.teal;
//     bool animatedFlag = true;
//
//     var whileArray = [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15];
//
//     var myMapArray = [
//       {
//         "name" : "Dipak Rajput",
//         "Contact" : "9805934007",
//         "Msg" : "hey"
//       },
//
//       {
//         "name" : "Santosh Rajput",
//         "Contact" : "45345345345",
//         "Msg" : "Fuck"
//       },
//
//       {
//         "name" : "Kuldip Rajput",
//         "Contact" : "0000000000",
//         "Msg" : "gulab"
//       },
//
//       {
//         "name" : "Suraj Rajput",
//         "Contact" : "555555555555",
//         "Msg" : "hhhahahahhh"
//       },
//
//       {
//         "name" : "Dipak Rajput",
//         "Contact" : "9805934007",
//         "Msg" : "hey"
//       },
//
//       {
//         "name" : "Santosh Rajput",
//         "Contact" : "45345345345",
//         "Msg" : "Fuck"
//       },
//
//       {
//         "name" : "Kuldip Rajput",
//         "Contact" : "0000000000",
//         "Msg" : "gulab"
//       },
//
//       {
//         "name" : "Suraj Rajput",
//         "Contact" : "555555555555",
//         "Msg" : "hhhahahahhh"
//       },
//
//     ];
//
//     // This method is rerun every time setState is called, for instance as done
//     // by the _incrementCounter method above.
//     //
//     // The Flutter framework has been optimized to make rerunning build methods
//     // fast, so that you can just rebuild anything that needs updating rather
//     // than having to individually change instances of widgets.
//     return Scaffold(
//         appBar: AppBar(
//
//           backgroundColor:  Theme.of(context).colorScheme.inversePrimary,
//           title: Text(widget.title),
//         ),
//
//         //-------------------------------------------------------------
//         //-------------------------------------------------------------
//         //-------------------------------------------------------------
//         //-------------------------------------------------------------
//         //-------------------------------------------------------------
//         //-------------------------------------------------------------
//
//
//         // Listview.seperated are similar to ListView.Builder but it comes with extra seperatorBuilder function
//         // which provide seperated design betwee  our list
//         // ListView.separated(itemBuilder: (context, index){
//         //         return Center(
//         //             child: Text(arrList[index],
//         //               style: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold),));
//         //       },
//         //       itemCount: arrList.length,
//         //
//         //   separatorBuilder: (context, index)
//         //   {
//         //     return Divider(height: 50.0, thickness: 8,);
//         //   },
//         //         //reverse: true,
//         //         //scrollDirection: Axis.horizontal,
//         //       ),
//
//
//         // ListView.Builder are useful to build similar kind of ui with dynamic data
//         //ListView.builder(itemBuilder: (context, index){
//         //   return Center(
//         //       child: Text(arrList[index],
//         //         style: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold),));
//         // },
//         // itemCount: arrList.length,
//         //   //reverse: true,
//         //   //scrollDirection: Axis.horizontal,
//         // ),
//
//
//
//
//         // Container(
//         //     //width:400,
//         //     child: ListView(
//         //       children: [
//         //         Text('ListView Creates a simple, static list of widgets. Good for short lists with a few items.!', style: TextStyle(fontSize: 24)),
//         //         ListTile(
//         //           leading: Icon(Icons.person),
//         //           title: Text('Profile'),
//         //         ),
//         //         Container(
//         //           height: 100,
//         //           color: Colors.amber,
//         //           alignment: Alignment.center,
//         //           child: Text('Banner'),
//         //         ),
//         //         ElevatedButton(
//         //           onPressed: () {},
//         //           child: Text('Click Me'),
//         //         ),
//         //       ],
//         //     ),
//         //   )
//
//         body:
//         SingleChildScrollView(
//           child: Column(
//             children: [
//               Text("Show case of Container widget--------"),
//               Container(
//                 height: 150.0,
//                 width: 200.0,
//                 color: Colors.purpleAccent,
//                 child: Center(child: Text("This is Container")),
//               ),
//               Container(
//                 width: 200,
//                 height: 100,
//                 decoration: BoxDecoration(
//                   color: Colors.orange,
//                   borderRadius: BorderRadius.circular(15),
//                   border: Border.all(color: Colors.black, width: 2),
//                   boxShadow: [
//                     BoxShadow(
//                         color: Colors.black26,
//                         blurRadius: 6,
//                         offset: Offset(4, 4)),
//                   ],
//                 ),
//                 child: Center(child: Text('Decorated')),
//               ),
//               Container(
//                 width: 200,
//                 height: 100,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [Colors.purple, Colors.blue],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Center(
//                     child: Text('Gradient',
//                         style: TextStyle(color: Colors.white))),
//               ),
//               Container(
//                 width: 150,
//                 height: 100,
//                 color: Colors.red,
//                 transform: Matrix4.rotationZ(0.22),
//                 child: Center(child: Text('Rotated')),
//               ),
//
//               SizedBox(height: 50.0,),
//
//               Text("Showing the Text widget-----------------------------"),
//               Text("Flutter Developer", style: TextStyle(
//                   color: Colors.green,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20.0,
//                   backgroundColor: Colors.black,
//                   letterSpacing: 10.0,
//                   wordSpacing: 33
//               ),),
//
//               SizedBox(height: 50.0,),
//               Text("Showing Three types of button widget---------"),
//               TextButton(
//                 child: Text("Text Button", style: TextStyle(fontSize: 20),),
//                 onPressed: (){
//                   print("onPressed tapped");
//                 },
//
//                 onLongPress: (){
//                   print("onLongPress pressed");
//                 },
//               ),
//
//               SizedBox(height: 50.0,),
//               ElevatedButton(
//                 child: Text("Eleveted button"),
//                 onPressed: (){
//                   print("Eleveted button Tapped");
//                 },
//                 onLongPress: (){
//                   print("this is longedPress called");
//                 },
//                 // style: ButtonStyle(
//                 //   backgroundColor: Colors.teal,
//                 // ),
//               ),
//
//               SizedBox(height: 50.0,),
//               OutlinedButton(
//                 child: Text("OutLined Button"),
//                 onPressed: (){
//                   print("outLined tap");
//                 },
//                 onLongPress: (){
//                   print("outLined LongPressed here");
//                 },
//               ),
//
//               SizedBox(height: 50.0,),
//
//               Text("Showing images use cases--------------"),
//
//               Center(child: Container(
//                   height: 200,
//                   width: 200,
//                   child: Image.asset('assets/images/Royalroyce3.jpg'))),
//               SizedBox(height: 50.0,),
//               Image.asset("assets/images/Royalroyce4.png"),
//               SizedBox(height: 100.0,),
//
//               Text("Showing Row and Column widgets----------------"),
//               SizedBox(height: 50.0,),
//
//               Container(
//                 color: Colors.blueGrey,
//                 height: 200,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Text('A', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),),
//                     Column(
//                       children: [
//                         Text('A', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),),
//                         Text('A', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),),
//                         Row(
//                           children: [
//                             Text('A', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),),
//                             Text('A', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),),
//                             Text('A', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),),
//                             Text('A', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),),
//                             Text('A', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),),
//                             Text('A', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),),
//                           ],
//                         ),
//                         Text('A', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),)
//                       ],
//                     ),
//                     Text('A', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),),
//                     ElevatedButton(onPressed: (){}, child: Text("Button"))
//
//                   ],
//                 ),
//               ),
//               SizedBox(height: 50.0,),
//
//               Container(
//                 color: Colors.blueGrey,
//                 height: 330,
//                 width: 300,
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Text('A', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),),
//                     Text('A', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),),
//                     Text('A', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),),
//                     ElevatedButton(onPressed: (){}, child: Text("Button"))
//
//                   ],
//                 ),
//               ),
//               SizedBox(height: 50.0,),
//
//               Text("Inkwell widdget are use to make tapable of any widget"),
//               Text("if you want to make any widget clickabel then wrap with inkWell widget"),
//               SizedBox(height: 50.0,),
//
//               InkWell(
//                 onTap: (){
//                   print("Container Tapped");
//                 },
//
//                 onLongPress: (){
//                   print("Container long pressed");
//                 },
//                 child: Container(
//                   height: 200,
//                   width: 200,
//                   color: Colors.lightGreenAccent,
//                 ),
//               ),
//               SizedBox(height: 50.0,),
//
//               InkWell(
//                 onTap: (){
//                   print("Text tapped here");
//                 },
//                 child: Text("Text", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40.0)),
//               ),
//               SizedBox(height: 50.0,),
//
//
//               Text("SingleChildScrollView is used to make scrolable to any widget which go out side the screen"),
//               SizedBox(height: 50.0,),
//
//               Container(
//                 height: 600,
//                 width: 300,
//                 color: Colors.black12,
//
//                 child: SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       Container(
//                         height: 200,
//                         width: 200,
//                         color: Colors.blue,
//                       ),
//                       SingleChildScrollView(
//                         scrollDirection: Axis.horizontal,
//                         child: Row(
//                           children: [
//                             Container(
//                               height: 200,
//                               width: 200,
//                               color: Colors.greenAccent,
//                             ),
//                             Container(
//                               height: 200,
//                               width: 200,
//                               color: Colors.purpleAccent,
//                             ),
//                             Container(
//                               height: 200,
//                               width: 200,
//                               color: Colors.orange,
//                             ),
//                           ],
//                         ),
//                       ),
//                       Container(
//                         height: 200,
//                         width: 200,
//                         color: Colors.pink,
//                       ),
//                       Container(
//                         height: 200,
//                         width: 200,
//                         color: Colors.white,
//                       ),
//                       Container(
//                         height: 200,
//                         width: 200,
//                         color: Colors.black,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               SizedBox(height: 50.0,),
//
//
//               Text("ListView"),
//               SizedBox(height: 50.0,),
//
//               Container(
//                 height: 500,
//                 width: 500,
//                 color: Colors.black12,
//                 child: ListView(
//                   scrollDirection: Axis.horizontal,
//                   children: [
//                     Text("hey"),
//                     Container(
//                       height: 100,
//                       width: 100,
//                       color: Colors.blue,
//                     ),
//
//                     ElevatedButton(onPressed: (){}, child: Text("heyllo"))
//                   ],
//                 ),
//               ),
//
//               SizedBox(height: 50,),
//               Text("Showing conrainer Decoration"),
//               SizedBox(height: 50,),
//
//               Container(
//                 height: 220,
//                 width: 220,
//
//                 decoration: BoxDecoration(
//                     color: Colors.blueGrey,
//                     borderRadius: BorderRadius.only(topRight: Radius.elliptical(28, 112)),
//                     border: Border.all(
//                         color: Colors.pink,
//                         width: 11
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         blurRadius: 11,
//                         spreadRadius: 1,
//                         color: Colors.black,
//                       )
//                     ]
//                 ),
//               ),
//
//               SizedBox(height: 50.0,),
//               Text("Showing the use of Expende widget"),
//               Container(
//                 height: 300,
//                 width: double.infinity,
//                 color: Colors.black12,
//                 child: Row(
//                   children: [
//                     Expanded(
//                       flex: 2,
//                       child: Container(
//                         width: 55,
//                         color: Colors.blueGrey,
//                       ),
//                     ),Expanded(
//                       flex: 11,
//                       child: Container(
//                         width: 100,
//                         color: Colors.pink,
//                       ),
//                     ),Container(
//                       width: 88,
//                       color: Colors.greenAccent,
//                     ),
//                   ],
//                 ),
//               ),
//
//               SizedBox(height: 50,),
//               Text(("Showing the padding and margin widget")),
//
//
//               Container(
//                 margin: EdgeInsets.only(top: 111),
//                 color: Colors.lightGreenAccent,
//                 child: Padding(
//                     padding: EdgeInsets.only(left:33, top: 22 ),
//                     child: Text("Show padding")),
//               ),
//               SizedBox(height: 50,),
//               Text("Showing ListTile widget"),
//               Container(
//                 height: 600,
//                 width: double.infinity,
//                 color: Colors.deepPurple.shade200,
//
//                 child: ListView.builder(itemBuilder: (context, index){
//                   return ListTile(
//                     leading: Text("Leading"),
//                     title: Text("Title"),
//                     subtitle: Text("SubTitle"),
//                     trailing: Text("Trailing"),
//
//                   );
//                 },
//                   itemCount: 7,
//                 ),
//               ),
//
//               SizedBox(height: 50,),
//               Text("Showing Circular Avatar Widget"),
//               SizedBox(height: 50,),
//               CircleAvatar(
//                 minRadius: 100,
//                 maxRadius: 150,
//                 backgroundColor: Colors.green,
//
//
//                 child: Column(
//                   children: [
//                     Container(
//                         height: 200,
//                         width: 200,
//                         child: Image.asset("assets/images/Royalroyce4.png")),
//                     Text("Royal Royce")
//                   ],
//                 ),
//               ),
//               SizedBox(height: 50,),
//               Text("Managing Universal Theam"),
//               SizedBox(height: 50,),
//
//               Text("First Theam", style: Theme.of(context).textTheme.headlineLarge,),
//               Text("Second theam", style: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold)),
//               Text("Third Theam", style: Theme.of(context).textTheme.headlineLarge!.copyWith(color: Colors.blue, fontSize: 50)),
//               Text("Fourth Theam", style: style11()),// Use custom style here
//               Text("Anarkali", style: customStyle(tWeight: FontWeight.bold),),
//               Text("Jalebi baye", style: customStyle(tSize: 30, tWeight: FontWeight.bold, tColor: Colors.amberAccent),),
//               SizedBox(height: 50,),
//               Text("Showing Cart widget"),
//               SizedBox(height: 50,),
//
//
//
//               Card(
//                 elevation: 20,
//                 shadowColor: Colors.red,
//                 child: Text("The Fuck", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
//               ),
//               SizedBox(height: 50,),
//               Text("Shoing User Input using TextField widget"),
//               SizedBox(height: 50,),
//               Column(
//                 children: [
//                   Container(
//                     width: 300,
//                     child: TextField(
//                       enabled: false,
//                       controller: emailText,
//
//                       decoration: InputDecoration(
//                           labelText: "*label text",
//
//
//                           focusedBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(22),
//                             borderSide: BorderSide(
//                               color: Colors.green,
//                               width: 5,
//                             ),
//                           ),
//
//                           enabledBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(22),
//                             borderSide: BorderSide(
//                               color: Colors.purpleAccent,
//                               width: 5,
//                             ),
//                           ),
//
//                           //suffixText: "Suffix",
//                           suffixIcon: IconButton(
//                               onPressed: (){},
//                               icon: Icon(
//                                 Icons.email,
//                                 color: Colors.pink,
//                               ))
//
//                         // prefixText: "Enter email"
//
//
//
//                       ),
//
//
//                     ),
//                   ),
//
//
//                   SizedBox(height: 50,),
//                   Container(
//                     width: 300,
//                     child: TextField(
//                       enabled: false,
//                       keyboardType: TextInputType.number,
//                       obscureText: true,
//                       obscuringCharacter: "X",
//                       controller: passwordText,
//                       decoration: InputDecoration(
//                         //labelText: "hey fucker",
//                         hintText: "Enter dpassword",
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(22),
//                           borderSide: BorderSide(
//                             color: Colors.green,
//                             //width: 51,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//
//                   ElevatedButton(
//                       onPressed: (){
//                         String email = emailText.text;
//                         String password = passwordText.text;
//                         print("Emain is: $email,  password is: $password");
//                       },
//                       child: Text("button")),
//
//
//                 ],
//               ),
//               SizedBox(height: 50,),
//               Text("Showing Current Date and Time"),
//               SizedBox(height: 50,),
//
//
//
//               Text("Current Time is: $time", style: customStyle(),),
//               Text('Hours is: ${time.hour}'),
//               Text("Minute is: ${time.minute}"),
//               Text("second is: ${time.second}"),
//               Text("Month is: ${time.month}"),
//               Text("Day is: ${time.weekday}"),
//
//               SizedBox(height: 20,),
//               ElevatedButton(onPressed: (){
//
//                 setState(() {
//
//                 });
//               },
//                   child: Text("Get Currrent Time", style: customStyle(),)
//               ),
//               SizedBox(height: 50,),
//               Text("Use of Intl Package for Date and Time formater"),
//               SizedBox(height: 50,),
//
//               Text("Current Time is: ${DateFormat('Hms').format(time)}", style: customStyle(),),
//               Text("Current Time is: ${DateFormat('yMMMMd').format(time)}", style: customStyle(),),
//               Text("Current Time is: ${DateFormat('QQQQ').format(time)}", style: customStyle(),),
//               Text("Current Timeis: ${DateFormat('yMMMMEEEEd').format(time)}", style: customStyle(),),
//               Text("Current Time is: ${DateFormat('MMMM').format(time)}", style: customStyle(),),
//               SizedBox(height: 100,),
//               Text("Showing Date and Time Picker"),
//               SizedBox(height: 50,),
//
//
//
//               ElevatedButton(
//                 child: Text("Select Date", style: customStyle()),
//                 onPressed: () async{
//                   DateTime? currentDate = await showDatePicker(
//                     context: context,
//                     //initialDate:  DateTime.now(),
//                     firstDate: DateTime(2000),
//                     lastDate: DateTime(2025),
//                   );
//
//                   selectedDate = currentDate;
//                   setState(() {
//
//                   });
//                   if(currentDate != null) print("Date is: ${currentDate}");
//                   if(currentDate != null) print("Date is: ${currentDate}");
//
//                 },
//
//               ),
//
//               SizedBox(height: 50,),
//               Text("Date is: ${selectedDate}"),
//
//               ElevatedButton(
//                 child: Text("Choose Time", style: customStyle(),),
//                 onPressed: () async{
//                   TimeOfDay? time = await showTimePicker(
//                       context: context,
//                       initialTime: TimeOfDay.now(),
//                       initialEntryMode: TimePickerEntryMode.input
//                   );
//
//                   if(time != null) print("Selected time is: ${time.hour}: ${time.minute}");
//                 },
//               ),
//               SizedBox(height: 50,),
//               Text("Showing use of GridView"),
//               SizedBox(height: 50,),
//               Container(
//                 height: 600,
//                 width: double.infinity,
//                 child: GridView.count(
//                   crossAxisCount: 2,
//                   //maxCrossAxisExtent: 200,
//                   mainAxisSpacing: 11,
//                   crossAxisSpacing: 11,
//
//                   children: [
//                     Container(
//                       color: Colors.pink,
//                     ),
//                     Container(
//                       color: Colors.black,
//                     ),
//                     Container(
//                       color: Colors.green,
//                     ),
//                     Container(
//                       color: Colors.teal,
//                     ),
//                     Container(
//                       color: Colors.orange,
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 200,),
//
//
//               Container(
//                 height: 600,
//                 width: double.infinity,
//                 child: GridView.extent(
//                   //crossAxisCount: 2,
//                   maxCrossAxisExtent: 200,
//                   mainAxisSpacing: 11,
//                   crossAxisSpacing: 11,
//
//                   children: [
//                     Container(
//                       color: Colors.pink,
//                     ),
//                     Container(
//                       color: Colors.black,
//                     ),
//                     Container(
//                       color: Colors.green,
//                     ),
//                     Container(
//                       color: Colors.teal,
//                     ),
//                     Container(
//                       color: Colors.orange,
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 200,),
//
//               Container(
//                 height: 700,
//                 width: double.infinity,
//                 child: GridView.builder(
//                   gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
//                     //crossAxisCount: 2,
//                       maxCrossAxisExtent: 200,
//                       crossAxisSpacing: 11,
//                       mainAxisSpacing: 22
//                   ),
//
//                   itemBuilder: (contextt, indexxx){
//                     return Container(
//
//                       color: arrColor[indexxx],
//                       child: Text(arrList[indexxx]),
//                     );
//
//                   },
//
//                   itemCount: arrColor.length,
//                 ),
//               ),
//               SizedBox(height: 50,),
//               Text("Spliting the App UI into diffirent Widgets"),
//               SizedBox(height: 50,),
//
//               Column(
//                 children: [
//
//                   customWidget(),
//                   myContainer(),
//                   myTexts(),
//                   simpleContainer(),
//                 ],
//               ),
//
//
//               SizedBox(height: 50,),
//               Text("Showing the use of Stack Widget"),
//               SizedBox(height: 50,),
//               Container(
//                 height: 300,
//                 width: 300,
//                 child: Stack(
//                   children: [
//                     Container(
//                       height: 200,
//                       width: 200,
//                       color: Colors.green,
//                     ),
//
//                     Positioned(
//                       top: 20,
//                       left: 30,
//                       child: Container(
//                         height: 200,
//                         width: 200,
//                         color: Colors.blue,
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//
//
//
//
// //------------------------------------------------------------------------------
//               SizedBox(height: 50,),
//               Text("Creating our own Custom widgets"),
//               SizedBox(height: 50,),
//
//               Container(
//                 width: 150.0,
//                 child: CustomButton(
//                   btnName: "Fuck",
//                   btnIcon: Icon(Icons.lock),
//                   callback: (){
//                     print("User liged in");
//                   },
//                   btnStyle: customStyle(),
//                 ),
//               ),
//
//               CustomButton(btnName: "Suck Suck", bgColor: Colors.orange,),
// //------------------------------------------------------------------------------
//
//               SizedBox(height: 50,),
//               Text("showing the use of Wrap widget"),
//               SizedBox(height: 50,),
//
//               Container(
//                 height: 600,
//                 width: double.infinity,
//
//                 child: Wrap(
//                   direction: Axis.horizontal,
//                   alignment: WrapAlignment.end,
//                   //alignment: WrapAlignment.spaceEvenly,
//
//                   runSpacing: 11,
//                   spacing: 33,
//                   children: [
//
//                     Container(
//                       height: 100,
//                       width: 150,
//                       color: Colors.green,
//                     ),
//                     Container(
//                       height: 100,
//                       width: 150,
//                       color: Colors.amberAccent,
//                     ),
//                     Container(
//                       height: 100,
//                       width: 150,
//                       color: Colors.orange,
//                     ),
//                     Container(
//                       height: 100,
//                       width: 150,
//                       color: Colors.blue,
//                     ),Container(
//                       height: 100,
//                       width: 150,
//                       color: Colors.black,
//                     ),
//                     Container(
//                       height: 100,
//                       width: 150,
//                       color: Colors.tealAccent,
//                     ),
//
//
//                   ],
//                 ),
//               ),
//
//               SizedBox(height: 50,),
//               Text("Showing all Types of Sized Box"),
//               SizedBox(height: 50,),
//
//               SizedBox.square(
//                 dimension: 200,
//
//                 child: ElevatedButton(onPressed: (){}, child: Text("SizedB")),
//               ),
//               SizedBox(height: 50,),
//               Container(
//                 height: 100,
//                 width: 200,
//                 child: SizedBox.expand(
//                   child: ElevatedButton(onPressed: (){}, child: Text("Box")),
//                 ),
//               ),
//               SizedBox(height: 50,),
//               Container(
//                 height: 10,
//                 width: 20,
//                 child: SizedBox.shrink(
//                   child: ElevatedButton(onPressed: (){}, child: Text("Box")),
//                 ),
//               ),
//
//
//
//               SizedBox(height: 50,),
//               Text("Showing use of RichText widget"),
//               SizedBox(height: 50,),
//
//               RichText(
//                 text: TextSpan(
//                   // defaul style which apply all text in childreen
//                     style: TextStyle(fontSize: 22, color: Colors.black),
//                     children: [
//                       TextSpan(text: "Fuck up"),
//                       TextSpan(text: " Suck up", style: TextStyle(color: Colors.green )),
//                       TextSpan(text: "Flutter", style: TextStyle(
//                           fontSize: 44,
//                           fontWeight: FontWeight.bold,
//                           fontStyle: FontStyle.italic,
//                           color: Colors.red
//                       )),
//                     ]
//                 ),
//               ),
//
//               SizedBox(height: 50,),
//               Text("60, Showing the icon Widge  t"),
//               SizedBox(height: 50,),
//               Icon(
//                 Icons.settings,
//                 size: 44,
//                 color: Colors.black,
//               ),
//
//               SizedBox(height: 50,),
//               Text("61, Showing FontAwesomeIcon using ext  rnal liblary"),
//               SizedBox(height: 50,),
//
//
//               FaIcon(
//                 FontAwesomeIcons.apple,
//                 size: 221,
//                 color: Colors.green,
//               ),
//
//               FaIcon(
//                 FontAwesomeIcons.person,
//                 size: 222,
//                 color: Colors.orange,
//               ),
//               SizedBox(height: 50,),
//               Text("Showing the use of Positioned widget"),
//               SizedBox(height: 50,),
//
//
//               Container(
//                 height: 400,
//                 width: 400,
//                 color: Colors.blueGrey,
//                 child: Stack(
//
//                     children: [
//
//                       Positioned(
//                         bottom: 22,
//                         left: 121,
//                         child: Container(
//                           height: 100,
//                           width: 111,
//                           color: Colors.green,
//                         ),
//                       ),
//                     ]
//                 ),
//               ),
//
//
//               SizedBox(height: 50,),
//               Text("Showing the use of ConstrainedBos"),
//               SizedBox(height: 50,),
//
//               ConstrainedBox(
//                 constraints: BoxConstraints(
//                     maxHeight: 300,
//                     maxWidth: 300,
//                     minHeight: 222,
//                     minWidth: 250
//                 ),
//
//                 child: ElevatedButton(onPressed: (){}, child: Text("Button")),
//               ),
//               SizedBox(height: 50,),
//
//               ConstrainedBox(
//                 constraints: BoxConstraints(
//                     maxWidth: 101,
//                     maxHeight: 100
//                 ),
//                 child: Text("Fuc Fuc FucFuc Fuc FucFuc Fuc FucFuc Fuc FucFuc Fuc FucFuc Fuc FucFuc Fuc Fuc",
//                   style: TextStyle(fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       overflow: TextOverflow.fade
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 50,),
//               Text("*66, Switching another page"),
//               SizedBox(height: 50,),
//
//               ElevatedButton(
//                   onPressed: (){
//                     Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                             builder: (context){
//                               return IntroductionPage("");
//                             }
//                         )
//                     );
//                   },
//                   child: Text("Switch Intro page", style: TextStyle(fontSize: 25, color: Colors.blue,
//                       fontWeight: FontWeight.bold),)
//               ),
//
//               SizedBox(height: 100,),
//               Text("Passing Data from one page to another page"),
//               SizedBox(height: 50,),
//
//               SizedBox(
//                 width: 200,
//                 child: TextField(
//                   enabled: false,
//                   controller: userInputTemporaryData,
//                 ),
//               ),
//
//               SizedBox(height: 50,),
//               ElevatedButton(
//                   onPressed: (){
//                     Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                             builder: (context){
//                               return IntroductionPage(userInputTemporaryData.text.toString());
//                             }
//                         )
//                     );
//                   },
//                   child: Text("Switch Intro page with some data", style: TextStyle(fontSize: 25, color: Colors.blue,
//                       fontWeight: FontWeight.bold),)
//               ),
//
//               SizedBox(height: 50,),
//               Text("Showing RangeSlider widget"),
//               SizedBox(height: 50,),
//               RangeSlider(
//                 values: _currentRangeValues,
//                 min: 0,
//                 max: 100,
//                 divisions: 10,
//                 labels: RangeLabels(
//                   _currentRangeValues.start.round().toString(),
//                   _currentRangeValues.end.round().toString(),
//                 ),
//                 onChanged: (RangeValues values) {
//                   setState(() {
//                     _currentRangeValues = values;
//                   });
//                 },
//               ),
//               Text(
//                 "Selected Range: ${_currentRangeValues.start.round()} - ${_currentRangeValues.end.round()}",
//                 style: TextStyle(fontSize: 16),
//               ),
//
//               SizedBox(height: 50,),
//               Text("Showing Foo Animation use in Animated Container"),
//               SizedBox(height: 50,),
//
//
//
//               Container(
//                 height: 500,
//                 width: double.infinity,
//                 child: ListWheelScrollView(
//                     itemExtent: 100,
//                     children: [
//
//                       Container(
//                         width: 400,
//                         color: Colors.teal,
//                       ),
//                       Container(
//                         width: 400,
//                         color: Colors.orange,
//                       ),
//                       Container(
//                         width: 400,
//                         color: Colors.pink,
//                       ),
//                       Container(
//                         width: 400,
//                         color: Colors.blue,
//                       ),
//                       Container(
//                         width: 400,
//                         color: Colors.green,
//                       ),
//                       Container(
//                         width: 400,
//                         color: Colors.greenAccent,
//                       ),
//                       Container(
//                         width: 400,
//                         color: Colors.black,
//                       ),
//                       Container(
//                         width: 400,
//                         color: Colors.red,
//                       ),
//
//                     ]
//                 ),
//               ),
//
//               SizedBox(height: 200,),
//               Text("Showing ListWhile with map"),
//               SizedBox(height: 100,),
//
//               Container(
//                 height: 500,
//                 width: double.infinity,
//
//                 child: ListWheelScrollView(
//                   itemExtent: 110,
//                   children: whileArray.map(
//                           (myValues){
//                         return Container(
//                           width: 400,
//                           color: Colors.teal,
//                           child: Center(child: Text("$myValues",
//                             style: TextStyle(fontSize: 33, color: Colors.greenAccent
//                             ),
//                           )),
//                         );
//
//                       }).toList(),
//                 ),
//               ),
//
//
//               SizedBox(height: 100,),
//               Text("Showing ClipRRect Widget"),
//               SizedBox(height: 50,),
//
//               ClipRRect(
//
//                 borderRadius: BorderRadius.only(topRight: Radius.circular(111)),
//                 child: Image.asset("assets/images/Royalroyce4.png", height: 350, width: 300, fit: BoxFit.fill,),
//               ),
//
//               SizedBox(height: 50,),
//               ClipRRect(
//                 borderRadius: BorderRadius.only(topLeft: Radius.circular(242)),
//                 child: Text("ClipRRect", style: TextStyle(fontSize: 44),),
//               ),
//
//
//               SizedBox(height: 100,),
//               Text("Showing Gredient"),
//               SizedBox(height: 50,),
//
//               Container(
//                 height: 200,
//                 width: 350,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                       colors: [
//
//                         Colors.greenAccent,
//                         Colors.red,
//                         Colors.blue
//                       ]
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 100,),
//               Container(
//                 height: 200,
//                 width: 350,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     // X , Y axis
//                       begin: FractionalOffset(0.2, 0.9),
//                       // X , Y axis
//                       end: FractionalOffset(0.5, 0.2),
//
//                       // Stopes are used to decide how many portion occupie the particular color
//                       stops: [0.1, 0.8],
//                       colors: [
//
//                         Color(0xff30cfd0),
//                         Color(0xff330867)//022 Morpheus DenGet .PNG#30cfd0→#330867
//                       ]
//                   ),
//                 ),
//               ),
//
//
//               SizedBox(height: 100,),
//               Container(
//                 height: 200,
//                 width: 350,
//                 decoration: BoxDecoration(
//                   gradient: RadialGradient(
//                       center: Alignment.topCenter,
//                       // X , Y axis
//                       // Stopes are used to decide how many portion occupie the particular color
//                       stops: [0.1, 0.8],
//                       colors: [
//
//                         Color(0xff30cfd0),
//                         Color(0xff330867)//022 Morpheus DenGet .PNG#30cfd0→#330867
//                       ]
//                   ),
//                 ),
//               ),
//
//
//               SizedBox(height: 100,),
//               Text("*78, Showing How to mapping list into Widget"),
//               SizedBox(height: 50,),
//               Container(
//                 height: 500,
//                 width: double.infinity,
//
//                 child: ListView(
//                   children: myMapArray.map((values){
//                     return Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: ListTile(
//                           leading: Icon(
//                             Icons.person,
//                             color: Colors.green,
//                             size: 55,
//                           ),
//
//                           title: Text("${values["name"]}"),
//                           subtitle: Text("${values["Contact"]}"),
//                           trailing: Text("${values["Msg"]}", style: TextStyle(color: Colors.red.shade300),)
//                       ),
//                     );
//                   }).toList(),
//                 ),
//               ),
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//               SizedBox(height: 500,)
//
//             ],
//           ),
//         )
//
//       //------------------------
//       // This trailing comma makes auto-formatting nicer for build methods.
//     );
//   }
// }
//
//
//
//
//
//
//
//
//
//
//
//
//
//
// =================
//
// =========
//
//
//
//
//
//
//
//
// ==========
//
// =========
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
// ================
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
// =========
//
// //
// import 'dart:async';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:my_first_app/5_bottom_navigation_bar.dart';
// import 'package:my_first_app/6_silver_appbar.dart';
// import 'package:my_first_app/ui_helper/util.dart';
// import 'package:quickalert/quickalert.dart';
//
// import '7_safe_area.dart';
//
// class MultipleWidgets extends StatefulWidget{
//   @override
//   State<StatefulWidget> createState() {
//     // TODO: implement createState
//     return StatesOfMultipleWidgets();
//   }
// }
//
// class StatesOfMultipleWidgets extends State{
//
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return GetMaterialApp(
//       debugShowCheckedModeBanner: false,
//
//       home: HomePage(),
//     );
//   }
// }
//
//
// class HomePage extends StatefulWidget{
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   bool isChecked = false;
//
//   final List<Map<String, dynamic>> checkBoxList = [
//     {"title" : "CheckBox 1", "value" : false},
//     {"title" : "CheckBox 2", "value" : false},
//     {"title" : "CheckBox 3", "value" : false},
//     {"title" : "CheckBox 4", "value" : false},
//     {"title" : "CheckBox 5", "value" : false},
//   ];
//
//
//
//
//   List chipData = [
//     {"name" : "Dipak Rajput", "image" : "assets/images/Royalroyce4.png", "selected" : false},
//     {"name" : "Suraj Rajput", "image" : "assets/images/Royalroyce4.png", "selected" : false},
//     {"name" : "Santosh Rajput", "image" : "assets/images/Royalroyce4.png", "selected" : false},
//     {"name" : "Kuldip Rajput", "image" : "assets/images/Royalroyce4.png", "selected" : false},
//     {"name" : "Ajit Rajput", "image" : "assets/images/Royalroyce4.png", "selected" : false},
//     {"name" : "Kishor Rajput", "image" : "assets/images/Royalroyce4.png", "selected" : false},
//   ];
//
//   List<String> dropDownItemsElements = <String>[
//     "Kela",
//     "Apple",
//     "Orange",
//     "Cheri",
//     "Grapes"
//   ];
//
//   String selectedDropdownItem = "Kela";
//
//   String? radioGroupValue = "male";
//   String? radioListTileGroupValue = "Fuck";
//
//
//   bool switchValue = false;
//
//   bool activeState = true;
//   int myCurrentState = 0;
//
//
//
//   int currentPageViewIndex = 0;
//
//
//   List pageViewBuilderColors = [
//     Colors.tealAccent,
//     Colors.teal,
//     Colors.blue,
//     Colors.green,
//     Colors.greenAccent,
//     Colors.lightGreenAccent,
//     Colors.yellow
//   ];
//
//   List pageViewBuilderContent = [
//     "This is page one",
//     "Welcome page  two",
//     "Fuck of page three",
//     "Ghatu four",
//     "Soni lioney",
//     "Joney since",
//     "Miya Khalipha"
//   ];
//
//
//
//   //int bottomNavigationBarSelectedIndex = 0;
//
//   bool isVisible = true;
//
//
//
//   List<int> reOrderabelItems = List<int>.generate(11, (index) => index);
//
//
//
//
//
//   int timerCount = 0;
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Scaffold(
//       drawer: Drawer(
//         // backgroundColor: Colors.blue.shade200,
//         // surfaceTintColor: Colors.teal,
//         // shadowColor: Colors.teal,
//         width: 323,
//         elevation: 22,
//         semanticLabel: "Drawer",
//         child: UserAccountsDrawerHeader(
//             currentAccountPicture: Icon(Icons.person),
//             accountName: Text("Accpunt Name"),
//             accountEmail: Text("Emain")
//         ),
//       ),
//
//
//       endDrawer: Drawer(
//           child: ElevatedButton(
//             onPressed: (){
//               Navigator.pop(context);
//               //Scaffold.of(context).closeDrawer();
//
//             },
//             child: Text("X"),
//           )
//       ),
//
//
//       appBar: AppBar(
//         backgroundColor: Colors.blue,
//       ),
//
//
//
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             SizedBox(height: 50,),
//             Text("1, showing Toltip Widget"),
//             SizedBox(height: 50,),
//             Tooltip(
//               message: "This is Circle Avatar",
//               height: 22,
//               child: CircleAvatar(),
//             ),
//
//
//             SizedBox(height: 50,),
//             Text("2, showing checkbox Widget"),
//
//             SizedBox(height: 50,),
//
//             Checkbox(
//                 checkColor: Colors.green,
//                 value: isChecked,
//                 onChanged: (newValue)
//                 {
//                   isChecked = newValue!;
//                   setState(() {
//
//                   });
//                 }),
//
//             SizedBox(height: 50,),
//
//             Text("Or we can use listView.builder for build multiple check box"),
//
//             SizedBox(height: 50,),
//
//             Container(
//               padding: EdgeInsets.all(22),
//               height: 500,
//               width: double.infinity,
//               child: ListView.builder(
//                   itemCount: checkBoxList.length,
//                   itemBuilder: (context, index){
//                     return CheckboxListTile(
//                         title: Text("${checkBoxList[index]['title']}"),
//                         value: checkBoxList[index]['value'],
//                         onChanged: (changedValue){
//                           checkBoxList[index]['value'] = changedValue;
//                           setState(() {
//
//                           });
//                         }
//                     );
//                   }
//               ),
//             ),
//
//             SizedBox(height: 50,),
//             Text("3, Showing chip Widget"),
//
//             SizedBox(height: 50,),
//
//             Chip(
//               label: Text("Chip heere"),
//               labelStyle: TextStyle(color: Colors.blue),
//               avatar: Icon(
//                   Icons.person
//               ),
//
//               deleteIcon: Icon(
//                 Icons.cancel,
//                 color: Colors.red,
//
//               ),
//
//               onDeleted: (){
//
//               },
//
//               autofocus: true,
//               elevation: 1,
//             ),
//
//             SizedBox(height: 40,),
//
//             Container(
//               height: 400,
//               width: double.infinity,
//               child : ListView.builder(
//                   itemCount: chipData.length,
//                   itemBuilder: (context, index){
//                     return  InputChip(
//                       label: Text("${chipData[index]['name']}"),
//                       avatar: Image.asset(chipData[index]['image']),
//                       selected: chipData[index]['selected'],
//                       selectedColor: Colors.green,
//
//                       onPressed: (){
//                         chipData[index]['selected'] = !chipData[index]['selected'];
//                         setState(() {
//
//                         });
//                       },
//
//                       onDeleted: (){
//                         chipData.removeAt(index);
//                         setState(() {
//
//                         });
//                       },
//                     );
//                   }
//               ),
//             ),
//
//             SizedBox(height: 50,),
//             Text("4, Showing Timer.periodic function, which cal again and agian with a paricular time as we provide"),
//             SizedBox(height: 50,),
//             ElevatedButton(onPressed: (){
//               Timer.periodic(
//                   Duration(seconds: 1),
//                       (timer){
//                     debugPrint("Timer.periodic function called");
//                     timerCount++;
//                     setState(() {
//
//                     });
//                   }
//               );
//             },
//               child: Text("Start timmer $timerCount"),
//             ),
//
//             SizedBox(height: 50,),
//
//             Text("4, Showing Future.delay function, which execute after some time delay,"),
//             SizedBox(height: 50,),
//
//             ElevatedButton(onPressed: (){
//               Future.delayed(
//                   Duration(seconds: 4),
//                       (){
//                     debugPrint("Future.delayed called after 4 secons");
//                   }
//               );
//             },
//                 child: Text("Future.delay")
//             ),
//
//
//             SizedBox(height: 50),
//             Text("5, Showing the use of DropDown button, when we want to show out multiple content in small size then use Dwopdown button insted of check box"),
//
//             SizedBox(height:  50,),
//
//             DropdownButton(
//                 value: selectedDropdownItem,
//                 items: dropDownItemsElements.map((valueFromList){
//                   return DropdownMenuItem<String>(
//                       value: valueFromList,
//                       child: Text("$valueFromList")
//                   );
//                 }).toList(),
//                 onChanged: (chengedValues){
//                   selectedDropdownItem = chengedValues.toString();
//                   debugPrint("$selectedDropdownItem");
//                   setState(() {
//
//                   });
//                 }
//             ),
//
//
//
//
//             SizedBox(height: 50,),
//             Text("6, Use Radio Buttons when we have small number of items"),
//             SizedBox(height: 50,),
//
//             Radio(
//                 value: "male",
//                 groupValue: radioGroupValue,
//                 onChanged: (selectedValue)
//                 {
//                   radioGroupValue = selectedValue;
//                   debugPrint(radioGroupValue);
//                   setState(() {
//
//                   });
//                 }
//             ),
//             Radio(
//                 value: "female",
//                 groupValue: radioGroupValue,
//                 onChanged: (selectedValue)
//                 {
//                   radioGroupValue = selectedValue;
//                   debugPrint(radioGroupValue);
//                   setState(() {
//
//                   });
//                 }
//             ),
//             Radio(
//                 value: "3G",
//                 groupValue: radioGroupValue,
//                 onChanged: (selectedValue)
//                 {
//                   radioGroupValue = selectedValue;
//                   debugPrint(radioGroupValue);
//                   setState(() {
//
//                   });
//                 }
//             ),
//
//             SizedBox(height: 50,),
//
//             RadioListTile(
//                 title: Text("Fuck"),
//                 value: "Fuck",
//                 groupValue: radioListTileGroupValue,
//                 onChanged: (newValue){
//                   radioListTileGroupValue = newValue;
//                   debugPrint(radioListTileGroupValue);
//                   setState(() {
//
//                   });
//                 }
//             ),
//             RadioListTile(
//                 title: Text("Suck"),
//                 value: "Suck",
//                 groupValue: radioListTileGroupValue,
//                 onChanged: (newValue){
//                   radioListTileGroupValue = newValue;
//                   debugPrint(radioListTileGroupValue);
//                   setState(() {
//
//                   });
//                 }
//             ),
//
//
//             SizedBox(height: 50,),
//             Text("7, Switch like electric button"),
//             SizedBox(height: 50,),
//
//             Switch(
//                 value: switchValue,
//                 onChanged: (newValue){
//                   switchValue = newValue;
//                   print(switchValue);
//
//
//                   if(switchValue == true)
//                   {
//                     Get.changeTheme(ThemeData.dark());
//                   }
//                   else{
//                     Get.changeTheme(ThemeData.light());
//                   }
//                   setState(() {
//
//                   });
//                 }
//             ),
//
//
//             SizedBox(height: 50,),
//             Text("8, InteractiveViewer are used for zoom in or zoom out funcanality of any its child widget"),
//             SizedBox(height: 50,),
//
//             Container(
//               height: 300,
//               width: double.infinity,
//               color: Colors.green.shade300,
//               child: InteractiveViewer(
//                 child: Image.asset("assets/images/Royalroyce4.png"),
//               ),
//             ),
//
//             SizedBox(height: 110,),
//             Text("9 AlertDialog used for showing alert box"),
//             SizedBox(height: 50,),
//
//             ElevatedButton(
//               onPressed: (){
//                 showDialog(
//                   //barrierColor: Colors.red,
//                   //barrierDismissible: false,
//                     barrierLabel: "F dede xxxxxxxxxxxxxxx",
//                     //useSafeArea: false,
//                     context: context,
//                     builder: (context){
//                       return AlertDialog(
//                         scrollable: true,
//                         backgroundColor: Colors.tealAccent,
//                         iconColor: Colors.yellow,
//                         shadowColor: Colors.red,
//                         content: Text("Content here"),
//                         title: Text("this is the Title"),
//                         titlePadding: EdgeInsets.only(left: 30),
//                         icon: Icon(Icons.quick_contacts_dialer_outlined),
//
//                         actions: [
//                           TextButton(
//                               onPressed: (){
//                                 Navigator.pop(context);
//                               },
//                               child: Text("Yes")
//                           ),
//                           TextButton(
//                               onPressed: (){
//                                 Navigator.pop(context);
//                               },
//                               child: Text("Yes")
//                           ),
//
//                           TextButton(
//                               onPressed: (){
//                                 //Get.back();
//                                 Navigator.pop(context);
//                               },
//                               child: Text("No")
//                           ),
//                           TextButton(
//                               onPressed: (){
//                                 //Get.back();
//                                 Navigator.pop(context);
//                               },
//                               child: Text("No")
//                           ),
//                         ],
//                       );
//                     }
//                 );
//               },
//               child: Text("Show AlertDialog"),
//             ),
//
//             SizedBox(height: 111,),
//             Text("10 showing quickAlert box provided by flutter"),
//             SizedBox(height: 50,),
//
//             ElevatedButton(
//               onPressed: (){
//                 QuickAlert.show(
//                   context: context,
//                   type: QuickAlertType.success,
//                   //title: "Fuck U beach",
//                   text: "Hell mothu",
//                   titleAlignment: TextAlign.start,
//                   animType: QuickAlertAnimType.scale,
//                   cancelBtnText: "Cancel",
//                   cancelBtnTextStyle: TextStyle(color: Colors.blue),
//                   showCancelBtn: true,
//                   autoCloseDuration: Duration(seconds: 5),
//                   disableBackBtn: true,
//                   onCancelBtnTap: (){
//
//                   },
//                   onConfirmBtnTap: (){
//                     debugPrint("Confirmed tapped");
//                   },
//                 );
//               },
//               child: Text("Show QuickAlert Dialog"),
//             ),
//
//             SizedBox(height: 50,),
//             Text("11, CircularProgressIndicator"),
//             SizedBox(height: 50,),
//
//             CircularProgressIndicator(
//               value: 0.8,
//               backgroundColor: Colors.tealAccent,
//               color: Colors.green,
//               //valueColor:
//               strokeWidth: 9,
//               strokeAlign: 6.0,
//               semanticsLabel: "Sementic lebel",
//               semanticsValue: "Sementic value",
//
//             ),
//
//
//             SizedBox(height: 100,),
//             Text("11, Stepper for step by step process"),
//             SizedBox(height: 50,),
//
//             Container(
//               height: 500,
//               width: double.infinity,
//               color: Colors.white,
//
//               child: Stepper(
//                   currentStep: myCurrentState,
//                   onStepContinue: (){
//                     if(myCurrentState < 2){
//                       myCurrentState++;
//                       setState(() {
//
//                       });
//                     }
//                   },
//
//                   onStepCancel: (){
//                     if(myCurrentState > 0){
//                       myCurrentState--;
//                       setState(() {
//
//                       });
//                     }
//                   },
//                   onStepTapped: (currentIndex){
//                     myCurrentState = currentIndex;
//                     setState(() {
//
//                     });
//                   },
//                   //physics: ScrollPhysics(),
//                   type: StepperType.vertical,
//                   elevation: 11,
//                   connectorThickness: 4,
//                   stepIconHeight: 66,
//                   stepIconWidth: 66,
//                   stepIconMargin: EdgeInsets.all(44),
//                   steps: [
//                     Step(
//                       isActive: myCurrentState >= 0 ? true : false,
//                       title: Text("Stepper 1"),
//                       content: Text("Content one of Stepper 1"),
//
//                     ),
//
//                     Step(
//                         isActive: myCurrentState >= 1 ? true : false,
//                         title: Text("Stepper 2"),
//                         content: Text("Content one of Stepper 2")
//                     ),
//
//                     Step(
//                         isActive: myCurrentState >= 2 ? true : false,
//                         title: Text("Stepper 3"),
//                         content: Text("Content one of Stepper 3")
//                     )
//                   ]
//               ),
//             ),
//
//             SizedBox(height: 100,),
//             Text("12, PageView sidget use for swap multiple page without navigating"),
//             SizedBox(height: 50,),
//
//             Container(
//               height: 600,
//               width: double.infinity,
//               color: Colors.white,
//
//
//               child: PageView(
//
//                 onPageChanged: (currenIndex){
//                   currentPageViewIndex = currenIndex;
//                 },
//
//                 scrollDirection: Axis.horizontal,
//                 pageSnapping: false,
//                 children: [
//                   Container(
//                     child: Center(child: Text("Page 1")),
//                     color: Colors.pink,
//                   ),
//                   Container(
//                     child: Center(child: Text("this is page 2")),
//                     color: Colors.yellow,
//                   ),
//                   Container(
//                     child: Center(child: Text("Welcome to last page")),
//                     color: Colors.green,
//                   )
//                 ],
//               ),
//             ),
//
//
//             SizedBox(height: 100,),
//             Text("13, PageView.builder are similar to pageView but, if we want to create large number of page with same design use PageViwe.Builder"),
//             SizedBox(height: 50,),
//
//
//             Container(
//               height: 400,
//               color: Colors.orange,
//
//               child: PageView.builder(
//                   itemCount: pageViewBuilderContent.length,
//                   itemBuilder: (context, index){
//                     return Container(
//                       height: 300,
//                       width: 300,
//                       color: pageViewBuilderColors[index],
//                       child: Center(
//                           child: Text("${pageViewBuilderContent[index]}", style: TextStyle(fontSize: 33),)
//                       ),
//                     );
//                   }
//               ),
//             ),
//
//             SizedBox(height: 100,),
//             Text("14, Show BottomNavigationBar in next page"),
//             SizedBox(height: 50,),
//             ElevatedButton(
//               onPressed: (){
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context){
//                       return BottomNavigationBarPage();
//                     })
//                 );
//               },
//               child: Text("Show NavBar Page"),
//             ),
//
//
//
//
//             SizedBox(height: 100,),
//             Text("15, Show Silver AppBar in next page"),
//             SizedBox(height: 50,),
//             ElevatedButton(
//               onPressed: (){
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context){
//                       return SilverAppBar();
//                     })
//                 );
//               },
//               child: Text("Show Silver app Bar Page"),
//             ),
//
//             SizedBox(height: 100,),
//             Text("16, Visibility widget used to control the visibility of its child widgets"),
//             SizedBox(height: 50,),
//
//
//             Visibility(
//               visible: isVisible,
//               maintainState: true,
//               maintainSize: true,
//               maintainAnimation: true,
//               maintainInteractivity: true,
//               child: Container(
//                 height: 200,
//                 width: 300,
//                 color: Colors.green,
//               ),
//             ),
//
//             SizedBox(height: 50,),
//             ElevatedButton(onPressed: (){
//               isVisible = !isVisible;
//               setState(() {
//
//               });
//             },
//                 child: Text("Show/Hide")
//             ),
//
//
//
//
//             SizedBox(height: 150,),
//             Text("17, Showing Normal BottomSheet "),
//             SizedBox(height: 50,),
//
//             ElevatedButton(onPressed: (){
//               showModalBottomSheet(
//                   backgroundColor: Colors.teal,
//
//                   context: context,
//                   isDismissible: true,
//                   builder: (context){
//                     return Container(
//
//                       height: 450,
//                       width: 420,
//
//                       child: Column(
//                         children: [
//                           InkWell(
//                               onTap: (){},
//                               child: Icon(Icons.flag, size: 64, color: Colors.green,)),
//                           Text("Flutter Bottom sheet"),
//
//                         ],
//                       ),
//                     );
//                   }
//               );
//             },
//               child: Text("Show BottomSheet"),
//             ),
//
//             SizedBox(height: 150,),
//             Text("18, RefreshIndicator used to add refresh funcanality ina scrollable widget"),
//             SizedBox(height: 50,),
//
//             Container(
//               height: 400,
//               width: double.infinity,
//               color: Colors.black12,
//
//               child: RefreshIndicator(
//                   child: ListView.builder(
//                       itemCount: 34,
//                       itemBuilder: (context, index){
//                         return Text("hello g");
//                       }
//                   ),
//                   onRefresh: () async {
//                     await Future.delayed(Duration(microseconds: 500));
//                   }
//               ),
//             ),
//
//
//             SizedBox(height: 150,),
//             Text("19, IndexStack Widget are used to populate each other and display only one at a time based on it's index"),
//             SizedBox(height: 50),
//             Container(
//               height: 200,
//               width: 200,
//               color: Colors.teal,
//               child: IndexedStack(
//                 index: 1,
//                 children: [
//                   Container(
//                     height: 100,
//                     width: 100,
//                     color: Colors.blue,
//                   ),
//
//                   Text("this is index 1"),
//
//                   Container(
//                     color: Colors.greenAccent,
//                   )
//
//                 ],
//               ),
//             ),
//
//
//
//
//
//             SizedBox(height: 150,),
//             Text("20, DataTable is used to Show data in tabular formate, where row represent heder and Column represent body data"),
//             SizedBox(height: 50,),
//
//
//             Container(
//               height: 400,
//               width: double.infinity,
//               color: Colors.white,
//
//               child: DataTable(
//                   columns: [
//                     DataColumn(label: Text("Id")),
//                     DataColumn(label: Text("name")),
//                     DataColumn(label: Icon(Icons.email))
//                   ],
//                   rows: [
//                     DataRow(cells: [
//                       DataCell(Text("7285")),
//                       DataCell(Text("Dipak Rajput")),
//                       DataCell(Text("chatur00000@gmail.com"))
//                     ]),
//
//
//                     DataRow(cells: [
//                       DataCell(Text("xxx")),
//
//                       DataCell(Row(children: [
//                         Text("Soni "),
//                         Text("Chut")
//                       ])),
//
//                       DataCell(Text("FuckSoni@gmail.com"))
//                     ])
//                   ]
//               ),
//             ),
//
//
//
//             SizedBox(height: 150,),
//             Text("22, ClipOval mainly used for provide oval Shape of its child"),
//             SizedBox(height: 50,),
//
//             ClipOval(
//               clipBehavior: Clip.antiAlias,
//               child: Container(
//                 height: 200,
//                 width: 200,
//                 color: Colors.purple,
//               ),
//             ),
//
//
//
//
//             SizedBox(height: 150,),
//             Text("23, ReOrderableListView is used ot drag and drop out list item as we want"),
//             SizedBox(height: 50,),
//
//
//             Container(
//               height: 400,
//               width: double.infinity,
//               color: Colors.white,
//
//               child:
//               ReorderableListView(
//                   children: [
//                     for(int i = 0; i < reOrderabelItems.length; i++)
//                       ListTile(
//                         key: Key(reOrderabelItems[i].toString()),
//                         title: Text("item $i"),
//                       )
//                   ],
//                   onReorder: (int oldIndex, int newIndex){
//
//                     setState(() {
//                       if(newIndex > oldIndex) {newIndex -= 1;}
//                       final int item = reOrderabelItems[oldIndex];
//                       reOrderabelItems.removeAt(oldIndex);
//                       reOrderabelItems.insert(newIndex, item);
//                     });
//
//                     setState(() {
//
//                     });
//                   }
//               ),
//             ),
//
//             SizedBox(height: 50,),
//             Text("24, Alignment widget is used to align it's child to a specific posotion"),
//             SizedBox(height: 50,),
//
//             Container(
//               height: 200,
//               width: 200,
//               color: Colors.teal,
//               child: Align(
//                 // alignment: Alignment.topLeft,
//
//                 alignment: Alignment(.04, 0.7),
//                 child: Text("Alignment wid  get"),
//               ),
//             ),
//
//
//
//
//
//             SizedBox(height: 50,),
//             Text("25, Spacet widget is used for filll the abilable space between widgets"),
//             SizedBox(height: 50,),
//
//             Container(
//               height: 200,
//               width: 300,
//               color: Colors.white,
//
//               child: Column(
//                 children: [
//                   Text("Spacer"),
//                   Spacer(
//                     flex: 1,
//                   ),
//                   Text("Used for"),
//                   Spacer(
//                     flex: 1,
//                   ),
//                   Text("avialable space"),
//                 ],
//               ),
//             ),
//
//
//             SizedBox(height: 50,),
//             Text("26, LimiteBox is used to Control max and min height and width of it's child widget"),
//             SizedBox(height: 50,),
//
//
//
//             Container(
//
//               height: 300,
//               width: double.infinity,
//               color: Colors.white,
//
//               child: LimitedBox(
//                 //maxHeight: 100,
//                 child: Column(
//                   children: [
//                     Text("Child 1"),
//                     Text("Child 2"),
//                     Text("Child 2"),
//                     Text("Child 2"),
//                     Text("Child 2"),
//                     Text("Child 2"),
//                     Text("Child 2"),
//                     Text("Child 2"),
//                     Text("Child 2"),
//                     Text("Child 2"),
//                     Text("Child 2"),
//
//                   ],
//                 ),
//               ),
//
//
//             ),
//
//             // ConstrainedBox(
//             //     constraints: BoxConstraints(
//             //   maxHeight: 120,
//             //   maxWidth: 332
//             // ),
//             //
//             //   child: Container(
//             //     height: 33,
//             //     width: 22,
//             //     color: Colors.red,
//             //   ),
//             // ),
//
//
//
//
//             SizedBox(height: 100,),
//             Text("27, Intrinsic height and width are used to give similar height and width of it's child, which have unbounded height and width like row , column list etc"),
//             SizedBox(height: 50),
//
//
//             IntrinsicHeight(
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//
//                 children: [
//                   Container(
//                     height: 100,
//                     width: 70,
//                     color: Colors.greenAccent,
//                   ),
//                   Container(
//                     height: 260,
//                     width: 50,
//                     color: Colors.pink,
//                   ),
//                   Container(
//                     height: 50,
//                     width: 110,
//                     color: Colors.teal,
//                   ),
//                 ],
//               ),
//             ),
//
//
//
//
//             SizedBox(height: 100,),
//             Text("28, Showing SageArea in next page"),
//             SizedBox(height: 50,),
//
//             ElevatedButton(onPressed: (){
//               Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context){
//                     return SafeAreaPage();
//                   })
//               );
//             },
//               child: Text("show SafeArea"),
//             ),
//
//
//
//
//
//             SizedBox(height: 100,),
//             Text("29, Dismissible Widget"),
//             SizedBox(height: 50,),
//
//             Dismissible(
//               key: Key("1"),
//
//               background: Center(child: Text("This is Baground")),
//               secondaryBackground: Text("This is secondry Baground"),
//               direction: DismissDirection.horizontal,
//               resizeDuration: Duration(seconds: 4),
//
//               onDismissed: (direction){
//
//                 debugPrint("widget Dismissed");
//               },
//
//               confirmDismiss: (direction) async {
//                 return await showDialog(
//                   context: context,
//                   builder: (context) => AlertDialog(
//                     title: Text("Delete?"),
//                     content: Text("Are you sure?"),
//                     actions: [
//                       TextButton(
//                         child: Text("Cancel"),
//                         onPressed: () => Navigator.of(context).pop(false),
//                       ),
//                       TextButton(
//                         child: Text("Yes"),
//                         onPressed: () => Navigator.of(context).pop(true),
//                       ),
//                     ],
//                   ),
//                 );
//               },
//
//               child: Container(
//                 height: 100,
//                 width: 400,
//                 color: Colors.yellow,
//               ),
//             ),
//             SizedBox(height: 100,),
//             Text("29, Dismissible Widget"),
//             SizedBox(height: 50,),
//
//             Dismissible(
//               key: Key("2"),
//               child: Container(
//                 height: 100,
//                 width: 400,
//                 color: Colors.yellow,
//               ),
//             ),
//
//
//             SizedBox(height: 100,),
//             Text("30, ShaderMask widget is used to apply gradient of any widget"),
//             SizedBox(height: 50,),
//
//
//             ShaderMask(
//               blendMode: BlendMode.srcIn,
//               shaderCallback: (myValues){
//                 return LinearGradient(
//                     begin: Alignment.topLeft,
//                     colors: [
//                       Colors.teal,
//                       Colors.greenAccent
//                     ]
//                 ).createShader(myValues);
//               },
//
//               child: Text("ShaderMask", style: TextStyle(fontSize: 66, fontWeight: FontWeight.bold),),
//             ),
//
//
//             SizedBox(height: 100,),
//             Text("31, Transform Widget is used to rotate, Scale and align a specific position to it's child"),
//             SizedBox(height: 50,),
//             Text("TransForm.Rotate widget"),
//             SizedBox(height: 50,),
//
//             Transform.rotate(
//               alignment: Alignment.center,
//               angle: 0.6, // Rotate almost 90 degree which provide in radian
//               origin: Offset(0, 0),
//               child: Container(
//                 height: 200,
//                 width: 200,
//                 color: Colors.blue,
//               ),
//             ),
//
//
//             SizedBox(height: 100,),
//             Text("TransForm.Scale widget"),
//
//             Transform.scale(
//
//               // scaleX: 3,
//               // scaleY: 0.9, // provide in gradin
//               scale: 1.0,
//               child:  Container(
//                 height: 100,
//                 width: 100,
//                 color: Colors.teal,
//               ),
//             ),
//
//
//
//             SizedBox(
//               height: 100,
//             ),
//             Text("TransForm.Transform is used to set the position of it's child widget in  x or y direction"),
//             SizedBox(height: 50,),
//
//             Container(
//               height: 400,
//               width: 400,
//               color: Colors.deepPurple,
//               child: Transform.translate(
//                 offset: Offset(33, 111),
//                 child: Text("Transform.translate",
//                   style: TextStyle(
//                       fontSize: 27,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.yellow
//                   ),),
//               ),
//             ),
//
//
//
//
//             SizedBox(height: 150,),
//             Text("32, AboutDialog is used to show the information about app, like verison, name, logo, licence etc"),
//             SizedBox(height: 50,),
//
//             ElevatedButton(onPressed: (){
//               showAboutDialog(
//                   context: context,
//                   applicationName: "AboutDialog",
//                   applicationIcon: FlutterLogo(),
//                   applicationVersion: "1.0",
//
//
//                   children: [
//
//                     Text("Child1"),
//                     Icon(Icons.face),
//                     Text("Child2"),
//                   ]
//               );
//             },
//                 child: Text("Show AboutDialog")
//             ),
//
//
//
//
//
//             SizedBox(height: 100,),
//             Text("33, SnackBar is used to show pop-up message for sort time"),
//             SizedBox(height: 50,),
//
//
//             ElevatedButton(onPressed: (){
//               ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     backgroundColor: Colors.teal,
//                     elevation: 22,
//                     //margin: EdgeInsets.all(22),
//                     padding: EdgeInsets.all(12),
//
//                     showCloseIcon: true,
//                     dismissDirection: DismissDirection.horizontal,
//                     clipBehavior: Clip.antiAlias,
//                     action: SnackBarAction(
//                         label: "Action",
//                         onPressed: (){
//                           debugPrint("SnackBar Action printed");
//                         }
//                     ),
//
//                     behavior: SnackBarBehavior.fixed,
//                     //shape:
//                     //width: 222,
//                     content: Text("Item deleted"),
//                     duration: Duration(seconds: 3),
//                   )
//               );
//             },
//                 child: Text("ShowSnackBar")
//             ),
//
//
//
//
//
//
//             // SizedBox(height: 100,),
//             // Text("34, Showing flutter Tost message"),
//             // SizedBox(height: 50,),
//             //
//             //
//             //
//             // ElevatedButton(onPressed: (){
//             //   Fluttertoast.showTost();
//             // },
//             //     child: Text("Show Flutter TostMessage")
//             // ),
//
//
//
//
//
//
//
//
//
//             SizedBox(height: 500,),
//           ],
//         ),
//       ),
//
//
//
//
//
//
//     );
//   }
// }