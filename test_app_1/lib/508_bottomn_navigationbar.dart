import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:get/get.dart';

// Bottom NavigationBar with Indes Stack. it persist(preserve data State
// while moving the other page) the data but don't have swaping funcanality
//----------               ----------------                  --------

// class BottomNavigationBarClass extends StatefulWidget {
//   @override
//   State<BottomNavigationBarClass> createState() {
//
//     return BottomNavigationBarExampleOne();
//   }
// }
//
// class BottomNavigationBarExampleOne extends State<BottomNavigationBarClass> {
//
//    List<Widget> navBarPages = [
//     PageOne(),
//     PageTwo(),
//     PageThree(),
//     PageFour(),
//   ];
//
//   int navBarPagesCurrentIndex = 0;
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//
//       body: IndexedStack(
//         index: navBarPagesCurrentIndex,
//         children: navBarPages,
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed,
//         onTap: (newIndex){
//           navBarPagesCurrentIndex = newIndex;
//           setState(() {
//
//           });
//         },
//         items: [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: "H ome"),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.favorite),
//             label: "Favorite",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.notification_add),
//             label: "Notification",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.settings),
//             label: "Settings",
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class PageOne extends StatefulWidget {
//   @override
//   State<PageOne> createState() {
//
//     return PageOneState();
//   }
// }
//
// class PageOneState extends State<PageOne> {
//   int count = 0;
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text("count:-  $count"),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   count++;
//                 });
//               },
//               child: Text("Increment"),
//             ),
//
//
//             Container(
//               height: 300,
//               color: Colors.teal,
//               child: Text("111111"),
//             ),
//
//              Container(
//               height: 300,
//               color: Colors.green,
//               child: Text("gree"),
//             ),
//
//              Container(
//               height: 300,
//               color: Colors.blue,
//               child: Text("bue"),
//             ),
//
//              Container(
//               height: 300,
//               color: Colors.teal,
//               child: Text("111111"),
//             ),
//
//              Container(
//               height: 300,
//               color: Colors.red,
//               child: Text("3333"),
//             ),
//
//
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class PageTwo extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Scaffold(body: Center(child: Text("Page Two")));
//   }
// }
//
// class PageThree extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Scaffold(body: Center(child: Text("Page Three")));
//   }
// }
//
// class PageFour extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return Scaffold(body: Center(child: Text("Page Four")));
//   }
// }

// ----------            --------------                --------------

//          -----------------           ----------------                ---------

//--------------           --------------------       --------------------

//Bottom navigationbar with PageView, it persist(preserve the data state while
// moving the next page) the data, but it add swapping funcationality between pages,
// also we navigate between pages tapping tabs as well.

//
//
// class BottomnavBarExampleTwo extends StatefulWidget {
//   @override
//   _BottomnavBarExampleTwoState createState() => _BottomnavBarExampleTwoState();
// }
//
// class _BottomnavBarExampleTwoState extends State<BottomnavBarExampleTwo> {
//
// int selectedIndex = 0;
// PageController pageViewController = PageController();
//
// List<Widget> navPages = [
//   HomePage(),
//   FavoritePage(),
//   NotificationPage(),
//   SettingsPage()
// ];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("BottomNav + PageView Example"),
//         backgroundColor: Colors.teal,
//       ),
//
//       // ✅ PageView for swiping
//       body: PageView(
//         controller: pageViewController,
//         onPageChanged: (newIndex){
//           setState(() {
//             selectedIndex = newIndex;
//           });
//         },
//
//         children: navPages,
//       ),
//       // ✅ Bottom Navigation
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed,
//         currentIndex: selectedIndex,
//         onTap: (newIndex){
//           setState(() {
//             selectedIndex = newIndex;
//             pageViewController.jumpToPage(selectedIndex);
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.favorite),
//             label: "Favorite",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.notifications),
//             label: "Notification",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.settings),
//             label: "Settings",
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// ////////////////////////////////////////////////////
// // ✅ Pages (with state preserve using mixin)
// ////////////////////////////////////////////////////
//
// class HomePage extends StatefulWidget {
//   @override
//   _HomePageState createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage>
//     with AutomaticKeepAliveClientMixin {
//   int counter = 0;
//
//   @override
//   bool get wantKeepAlive => true; // ✅ preserve state
//
//   @override
//   Widget build(BuildContext context) {
//     super.build(context); // must call when using mixin
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text("Home Page"),
//           Text("Counter: $counter", style: TextStyle(fontSize: 22)),
//           ElevatedButton(
//             onPressed: () {
//               setState(() {
//                 counter++;
//               });
//             },
//             child: Text("Increment"),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class FavoritePage extends StatefulWidget {
//   @override
//   _FavoritePageState createState() => _FavoritePageState();
// }
//
// class _FavoritePageState extends State<FavoritePage>
//     with AutomaticKeepAliveClientMixin {
//   String note = "Empty";
//
//   @override
//   bool get wantKeepAlive => true;
//
//   @override
//   Widget build(BuildContext context) {
//     super.build(context);
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text("Favorite Page"),
//           Text("Note: $note", style: TextStyle(fontSize: 22)),
//           ElevatedButton(
//             onPressed: () {
//               setState(() {
//                 note = "You liked Flutter ❤️";
//               });
//             },
//             child: Text("Like"),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class NotificationPage extends StatefulWidget {
//   @override
//   _NotificationPageState createState() => _NotificationPageState();
// }
//
// class _NotificationPageState extends State<NotificationPage>
//     with AutomaticKeepAliveClientMixin {
//   int notifications = 0;
//
//   @override
//   bool get wantKeepAlive => true;
//
//   @override
//   Widget build(BuildContext context) {
//     super.build(context);
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text("Notification Page"),
//           Text("Notifications: $notifications", style: TextStyle(fontSize: 22)),
//           ElevatedButton(
//             onPressed: () {
//               setState(() {
//                 notifications++;
//               });
//             },
//             child: Text("Add Notification"),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class SettingsPage extends StatefulWidget {
//   @override
//   _SettingsPageState createState() => _SettingsPageState();
// }
//
// class _SettingsPageState extends State<SettingsPage>
//     with AutomaticKeepAliveClientMixin {
//   bool darkMode = false;
//
//   @override
//   bool get wantKeepAlive => true;
//
//   @override
//   Widget build(BuildContext context) {
//     super.build(context);
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text("Settings Page"),
//           SwitchListTile(
//             title: Text("Dark Mode"),
//             value: darkMode,
//             onChanged: (val) {
//               setState(() {
//                 darkMode = val;
//               });
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

