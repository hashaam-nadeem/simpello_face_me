//@dart=2.9
import 'package:face_me/utils/colors.dart';
import 'package:face_me/utils/textstyle.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatefulWidget {
  var width, height, title;
  IconData icon;
  CustomButton(
      {@required this.height,
      @required this.width,
      @required this.icon,
      @required this.title});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _button();
  }
}

class _button extends State<CustomButton> {
  var width, height;
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: widget.width,
              height: widget.height,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(colors: [
                    mainColor.withOpacity(0.3),
                    mainColor.withOpacity(0.3),
                    mainColor,
                    mainColor,
                    mainColor,
                    mainColor.withOpacity(0.3),
                  ], begin: Alignment.topLeft, end: Alignment.bottomRight)),
              child: Center(
                child: Icon(
                  widget.icon,
                  color: Colors.white,
                  size: height * .08,
                ),
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "${widget.title}",
              textAlign: TextAlign.center,
              style: headingStyle.copyWith(
                  fontSize: height * .03,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }
}
