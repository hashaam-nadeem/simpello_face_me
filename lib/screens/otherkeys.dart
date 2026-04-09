import 'package:face_me/utils/colors.dart';
import 'package:face_me/utils/textstyle.dart';
import 'package:face_me/widgets/simpelloPowered.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OtherKeyScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _keys();
  }
}

class _keys extends State<OtherKeyScreen> {
  var width, height;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Container(
        width: width,
        height: height,
        child: Stack(
          children: [
            SimpelloPowered(),
            Column(
              children: [
                SizedBox(
                  height: height * .1,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'images/logo.svg',
                      height: height * .2,
                      width: width * .5,
                      allowDrawingOutsideViewBox: true,
                    ),
                  ],
                ),
                SizedBox(
                  height: height * .04,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: width * .8,
                      height: height * .06,
                      child: TextField(
                          decoration: InputDecoration(
                              border: UnderlineInputBorder(
                                  borderSide: BorderSide(color: mainColor)))),
                    )
                  ],
                ),
                SizedBox(
                  height: height * .002,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                        child: Text(
                      'Let us get your room key',
                      style: headingStyle.copyWith(
                          fontSize: height * .034,
                          fontWeight: FontWeight.bold,
                          color: mainColor),
                    ))
                  ],
                ),
                roomKeys("Get", mainColor),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget roomKeys(text, color) {
    return InkWell(
        onTap: () {},
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              margin: EdgeInsets.only(top: height * .02),
              width: width * .8,
              height: height * .06,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(width * .12),
                  color: color),
              child: Center(
                child: Text(
                  "$text",
                  style: headingStyle.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: height * .03),
                ),
              ),
            )
          ],
        ));
  }
}
