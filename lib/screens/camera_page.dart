//@dart=2.9
import 'dart:convert';
import 'dart:typed_data';

import 'package:bitmap/bitmap.dart';
import 'package:camera/camera.dart';
import 'package:firebase_ml_vision/firebase_ml_vision.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../main.dart';

class CameraApp extends StatefulWidget {
  /// Default Constructor
  const CameraApp({Key key}) : super(key: key);

  @override
  State<CameraApp> createState() => _CameraAppState();
}

class _CameraAppState extends State<CameraApp> {
  CameraController controller;
  var width, height;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    callingCamera();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final CameraController cameraController = controller;

    // App state changed before we got the chance to initialize.
    if (cameraController == null || !cameraController.value.isInitialized) {
      return;
    }

    if (state == AppLifecycleState.inactive) {
      // Free up memory when camera not active
      cameraController.dispose();
    } else if (state == AppLifecycleState.resumed) {
      // Reinitialize the camera with same properties
      callingCamera();
    }
  }

  callingCamera() async {
    try {
      cameras = await availableCameras();
    } on CameraException catch (e) {
      print('Error in fetching the cameras: $cameras');
    }
    controller = CameraController(cameras[1], ResolutionPreset.max);
    controller.initialize().then((_) {
      if (!mounted) {
      } else {
        startStream();
      }
      setState(() {});
    }).catchError((Object e) {
      if (e is CameraException) {
        switch (e.code) {
          case 'CameraAccessDenied':
            print('User denied camera access.');
            break;
          default:
            print('Handle other errors.');
            break;
        }
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();

    super.dispose();
  }

  CameraImage _savedImage;
  bool _cameraInitialized = false;
  startStream() async {
    await controller
        .startImageStream((CameraImage image) => _processCameraImage(image));
    setState(() {
      _cameraInitialized = true;
    });
  }

  var bytes;
  void _processCameraImage(CameraImage image) async {
    // setState(() {
    //   _savedImage = image;
    // });
    _savedImage = image;
    print("showing saved image: ${image}");
    final WriteBuffer allBytes = WriteBuffer();
    for (Plane plane in image.planes) {
      allBytes.putUint8List(plane.bytes);
    }
    bytes = allBytes.done().buffer.asUint8List();

    // uint8ListTob64(bytes);
    // print("showing saved image: ${_savedImage.planes[0]}");
  }

  String uint8ListTob64(uint8list) {
    String base64String = base64Encode(uint8list);
    String header = "data:image/png;base64,";
    // print("i got the image is: ${header + base64String}");
    return header + base64String;
  }

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Container(
        height: height,
        width: width,
        child: Stack(
          children: [
            controller == null
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                : CameraPreview(controller),
            Align(
              alignment: Alignment.bottomCenter,
              child: InkWell(
                onTap: () {
                  // callMethod(_savedImage.planes);
                  controller.stopImageStream().then((value) {
                    setState(() {
                      Bitmap bitMap = _fromUint8ListToBitmap(bytes);
                      print("i got the bitmap: ${bitMap.content}");
                    });
                  });
                },
                child: Container(
                  width: width * .5,
                  height: height * .06,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(width * .03),
                    color: Colors.green,
                  ),
                  margin: EdgeInsets.only(bottom: height * .08),
                  child: Center(
                    child: Text(
                      "Enroll User",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: bytes == null || bytes.toString().isEmpty
                  ? CircularProgressIndicator()
                  : Image.memory(
                      bytes,
                      width: width * .8,
                      height: height * .5,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  _fromUint8ListToBitmap(Uint8List bytes) {
    Bitmap bitmap = Bitmap.fromHeadful(500, 500, bytes);
    return bitmap;
  }

  callMethod(bytes) async {
    Map<String, dynamic> data = <String, dynamic>{
      "bytes": bytes,
    };
    print("data: $data");
    const platform = const MethodChannel('flutter.native/helper');

    var sharedData =
        await platform.invokeMethod("changeColor", data).then((value) {
      print("the data count of face detection from  java file: $value");
    });
  }
}
