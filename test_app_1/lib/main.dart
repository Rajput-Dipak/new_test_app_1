

import 'package:flutter/cupertino.dart';

























//=========================================












// Below are only to Etsy design
// ================This is up to Etsy Responsive design
import 'package:flutter/material.dart';
import 'package:test_app_1/11_to_20.dart';
import 'package:test_app_1/1_to_10.dart';
import 'package:test_app_1/21_to_30.dart';
import 'package:test_app_1/31_to_40.dart';
import 'package:get/get.dart';
import 'package:test_app_1/41_to_50.dart';
import 'package:test_app_1/503_safearea_and_switching_to_next_page.dart';
import 'package:test_app_1/504_splash_page.dart';
import 'package:test_app_1/505_mapping_list_into_widgets.dart';
import 'package:test_app_1/506_userinput_using_textfield.dart';
import 'package:test_app_1/507_drawer_and_enddrawer.dart';
import 'package:test_app_1/508_bottomn_navigationbar.dart';
import 'package:test_app_1/509_silver_appbar.dart';
import 'package:test_app_1/510_tabbar.dart';
import 'package:test_app_1/51_to_60.dart';
import 'package:test_app_1/61_to_70.dart';
import 'package:test_app_1/responsive_design/common_useful_widget_for_responsive_design.dart';
import 'package:test_app_1/responsive_design/etsy_responsive_design/etsy_desktop_responsive_design_home_page.dart.dart';
import 'package:test_app_1/responsive_design/etsy_responsive_design/etsy_mobile_responsive_design_home_page.dart';
import 'package:test_app_1/responsive_design/etsy_responsive_design/etsy_tab_responsive_design_home_page.dart.dart';
import 'package:test_app_1/responsive_design/flutter_screenutil_responsive_home_page.dart';
import 'package:test_app_1/responsive_design/layoutbuilder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
double screenWidth = MediaQuery.of(context).size.width;

    return
      //screenWidth <= 600 ? :
    ScreenUtilInit(
      splitScreenMode: true,
      minTextAdapt: true,
      designSize: const Size(444, 666),
      builder: (context, child){
        return GetMaterialApp(
            title: 'Flutter Demo',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
            ),

            home:


            // OneToTenWidgetsExample()
            //ElevenToTwentyWidgetsExample()
            //TwentyOneToThirtyWidgetsExample()
            // ThirtyOneToFortyWidgetsExample()
            //  FrotyOneToFiftyWidgetsExample()
            //  FiftyOneToSixtyWidgetsExample()
            //  SixtyOneToSeventyWidgetsExample()
            //SafeAreaExample(),
            // SplashPage()
            // MappingListIntoWidgets()
            // UserInputUsingTextField()
            // DrawerAndEndDrawer()
            // BottomNavigationBarClass()
            // BottomnavBarExampleTwo(),
            // CustomNavBarWithCurvedNavigationBarPackage(),
            // SilverAppbarExample(),
            // TabbarPage()
            // TabBarHome(),

            // ResponsiveWithLayoutBuilder()
            // CommonUsefulWidgetForResponsiveDesign(),
          // FlutterScreenUtilHomePage(),
          screenWidth < 568 ? EtsyMobileResponsiveDesignHomePage() : screenWidth < 900 ? EtsyTabResponsiveDesignHomePage() : EtsyDesktopResponsiveDesignHomePage(),

          //-----------------------------         ------------

          //// Using GetX package we navigate one page to another page efficiently
          //// we create multiple page route for it
          // initialRoute: '/home',
          // getPages: [
          //   GetPage(name: '/home', page: () => GetHomePage()),
          //   GetPage(name: '/first', page: () => GetFirstPage()),
          //   GetPage(name: '/second', page: () => GetSecondPage()),
          //   GetPage(name: '/third', page: () => GetThirdPage()),
          // ],
        );
      },

    ) ;//: EtsyDesktopResponsiveDesignHomePage();
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("FATHER IS HERE", style: TextStyle(fontSize: 22),),
      ),
      body: Text("HEY BODY"),
    );
  }
}
// =================================================================

// Abobe are only to Etsy design
















