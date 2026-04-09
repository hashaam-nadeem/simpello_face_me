//@dart=2.9
import 'dart:io';

import 'package:firebase_ml_vision/firebase_ml_vision.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CameraNotifier extends ChangeNotifier {
  static var token = "";
  static var userId = "";
  // Face face;
  static ValueNotifier cameraData = ValueNotifier(null);
  static ValueNotifier faceData = ValueNotifier(null);
  void setIdImage(context, data) {
    // address = value;
    faceData.value = data;
    notifyListeners();
  }

  callNative(data) async {
    print("calling the native function");
    // print("data: $data");
    const platform = const MethodChannel('flutter.native/helper');

    var sharedData =
        await platform.invokeMethod("changeColor", data).then((value) {
      cameraData.value = value;
      print("the data count of face detection from  java file: $value");
    });
    notifyListeners();
  }
}

final profileNotifier = CameraNotifier();
