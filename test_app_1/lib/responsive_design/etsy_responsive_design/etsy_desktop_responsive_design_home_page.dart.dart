


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'optimized_custom_widget_for_mobile_view.dart';

class EtsyDesktopResponsiveDesignHomePage extends StatefulWidget{
  @override
  State<EtsyDesktopResponsiveDesignHomePage> createState() {
    // TODO: implement createState
    return EtsyDesktopResponsiveDesignHomePageState();
  }
}


class EtsyDesktopResponsiveDesignHomePageState extends State<EtsyDesktopResponsiveDesignHomePage>{
  @override
  Widget build(BuildContext context) {

    double screenWidth = MediaQuery.of(context).size.width;
    // TODO: implement build
    return Scaffold(

      body: ListView(
        children: [
          Padding(
            padding:  EdgeInsets.only(top: 0, left: 10.w, right: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Etsy",
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.orange,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                Row(
                  children: [
                    SizedBox(width: 10.r,),
                    Icon(Icons.menu, size: 23),

                    Text("Categories", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),),
                  ],
                ),
                SizedBox(width: 4,),
                Container(
                  height: 35,
                  width:
                  screenWidth <= 1100 ? 400 : 600,

                  child: TextField(
                    decoration: InputDecoration(
                      suffixIcon: Padding(
                        padding: EdgeInsets.all(4),
                        child: CircleAvatar(
                            backgroundColor: Colors.orange,
                            radius: 11.r
                            ,
                            child: Icon(Icons.search, size: 25, color: Colors.white, )),
                      ),
                      labelText: "Search for anything",
                      labelStyle: TextStyle(
                        color: Colors.black45,
                        fontWeight: FontWeight.w500,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.black, // border color
                          width: 2.0, // 👈 border thickness
                        ),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.deepPurple, // color when focused
                          width: 4.0, // 👈 thicker when focused
                        ),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 9),
                Text(
                  "Sign in     ",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                CircleAvatar(
                  backgroundColor: Colors.orange,
                  child: Icon(Icons.flag, color: Colors.red),
                  radius: 11.r,
                ),

                Icon(Icons.favorite_outline),

                Icon(Icons.card_giftcard),
                Icon(Icons.shopping_cart),
              ],
            ),
          ),

          Padding(padding: EdgeInsets.only(left: 0.23.sw, right: 0.20.sw, top: 10, bottom: 5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                children: [
                  Icon(Icons.card_giftcard, size: 20,),
                  Text("Gift", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),),
                ],
              ),
              Text("cyber Deals", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),),
              Text("Home Favo rites", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),),
              Text("Fashion Finds", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),),
              Text("Registry", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),),
              Text("Gift Cards", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),),
              // Text("Special offer", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),),
              // Text("Exchange", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),),
            ],
          ),),


          Divider(
            color: Colors.black26, // line ka color
            thickness: 2, // line ki motai (thickness)
            indent: 5, // left side se gap
            endIndent: 5, // right side se gap
          ),

          Center(
            child: Text(
              "Discover the most popular Etsy finds at every price",
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
          ),

          // SizedBox(height: 5.h),

          // first imaages row
          Container(
            height: 250,
            width: double.infinity,

            // color : Colors.teal,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.only(left: 30),
                child: Row(
                  children: [customCircleAvatar(
                    imageName: "Personalized portraits under €30",
                    imagePath: path[0],
                  ),
                    customCircleAvatar(
                      imageName: "Birthstone jewelry under €40",
                      imagePath: path[1],
                    ),
                    customCircleAvatar(
                      imageName: "Kid's name sweater under €55",
                      imagePath: path[2],
                    ),
                    customCircleAvatar(
                      imageName: "Personalized barware under €25",
                      imagePath: path[3],
                    ),
                    customCircleAvatar(
                      imageName: "Personalized serving board under €75",
                      imagePath: path[4],
                    ),
                    customCircleAvatar(
                      imageName: "Personalized portraits under €30",
                      imagePath: path[0],
                    ),
                    customCircleAvatar(
                      imageName: "Birthstone jewelry under €40",
                      imagePath: path[1],
                    ),
                    customCircleAvatar(
                      imageName: "Kid's name sweater under €55",
                      imagePath: path[2],
                    ),
                    customCircleAvatar(
                      imageName: "Personalized barware under €25",
                      imagePath: path[3],
                    ),
                    customCircleAvatar(
                      imageName: "Personalized serving board under €75",
                      imagePath: path[4],
                    ),


                  ],
                ),
              ),
            ),
          ),

          Padding(
            padding:  EdgeInsets.only(left: 10.w, top: 10, bottom: 7 ),
            child: Text(
              "Featured categories",
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
          ),




          Container(
            height: 250.h,
            width: double.infinity,

            //color : Colors.teal,
            child: ListView(
              scrollDirection: Axis.horizontal,

              // mainAxisAlignment: MainAxisAlignment.start,
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [ customContainer(imageName: "Christmass", imagePath: path[5]),
                customContainer(imageName: "Signs", imagePath: path[6]),
                customContainer(imageName: "Wall decor ", imagePath: path[7]),
                customContainer(imageName: "Christmass", imagePath: path[8]),
                customContainer(imageName: "Signs", imagePath: path[9]),
                customContainer(imageName: "Christmass", imagePath: path[5]),
                customContainer(imageName: "Signs", imagePath: path[6]),
                customContainer(imageName: "Wall decor ", imagePath: path[7]),
                customContainer(imageName: "Christmass", imagePath: path[8]),
                customContainer(imageName: "Signs", imagePath: path[9]),
              ],
            ),

          ),

          Padding(
            padding:  EdgeInsets.only( left: 10.w),
            child: Text(
              "Editors' Picks",
              style: TextStyle(
                fontSize: 23,
                color: Colors.black45,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(top: 1.h, left: 10.w),
            child: Text(
              r"""Cyber Savings: UP TO 60%   OFF!""",
              style: TextStyle(
                fontSize: 23,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Padding(
            padding:  EdgeInsets.only(left: 10.w,),
            child: Wrap(
              children: [

                bottomContainer(imagePath: path[10]),
                bottomContainer(imagePath: path[11]),
                bottomContainer(imagePath: path[10]),
                bottomContainer(imagePath: path[11]),

              ],
            ),
          )


        ],
      ),
    );
  }
}