



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_app_1/501_custom_textstyle.dart';

class FlutterScreenUtilHomePage extends StatefulWidget{
  @override
  State<FlutterScreenUtilHomePage> createState() {
    // TODO: implement createState
    return FlutterScreenUtilHomePageState();
  }
}

class FlutterScreenUtilHomePageState extends State<FlutterScreenUtilHomePage>{


  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    // TODO: implement build
    return Scaffold(

      appBar: AppBar(

        title: Text("Flutter ScreenUtil Demo", style: TextStyle(fontSize: 20.sp),),
        backgroundColor: Colors.teal,
      ),

      body: Center(
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 11,),
            Text("Height:  $screenHeight", style: customTextStyle(),),
            Text("Width:  $screenWidth", style: customTextStyle(),),
            SizedBox(height: 11,),
            Text("SU H:   ${1.sh}"),
            Text("SU W:   ${1.sw}"),
            SizedBox(height: 22.h,),
            Container(
              height: 111.h,
              width: 333.w,
              color: Colors.tealAccent,
            ),

            SizedBox(height: 22.h,),
            Text("Dipak Rajput", style: TextStyle(fontSize: 25.sp),),
            
            SizedBox(height: 22.h,),
            
            Icon(Icons.flutter_dash_outlined, size: 33.w, color: Colors.blue,),

            SizedBox(height: 22.h,),

            Container(
              height: 0.3.sh,
              width: 0.5.sw,

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22.w),
                color: Colors.pink,
              ),
            )
          ],
        ),
      ),
    );
  }
}