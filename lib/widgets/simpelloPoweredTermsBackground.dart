import 'package:face_me/utils/asstesUsed.dart';
import 'package:face_me/utils/colors.dart';
import 'package:face_me/utils/textstyle.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SimpelloPoweredTermsBackground extends StatelessWidget {
  var width, height;
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        image:
            DecorationImage(image: AssetImage("$backImage"), fit: BoxFit.fill),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: width,
                height: height * .07,
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: mainColor, width: 1)),
                  color: mainColor.withOpacity(0.8),
                ),
                child: Center(
                    child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Powered by: ",
                      style: headingStyle.copyWith(
                          fontWeight: FontWeight.w300,
                          color: Colors.white,
                          fontSize: height * .02),
                    ),
                    Image.asset(
                      simpelloLogo,
                      width: width * .3,
                      height: height * .06,
                    ),
                  ],
                )),
              )
              // SvgPicture.asset(
              //   'images/logo.svg',
              //   height: height * .15,
              //   width: width * .7,
              //   allowDrawingOutsideViewBox: true,
              // ),
            ],
          ),
        ],
      ),
    );
  }
}
