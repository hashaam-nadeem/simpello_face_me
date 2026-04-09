import 'package:face_me/utils/textstyle.dart';
import 'package:face_me/widgets/simpelloPowered.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AdvertisingScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _advertise();
  }
}

class _advertise extends State<AdvertisingScreen> {
  var width, height;

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Stack(
      children: [
        SimpelloPowered(),
        Column(
          children: [
            SizedBox(
              height: height * .10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  'images/logo.svg',
                  height: height * .17,
                  width: width * .7,
                  allowDrawingOutsideViewBox: true,
                ),
              ],
            ),
            SizedBox(
              height: height * .05,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Welcome!",
                  style: headingStyle.copyWith(
                      fontSize: height * .06,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                      decoration: TextDecoration.none),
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
                    "Please move closer to the kiosk to start the Check In Process",
                    textAlign: TextAlign.center,
                    style: headingStyle.copyWith(
                        fontSize: height * .035,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                        decoration: TextDecoration.none),
                  ),
                ),
              ],
            ),
          ],
        )
      ],
    );
  }
}
