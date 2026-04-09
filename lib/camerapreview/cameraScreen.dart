//@dart=2.9
import 'package:bitmap/bitmap.dart';
import 'package:camera/camera.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:face_me/notifiers/cameranotifier.dart';
import 'package:face_me/routes/routes.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_ml_kit/google_ml_kit.dart';

import '../main.dart';
import '../notifiers/constdatanotifier.dart';
import '../screens/addDetail.dart';
import '../screens/restaurnatDetail.dart';

enum ScreenMode { liveFeed, gallery }

class CameraView extends StatefulWidget {
  CameraView(
      {Key key,
      @required this.customPaint,
      @required this.onImage,
      this.initialDirection = CameraLensDirection.external})
      : super(key: key);

  final CustomPaint customPaint;
  final Function(InputImage inputImage) onImage;
  final CameraLensDirection initialDirection;


  @override
  _CameraViewState createState() => _CameraViewState();
}

class _CameraViewState extends State<CameraView> {
  CameraController _controller;
  var width, height;
  int _cameraIndex = 0;
  double zoomLevel = 0.0, minZoomLevel = 0.0, maxZoomLevel = 0.0;
  var arrBytes;

  @override
  void initState() {
    super.initState();
    //  cameras = await availableCameras();

    for (var i = 0; i < cameras.length; i++) {
      if (cameras[i].lensDirection == widget.initialDirection) {
        print("camera view: ${cameras[i]}");
        _cameraIndex = i;
      }
    }
    _startLiveFeed();
  }

  @override
  void dispose() {
    _stopLiveFeed();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: _liveFeedBody(),
    );
  }

  Widget _liveFeedBody() {
    if (_controller == null) {
      return Container();
    }
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        CameraPreview(_controller),
        if (widget.customPaint != null) widget.customPaint,
        // Align(
        //   alignment: Alignment.bottomCenter,
        //   child: InkWell(
        //     onTap: () {
        //       // callMethod(arrBytes);
        //       // print("hello world:");
        //       // print("$bytes");
        //       // ConstValueNotifier().setIdImage(context, null);
        //       // // AppRoutes.replace(context, AddDetail());
        //       // AppRoutes.replace(context, RoomDetail());
        //       Map<String, dynamic> data = <String, dynamic>{
        //         "bytes": bytes,
        //       };
        //       // print("data: $data");
        //       // const platform = const MethodChannel('flutter.native/helper');

        //       // var sharedData =
        //       //     await platform.invokeMethod("changeColor", data).then((value) {
        //       //   print("the data count of face detection from  java file: $value");
        //       // });
        //       CameraNotifier().callNative(data);
        //     },
        //     child: Container(
        //       width: width * .5,
        //       height: height * .06,
        //       decoration: BoxDecoration(
        //         borderRadius: BorderRadius.circular(width * .03),
        //         color: Colors.green,
        //       ),
        //       margin: EdgeInsets.only(bottom: height * .08),
        //       child: Center(
        //         child: Text(
        //           "Enroll User",
        //           style: TextStyle(
        //               fontSize: 18,
        //               fontWeight: FontWeight.bold,
        //               color: Colors.white),
        //         ),
        //       ),
        //     ),
        //   ),
        // ),
      ],
    );
  }

  callMethod(bytes) async {
    Bitmap bitmap = Bitmap.fromHeadful(500, 500, bytes);

    // Map<String, dynamic> data = <String, dynamic>{
    //   "bytes": bitmapList,
    // };

    // print("data: $data");
    const platform = const MethodChannel('flutter.native/helper');

    var sharedData = await platform
        .invokeMethod("changeColor", bitmap.content)
        .then((value) {
      print("the data count of face detection from  java file: $value");
    });
    // CameraNotifier().callNative(data);
  }



  Future _startLiveFeed() async {
    final camera = cameras[_cameraIndex];
    _controller = CameraController(
      camera,
      ResolutionPreset.veryHigh,
      // imageFormatGroup: ImageFormatGroup.unknown,
      enableAudio: false,
    );
    _controller?.initialize().then((_) {
      if (!mounted) {
        return;
      }
      _controller?.startImageStream(_processCameraImage);
      setState(() {});
    });
  }

  Future _stopLiveFeed() async {
    await _controller?.stopImageStream();
    await _controller?.dispose();
    _controller = null;
  }

  var bytes;
  var inputImage;
  Future _processCameraImage(CameraImage image) async {
    // print("images size is: ${image.}")
    final WriteBuffer allBytes = WriteBuffer();
    for (Plane plane in image.planes) {
      allBytes.putUint8List(plane.bytes);
    }
    bytes = allBytes.done().buffer.asUint8List();
    // CameraNotifier().setIdImage(context, bytes);

    // const platform = const MethodChannel('flutter.native/helper');

    // var sharedData =
    //     await platform.invokeMethod("changeColor", data).then((value) {
    //   print("the data count of face detection from  java file: $value");
    // });
    // arrBytes = bytes;
    // print("the bytes i get of image is: $bytes");
    final Size imageSize =
        Size(image.width.toDouble(), image.height.toDouble());
    print("image size is: ${Size}");
    final camera = cameras[_cameraIndex];
    final imageRotation =
        InputImageRotationMethods.fromRawValue(camera.sensorOrientation) ??
            InputImageRotation.Rotation_0deg;

    final inputImageFormat =
        InputImageFormatMethods.fromRawValue(image.format.raw) ??
            InputImageFormat.NV21;

    final planeData = image.planes.map(
      (Plane plane) {
        return InputImagePlaneMetadata(
          bytesPerRow: plane.bytesPerRow,
          height: plane.height,
          width: plane.width,
        );
      },
    ).toList();
    // print("the plae i found is: ${planeData.length}");

    final inputImageData = InputImageData(
      size: imageSize,
      imageRotation: imageRotation,
      inputImageFormat: inputImageFormat,
      planeData: planeData,
    );

    // print("image format: ${bitmap..content}");
    final inputImage =
        InputImage.fromBytes(bytes: bytes, inputImageData: inputImageData);
    // if (inputImage.bytes.isEmpty) {
    //   print("empty: not face found");
    // } else {
    //   Future.delayed(Duration(seconds: 2), () async {
    //     await _controller?.stopImageStream();
    //   });

    //   print("empty: face found");
    // }
    // print("input imagE: ${}");
    // callMethod(inputImage.bytes);
    // print("input image: ${inputImage.inputImageData.inputImageFormat}");
    widget.onImage(inputImage);
  }
}
