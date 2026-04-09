//@dart=2.9
import 'package:face_me/routes/routes.dart';
import 'package:face_me/screens/browser.dart';
import 'package:face_me/screens/camera_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'dart:async';

import '../camerapreview/cameraHome.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key key}) : super(key: key);

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  static const platform = MethodChannel('flutter.native/helper');
  String _responseFromNativeCode = 'Waiting for Response...';
  Future responseFromNativeCode() async {
    String response = "";
    try {
      final String result = await platform.invokeMethod('changeColor');
      response = result;
      print("my rtesaponse is: $response");
    } on PlatformException catch (e) {
      response = "Failed to Invoke: '${e.message}'.";
    }
    setState(() {
      _responseFromNativeCode = response;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              child: Text('Call Native Method'),
              onPressed: () {
                responseFromNativeCode();
              },
            ),
            Text(_responseFromNativeCode),
            InkWell(
              onTap: () {
                // AppRoutes.push(context, Openbrower());
              },
              child: Text('hdfojgh'),
            ),
            SizedBox(
              child: ElevatedButton(
                  onPressed: () {
                    // AppRoutes.push(context, CameraApp());
                    AppRoutes.push(context, CameraHome());
                  },
                  child: const Text("Camera")),
            ),
          ],
        ),
      ),
    );
  }
}
