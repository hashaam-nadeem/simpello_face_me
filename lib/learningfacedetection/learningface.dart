import 'package:face_me/model/singleton.dart';
import 'package:face_me/routes/routes.dart';
import 'package:face_me/screens/HomeScreen.dart';
import 'package:face_me/screens/advertisingScreen.dart';
import 'package:flutter/material.dart';
import 'package:learning_face_detection/learning_face_detection.dart';
import 'package:learning_input_image/learning_input_image.dart';
import 'package:provider/provider.dart';

class LearningFace extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FaceDetectionState(),
      child: FaceDetectionPage(),
    );
  }
}

class FaceDetectionPage extends StatefulWidget {
  @override
  _FaceDetectionPageState createState() => _FaceDetectionPageState();
}

class _FaceDetectionPageState extends State<FaceDetectionPage> {
  FaceDetectionState get state => Provider.of(context, listen: false);
  var width, height;
  FaceDetector _detector = FaceDetector(
    mode: FaceDetectorMode.accurate,
    detectLandmark: true,
    detectContour: true,
    enableClassification: true,
    enableTracking: true,
  );

  @override
  void dispose() {
    _detector.dispose();
    super.dispose();
  }

  bool faceMatched = false;
  Future<void> _detectFaces(InputImage image) async {
    if (state.isNotProcessing) {
      state.startProcessing();
      state.image = image;
      state.data = await _detector.detect(image);
      // Future.delayed(Duration(seconds: 2), () {
      //   faceMatched = true;

      //   setState(() {
      //     User.userData.faces = state.data;
      //   });
      //   AppRoutes.replace(
      //       context,
      //       HomeScreen(
      //         isFaceMatched: faceMatched,
      //       ));
      //   // CameraNotifier().setIdImage(context, faces);
      //   // callMethod(inputImage.bytes);
      //   // print("sadadsa:  ${d}");
      // });
      // state.stopProcessing();
    }
  }

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return InputCameraView(
      canSwitchMode: false,
      cameraDefault: InputCameraType.front,
      title: '',
      mode: InputCameraMode.live,
      onImage: _detectFaces,
      resolutionPreset: ResolutionPreset.low,
      overlay: Consumer<FaceDetectionState>(
        builder: (_, state, __) {
          if (state.isEmpty) {
            return Container();

            // AdvertisingScreen();
          }

          Size originalSize = state.size!;
          Size size = MediaQuery.of(context).size;

          // if image source from gallery
          // image display size is scaled to 360x360 with retaining aspect ratio
          if (state.notFromLive) {
            if (originalSize.aspectRatio > 1) {
              size = Size(MediaQuery.of(context).size.width,
                  MediaQuery.of(context).size.height * .6
                  //360.0 / originalSize.aspectRatio
                  );
            } else {
              size = Size(width, height);
            }
          }

          return FaceOverlay(
            size: size,
            boundFill: true,
            originalSize: originalSize,
            rotation: state.rotation,
            boundStroke: false,
            faces: state.data,
            // contourColor: Colors.white.withOpacity(0.8),
            landmarkColor: Colors.lightBlue.withOpacity(0.8),
          );
        },
      ),
    );
  }
}

class FaceDetectionState extends ChangeNotifier {
  InputImage? _image;
  List<Face> _data = [];
  bool _isProcessing = false;

  InputImage? get image => _image;
  List<Face> get data => _data;

  String? get type => _image?.type;
  InputImageRotation? get rotation => _image?.metadata?.rotation;
  Size? get size => _image?.metadata?.size;

  bool get isNotProcessing => !_isProcessing;
  bool get isEmpty => data.isEmpty;
  bool get isFromLive => type == 'bytes';
  bool get notFromLive => !isFromLive;

  void startProcessing() {
    _isProcessing = true;
    notifyListeners();
  }

  void stopProcessing() {
    _isProcessing = false;
    notifyListeners();
  }

  set image(InputImage? image) {
    _image = image;

    if (notFromLive) {
      _data = [];
    }
    notifyListeners();
  }

  set data(List<Face> data) {
    _data = data;
    notifyListeners();
  }
}
