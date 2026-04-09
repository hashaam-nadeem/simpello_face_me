import 'package:face_me/routes/routes.dart';
import 'package:face_me/screens/HomeScreen.dart';
import 'package:face_me/utils/asstesUsed.dart';
import 'package:face_me/widgets/simpelloPowered.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../camerapreview/cameraHome.dart';
import '../learningfacedetection/learningface.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _splash();
  }
}

class _splash extends State<SplashScreen> {
  var width, height;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 2), () {
      // AppRoutes.push(context, LearningFace());
      AppRoutes.makeFirst(context, CameraHome());
    });
  }

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
      body: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage("$splashBackground"), fit: BoxFit.fill)),
        child: Stack(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SimpelloPowered(),
            Align(
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'images/logo.svg',
                    height: height * .15,
                    width: width * .7,
                    allowDrawingOutsideViewBox: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