//=============================================================
// import 'package:flutter/material.dart';
//
//
// // void main(){
// //   runApp(Fuck());
// // }
// //
// //
// // class Fuck extends StatelessWidget{
// //   @override
// //   Widget build(BuildContext context) {
// //     // TODO: implement build
// //     return MaterialApp(
// //       home: Sex(),
// //     );
// //   }
// // }
// //
// //
// //
// // class Sex extends StatelessWidget{
// //   @override
// //   Widget build(BuildContext context) {
// //     // TODO: implement build
// //     return Scaffold(
// //       body: Center(
// //         child: Text("Suck"),
// //       ),
// //     );
// //   }
// // }
//
//
// //==========
//
//
//
//
//
// // void main(){
// //   runApp(One());
// // }
// //
// // class One extends StatefulWidget{
// //   @override
// //   State<StatefulWidget> createState() {
// //     // TODO: implement createState
// //     return Two();
// //   }
// // }
// //
// //
// // class Two extends State<StatefulWidget>{
// //   @override
// //   Widget build(BuildContext context) {
// //     // TODO: implement build
// //     return MaterialApp(
// //       home: Three(),
// //     );
// //   }
// // }
// //
// //
// // class Three extends StatelessWidget{
// //   @override
// //   Widget build(BuildContext context) {
// //     // TODO: implement build
// //     return Scaffold();
// //   }
// // }
//
//
//
// //===========
//
//
//
//
// void main(){
//   runApp(Hello());
// }
//
// class Hello extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return MaterialApp(
//       home: Hi(),
//     );
//   }
// }
//
// class Hi extends StatefulWidget{
//   @override
//   State<StatefulWidget> createState() {
//     // TODO: implement createState
//     return Namaskar();
//   }
// }
//
// class Namaskar extends State<StatefulWidget>{
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Scaffold(
//       body: Center(child: Icon(Icons.center_focus_strong, size: 300, )),
//     );
//   }
// }
//
//
//
//
// // void main(){
// //   runApp(DipakRajput());
// // }
// //
// //
// // class DipakRajput extends StatelessWidget{
// //   @override
// //   Widget build(BuildContext context) {
// //     // TODO: implement build
// //     return MaterialApp(
// //
// //       debugShowCheckedModeBanner: false,
// //
// //       home: FakaaFuck(),
// //       );
// //
// //   }
// // }
// //
// //
// // class FakaaFuck extends StatelessWidget{
// //   @override
// //   Widget build(BuildContext context) {
// //     // TODO: implement build
// //     return Scaffold(
// //       body: Center(
// //         child: Text("Dipak Rajput "),
// //       ),
// //     );
// //   }
// // }
//
// // void main(){
// //   runApp(Hello());
// //
// // }
// //
// //
// //
// // class Hello extends StatefulWidget{
// //   @override
// //   State<StatefulWidget> createState() {
// //     // TODO: implement createState
// //     return HelloState();
// //   }
// // }
// //
// // class HelloState extends State<Hello>{
// //   @override
// //   Widget build(BuildContext context) {
// //     // TODO: implement build
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: Scaffold()
// //     );
// //   }
// // }
//
// // void main(){
// //   runApp(MaterialApp(
// //     debugShowCheckedModeBanner: false,
// //     //home: Scaffold(),
// //   ));
// // }
// //
// // void main() {
// //   runApp(MyFlutterApp());
// // }
// //
// // class MyFlutterApp extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     // TODO: implement build
// //     return MaterialApp(debugShowCheckedModeBanner: false, home: Hello());
// //   }
// // }
// //
// // class Hello extends StatefulWidget {
// //   @override
// //   State<StatefulWidget> createState() {
// //     // TODO: implement createState
// //     return Hi();
// //   }
// // }
// //
// // class Hi extends State<Hello> {
// //   int counter = 0;
// //   @override
// //   Widget build(BuildContext context) {
// //     // TODO: implement build
// //     return Scaffold(
// //       appBar: AppBar(title: Text("AppBar"), backgroundColor: Colors.blue),
// //
// //       body: Center(
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             Text("You press the add button, it increment the counter"),
// //             Text("$counter", style: TextStyle(fontSize: 22)),
// //           ],
// //         ),
// //       ),
// //
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: () {
// //           setState(() {
// //             counter++;
// //           });
// //         },
// //         child: Icon(Icons.add),
// //       ),
// //     );
// //   }
// // }
