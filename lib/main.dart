//@dart=2.9
import 'package:camera/camera.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:face_camera/face_camera.dart';
import 'package:face_me/beaconWidgets/beacongWidget.dart';
import 'package:face_me/learningfacedetection/learningface.dart';
import 'package:face_me/screens/splash.dart';
import 'package:face_me/utils/colors.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/uploadImage_model.dart';
import 'package:permission_handler/permission_handler.dart';

//@dart=2.9
List<CameraDescription> cameras = [];
List<uploadImage> allFaces = [];

main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // await FaceCamera.intialize();
  await Firebase.initializeApp();
  await takePermission();
  await fetchUserFaces();

  runApp(MyApp());
}

getCamera() async {
  cameras = await availableCameras();
}

takePermission() async {
  await Permission.camera.request().then((value) {
    getCamera();
  });

//   if (status.isDenied) {
//     print("denies: ${status}");
//     // We didn't ask for permission yet or the permission has been denied before but not permanently.
//   }

// // You can can also directly ask the permission about its status.
//   if (await Permission.location.isRestricted) {
//     // The OS restricts access, for example because of parental controls.
  // }
}

void fetchUserFaces() async {
  var data = await FirebaseFirestore.instance.collection("faces").get();
  for (var element in data.docs) {
    allFaces.add(uploadImage.fromDocumentSnapshot(element));
  }
  print(allFaces.length);
}

class MyApp extends StatelessWidget {
  const MyApp({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(
          value: BeaconDevice(),
        ),
      ],
      child: MaterialApp(
          title: 'FaceME',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSwatch().copyWith(primary: mainColor),
          ),
          debugShowCheckedModeBanner: false,
          home:
              // LearningFace()
              SplashScreen()
          //  MyHomePage(),
          ),
    );
  }
}
