//@dart=2.9
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:face_me/beaconWidgets/beacongWidget.dart';
// import 'package:face_camera/face_camera.dart';
import 'package:face_me/camerapreview/cameraScreen.dart';
import 'package:face_me/camerapreview/facedetection.dart';
import 'package:face_me/main.dart';

import 'package:face_me/model/singleton.dart';
import 'package:face_me/notifiers/cameranotifier.dart';
import 'package:face_me/routes/routes.dart';
import 'package:face_me/screens/advertisingScreen.dart';
import 'package:face_me/utils/asstesUsed.dart';
import 'package:face_me/utils/textstyle.dart';
import 'package:face_me/widgets/simpelloPowered.dart';

// import 'package:firebase_ml_vision/firebase_ml_vision.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:google_ml_kit/google_ml_kit.dart';
import 'package:nearby_connections/nearby_connections.dart';
import 'package:provider/provider.dart';

import '../model/uploadImage_model.dart';
import '../screens/HomeScreen.dart';
import '../screens/restaurnatDetail.dart';

class CameraHome extends StatefulWidget {
  @override
  _Home createState() => _Home();
}

class _Home extends State<CameraHome> {
  bool load = false;
  FaceDetector faceDetector =
      GoogleMlKit.vision.faceDetector(FaceDetectorOptions(
    enableContours: true,
    enableClassification: true,
  ));
  bool isBusy = false;
  bool faceMatched = false;
  CustomPaint customPaint;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Nearby().askBluetoothPermission();
    Nearby().askExternalStoragePermission();

    getCamera();
  }

  getCamera() async {
    await Nearby().enableLocationServices();
    cameras = await availableCameras();
  }

  @override
  void dispose() {
    faceDetector.close();
    super.dispose();
  }

  var width, height;
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Stack(
      children: [
        CameraView(
          customPaint: customPaint,
          onImage: (inputImage) {
            processImage(inputImage);
          },
          initialDirection: CameraLensDirection.front,
        ),
        p.isEmpty
            ? AdvertisingScreen()
            : Container(
                width: 0,
                height: 0,
              ),
      ],
    );
  }

  Widget _message(String msg) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 55, vertical: 15),
        child: Text(msg,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 14, height: 1.5, fontWeight: FontWeight.w400)),
      );

  List p = [];
  Future<void> processImage(InputImage inputImage) async {
    if (isBusy) return;
    isBusy = true;
    final faces = await faceDetector.processImage(inputImage);
    if (faces.isEmpty) {
      print("empty: no face found");
    } else {
      Provider.of<BeaconDevice>(context, listen: false).StartBeacong(context);
      print("tracking id: ${faces.first.trackingId}");
      for (var element in allFaces) {
        if (element.rightEyeOpenProbability ==
                faces.first.rightEyeOpenProbability ||
            element.leftEyeOpenProbability ==
                faces.first.leftEyeOpenProbability) {
          print('====================Checking============');
          print("bounded box of face: ${faces.first.boundingBox}");
          print(faces.first.rightEyeOpenProbability);
          print(faces.first.leftEyeOpenProbability);
          print(faces.first.headEulerAngleY);
          print(faces.first.headEulerAngleZ);
          print(faces.first.smilingProbability);
          print('==================Enrolled==============');
          print(element.boundingBox);
          print(element.rightEyeOpenProbability);
          print(element.leftEyeOpenProbability);
          print(element.headEulerAngleY);
          print(element.headEulerAngleZ);
          print(element.smilingProbability);
          var data = Provider.of<BeaconDevice>(context, listen: false).valueMap;
          print("i got data: ${data}");
          print("nameee: ${data['name']}");
          setState(() {
            faceMatched = true;
          });
        }
      }

      Future.delayed(Duration(seconds: 2), () {
        faceDetector.close();

        setState(() {
          User.userData.faces = faces;
        });
        // Provider.of<BeaconDevice>(context, listen: false)
        //     .stopAvertising(context);
        Future.delayed(Duration(seconds: 2), () {
          faceDetector.close();
          setState(() {
            User.userData.faces = faces;
          });
          // AppRoutes.replace(
          //     context,
          //     HomeScreen(
          //       isFaceMatched: faceMatched,
          //     ));
          // CameraNotifier().setIdImage(context, faces);
          // callMethod(inputImage.bytes);
          // print("sadadsa:  ${d}");
        });

        // CameraNotifier().setIdImage(context, faces);
        // callMethod(inputImage.bytes);
        // print("sadadsa:  ${d}");
      });
      print("empty: face found");
    }
    // faces[0].boundingBox
    if (inputImage.inputImageData?.size != null &&
        inputImage.inputImageData?.imageRotation != null) {
      final painter = FaceDetectorPainter(faces, inputImage.inputImageData.size,
          inputImage.inputImageData.imageRotation);
      customPaint = CustomPaint(painter: painter);
      // print("heeeeeeellloo: ${customPaint}");
      // print("the input image is: ${inputImage.bytes}");
      setState(() {
        p = painter.faces;
      });
      // callMethod(inputImage.bytes);

      // if (p.isNotEmpty) {
      //   Future.delayed(Duration(seconds: 10), () {
      //     // faceDetector.close();
      //     // callMethod(inputImage.bytes);
      //     // print("sadadsa:  ${d}");
      //     //   AppRoutes.replace(
      //     //       context,
      //     //       RoomDetail(
      //     //         byte: inputImage.bytes,
      //     //       ));
      //   });
      // }
      // print("the custom paint is: $p");
    } else {
      customPaint = null;
    }
    isBusy = false;
    if (mounted) {
      setState(() {});
    }
  }

  callMethod(bytes) async {
// var data = Map<String, dynamic>{
//       "bytes": bytes,
//     };
    // print("data: $data");
    const platform = const MethodChannel('flutter.native/helper');

    var sharedData =
        await platform.invokeMethod("changeColor", "data").then((value) {
      print("the data count of face detection from  java file: $value");
    });
  }
}
