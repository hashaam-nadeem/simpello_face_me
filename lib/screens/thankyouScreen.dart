import 'package:face_me/screens/HomeScreen.dart';
import 'package:face_me/utils/colors.dart';
import 'package:face_me/utils/textstyle.dart';
import 'package:face_me/widgets/simpelloPowered.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../routes/routes.dart';

class Thankyou extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _Thankyou();
  }
}

class _Thankyou extends State<Thankyou> {
  var width, height;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 8), () {
      // callMethod(inputImage.bytes);

      AppRoutes.makeFirst(context, HomeScreen(isFaceMatched: false,));
    });
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: lightPurple,
      body: Container(
        width: width,
        height: height,
        // padding: EdgeInsets.all(width * .03),
        child: Stack(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SimpelloPowered(),
            Column(
              children: [
                SizedBox(
                  height: height * .12,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'images/logo.svg',
                      height: height * .2,
                      width: width * .7,
                      allowDrawingOutsideViewBox: true,
                    ),
                  ],
                ),
                SizedBox(
                  height: height * .06,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                        child: Text(
                      'Thank you',
                      style: headingStyle.copyWith(
                          fontSize: height * .06,
                          fontWeight: FontWeight.w600,
                          color: mainColor),
                    ))
                  ],
                ),
                SizedBox(
                  height: height * .02,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                        child: Text(
                      'For checking in at the GREAT OHIO LODGES.',
                      textAlign: TextAlign.center,
                      style: headingStyle.copyWith(
                          fontSize: height * .025,
                          fontWeight: FontWeight.w300,
                          color: Colors.black),
                    ))
                  ],
                ),
                SizedBox(
                  height: height * .02,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                        child: Text(
                      'Please enjoy your stay!',
                      textAlign: TextAlign.center,
                      style: headingStyle.copyWith(
                          fontSize: height * .03,
                          fontWeight: FontWeight.w300,
                          color: mainColor),
                    ))
                  ],
                ),
                SizedBox(
                  height: height * .02,
                ),
              ],
            )
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [
            //     Container(
            //       width: width * .8,
            //       // height: height*.,
            //       child: AnimatedTextKit(
            //         animatedTexts: [
            //           TyperAnimatedText(
            //               'Thank you for checking in at the Hyatt Regency.',
            //               textStyle: headingStyle.copyWith(
            //                   fontSize: height * .05,
            //                   fontWeight: FontWeight.bold,
            //                   color: Colors.white)),
            //           TyperAnimatedText('Please enjoy your stay!',
            //               textStyle: headingStyle.copyWith(
            //                   fontSize: height * .05,
            //                   fontWeight: FontWeight.bold,
            //                   color: Colors.white)),
            //         ],
            //         onTap: () {
            //           print("Tap Event");
            //         },
            //       ),
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}