// ----------            --------------                --------------

//          -----------------           ----------------                ---------

//--------------           --------------------       --------------------

// Custom Bottom Navigationbar with curved navigation bar package
//
// class CustomNavBarWithCurvedNavigationBarPackage extends StatefulWidget {
//   @override
//   State<CustomNavBarWithCurvedNavigationBarPackage> createState() {
//     // TODO: implement createState
//     return CustomNavBarWithCurvedNavigationBarPackageState();
//   }
// }
//
// final GlobalKey<CurvedNavigationBarState> myNavigationKey =
//     GlobalKey<CurvedNavigationBarState>();
//
// class CustomNavBarWithCurvedNavigationBarPackageState
//     extends State<CustomNavBarWithCurvedNavigationBarPackage> {
//   // final navigationKey = GlobalKey<CurvedNavigationBarState>();
//   List<Widget> myNavIconList = [
//     Icon(Icons.home),
//     Icon(Icons.favorite),
//     Icon(Icons.settings),
//     Icon(Icons.person),
//   ];
//
//   int myNavSelectedIndex = 0;
//
//   List<Widget> navPages = [
//     HomePage(),
//     FavoritePage(),
//     NotificationPage(),
//     SettingsPage(),
//   ];
//
//   PageController myNavPageController = PageController();
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     return SafeArea(
//       // maintainBottomViewPadding: true,
//       top: false,
//       child: Scaffold(
//         // backgroundColor: Colors.teal,
//         extendBody: true,
//         appBar: AppBar(
//           title: Text(
//             "Custom Nav Bar with Curved package",
//             style: TextStyle(color: Colors.white),
//           ),
//           backgroundColor: Colors.purple,
//         ),
//
//         body: PageView(
//           controller: myNavPageController,
//           onPageChanged: (newIndex) {
//             setState(() {
//               myNavSelectedIndex = newIndex;
//             });
//           },
//           children: navPages,
//         ),
//
//         bottomNavigationBar: Theme(
//           data: Theme.of(
//             context,
//           ).copyWith(iconTheme: IconThemeData(color: Colors.white)
//           ),
//
//           child: CurvedNavigationBar(
//             key: myNavigationKey,
//             height: 60,
//             index: myNavSelectedIndex,
//
//             onTap: (newIndex) {
//               setState(() {
//                 myNavSelectedIndex = newIndex;
//                 myNavPageController.jumpToPage(myNavSelectedIndex);
//               });
//             },
//
//             color: Colors.purple,
//             buttonBackgroundColor: Colors.purpleAccent,
//             animationCurve: Curves.easeInOut,
//             animationDuration: Duration(milliseconds: 300),
//             //key: myNavigationKey,
//             // backgroundColor: Colors.transparent,
//             items: myNavIconList,
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class HomePage extends StatefulWidget {
//   @override
//   _HomePageState createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage>
//     with AutomaticKeepAliveClientMixin {
//   int counter = 0;
//
//   @override
//   bool get wantKeepAlive => true; // ✅ preserve state
//
//   @override
//   Widget build(BuildContext context) {
//     super.build(context); // must call when using mixin
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text("Home Page"),
//           Text("Counter: $counter", style: TextStyle(fontSize: 22)),
//           ElevatedButton(
//             onPressed: () {
//               setState(() {
//                 counter++;
//               });
//             },
//             child: Text("Increment"),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class FavoritePage extends StatefulWidget {
//   @override
//   _FavoritePageState createState() => _FavoritePageState();
// }
//
// class _FavoritePageState extends State<FavoritePage>
//     with AutomaticKeepAliveClientMixin {
//   //final myNavigationKey = GlobalKey<CurvedNavigationBarState>();
//
//   String note = "Empty";
//
//   @override
//   bool get wantKeepAlive => true;
//
//   @override
//   Widget build(BuildContext context) {
//     super.build(context);
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text("Favorite Page"),
//           Text("Note: $note", style: TextStyle(fontSize: 22)),
//           ElevatedButton(
//             onPressed: () {
//               setState(() {
//                 note = "You liked Flutter ❤️";
//               });
//             },
//             child: Text("Like"),
//           ),
//
//           SizedBox(height: 44),
//           ElevatedButton(
//             onPressed: () {
//               final navigationState = myNavigationKey.currentState!;
//               navigationState.setPage(0);
//               //Get.off(HomePage());
//               //final navigationState = myNavigationKey.currentState!;
//               // navigationState.setPage(0);
//             },
//             child: Text("To to Home page"),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class NotificationPage extends StatefulWidget {
//   @override
//   _NotificationPageState createState() => _NotificationPageState();
// }
//
// class _NotificationPageState extends State<NotificationPage>
//     with AutomaticKeepAliveClientMixin {
//   int notifications = 0;
//
//   @override
//   bool get wantKeepAlive => true;
//
//   @override
//   Widget build(BuildContext context) {
//     super.build(context);
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text("Notification Page"),
//           Text("Notifications: $notifications", style: TextStyle(fontSize: 22)),
//           ElevatedButton(
//             onPressed: () {
//               setState(() {
//                 notifications++;
//               });
//             },
//             child: Text("Add Notification"),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class SettingsPage extends StatefulWidget {
//   @override
//   _SettingsPageState createState() => _SettingsPageState();
// }
//
// class _SettingsPageState extends State<SettingsPage>
//     with AutomaticKeepAliveClientMixin {
//   bool darkMode = false;
//
//   @override
//   bool get wantKeepAlive => true;
//
//   @override
//   Widget build(BuildContext context) {
//     super.build(context);
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text("Settings Page"),
//           SwitchListTile(
//             title: Text("Dark Mode"),
//             value: darkMode,
//             onChanged: (val) {
//               setState(() {
//                 darkMode = val;
//               });
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }





// class BottomnavBarExampleTwo extends StatefulWidget {
//   @override
//   _BottomnavBarExampleTwoState createState() => _BottomnavBarExampleTwoState();
// }
//
// class _BottomnavBarExampleTwoState extends State<BottomnavBarExampleTwo> {
//
// int selectedIndex = 0;
// PageController pageViewController = PageController();
//
// List<Widget> navPages = [
//   HomePage(),
//   FavoritePage(),
//   NotificationPage(),
//   SettingsPage()
// ];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("BottomNav + PageView Example"),
//         backgroundColor: Colors.teal,
//       ),
//
//       // ✅ PageView for swiping
//       body: PageView(
//         controller: pageViewController,
//         onPageChanged: (newIndex){
//           setState(() {
//             selectedIndex = newIndex;
//           });
//         },
//
//         children: navPages,
//       ),
//       // ✅ Bottom Navigation
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed,
//         currentIndex: selectedIndex,
//         onTap: (newIndex){
//           setState(() {
//             selectedIndex = newIndex;
//             pageViewController.jumpToPage(selectedIndex);
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.favorite),
//             label: "Favorite",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.notifications),
//             label: "Notification",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.settings),
//             label: "Settings",
//           ),
//         ],
//       ),
//     );
//   }
// }