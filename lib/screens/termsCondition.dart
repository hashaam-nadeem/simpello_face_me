//@dart=2.9
import 'package:face_me/camerapreview/cameraHome.dart';
import 'package:face_me/routes/routes.dart';
import 'package:face_me/screens/restaurnatDetail.dart';
import 'package:face_me/utils/colors.dart';
import 'package:face_me/utils/const.dart';
import 'package:face_me/utils/textstyle.dart';
import 'package:face_me/widgets/simpelloPowered.dart';
import 'package:face_me/widgets/simpelloPoweredTermsBackground.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class TermsCondition extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _terms();
  }
}

class _terms extends State<TermsCondition> {
  var width, height;
  bool accept = false;
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
        appBar: AppBar(
          title: Text(
            "Terms & Condition",
            style: headingStyle.copyWith(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: mainColor,
          leading: InkWell(
            onTap: () {
              AppRoutes.pop(context);
            },
            splashColor: Colors.white,
            child: Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            ),
          ),
        ),
        body: Container(
            height: MediaQuery.of(context).size.height,
            // margin:
            //     EdgeInsets.only(top: MediaQuery.of(context).size.height * .02),
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(width * .1),
                topRight: Radius.circular(width * .1),
              ),
              color: Colors.white,
            ),
            child: Stack(
              children: [
                SimpelloPoweredTermsBackground(),
                SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            'images/logo.svg',
                            height: height * .1,
                            width: width * .5,
                            allowDrawingOutsideViewBox: true,
                          ),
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
                            'Terms and Conditions ',
                            style: headingStyle.copyWith(
                                fontSize: height * .034,
                                fontWeight: FontWeight.bold,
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
                            "$termsText",
                            style: headingStyle.copyWith(
                                fontSize: height * .025, color: Colors.black),
                          ))
                        ],
                      ),
                      SizedBox(
                        height: height * .02,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: width * .12,
                            height: height * .04,
                            child: Checkbox(
                                value: accept,
                                checkColor: Colors.white,
                                hoverColor: Colors.black,
                                activeColor: mainColor,
                                // fillColor: MaterialStateProperty.all(),
                                onChanged: (onChanged) {
                                  setState(() {
                                    accept = !accept;
                                  });
                                }),
                          ),
                          Flexible(
                              child: Text(
                            "I agree to the terms and conditions as set out by the user agreement.",
                            style: headingStyle.copyWith(
                                fontSize: height * .022,
                                fontWeight: FontWeight.bold,
                                color: Colors.black),
                          ))
                        ],
                      ),
                      SizedBox(
                        height: height * .03,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          InkWell(
                            onTap: () async {
                              AppRoutes.push(context, RoomDetail());
                              if (accept) {
                                // AppRoutes.replace(context, CameraHome());
                              } else {}

                              // AppRoutes.push(context, CameraApp());
                            },
                            child: Container(
                              width: width * .45,
                              height: height * .04,
                              decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.circular(width * .03),
                                color: accept
                                    ? mainColor
                                    : mainColor.withOpacity(0.5),
                              ),
                              margin: EdgeInsets.only(bottom: height * .08),
                              child: Center(
                                child: Text(
                                  "Accept",
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            )));
  }
}
