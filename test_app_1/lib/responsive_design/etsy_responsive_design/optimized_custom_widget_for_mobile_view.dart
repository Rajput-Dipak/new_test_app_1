import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget customCircleAvatar({
  required String imageName,
  required String imagePath,
}) {
  return Padding(
    padding: EdgeInsets.only(left: 8.w, right: 8.w),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleAvatar(
          radius:
              1.sw < 568
                  ? 50.r
                  : 1.sw < 900
                  ? 55.r
                  : 60.r,
          backgroundImage: AssetImage(imagePath),
        ),
        FittedBox(
          child: Container(
            height: 80,
            width: 100,
            // color: Colors.blueGrey,
            child: Text(
              """$imageName""",
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget customContainer({required String imageName, required String imagePath}) {
  return Padding(
    padding: EdgeInsets.only(top: 0, left: 8, right: 8.w),
    child: Column(
      // mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 0),
          child: Container(
            height:
                1.sw < 568
                    ? 140.h
                    : 1.sw < 900
                    ? 150.h
                    : 250,
            width:
                1.sw < 568
                    ? 125.h
                    : 1.sw < 900
                    ? 135.h
                    : 240,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover, // or BoxFit.contain / fill / cover
              ),
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
        ),
        Text(
          imageName,
          textAlign: TextAlign.start,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    ),
  );
}

Widget bottomContainer({required String imagePath}) {
  return Padding(
    padding: EdgeInsets.all(8),
    child: Container(
      height: 0.45.sw,
      width: 0.45.sw,

      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover, // or BoxFit.contain / fill / cover
        ),
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );
}

List path = [
  'assets/1.png',
  'assets/2.png',
  'assets/3.png',
  'assets/4.png',
  'assets/5.png',
  'assets/6.png',
  'assets/7.png',
  'assets/8.png',
  'assets/9.png',
  'assets/10.png',
  'assets/11.png',
  'assets/12.png',

];
