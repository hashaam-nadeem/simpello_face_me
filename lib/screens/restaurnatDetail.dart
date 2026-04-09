
import 'package:face_me/notifiers/cameranotifier.dart';
import 'package:face_me/routes/routes.dart';
import 'package:face_me/screens/keyScreen.dart';
import 'package:face_me/utils/asstesUsed.dart';
import 'package:face_me/utils/colors.dart';
import 'package:face_me/widgets/simpelloPoweredTermsBackground.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:slider_button/slider_button.dart';
import '../model/singleton.dart';
import '../utils/textstyle.dart';
import 'dart:async';
import 'dart:ui' as ui;


class RoomDetail extends StatefulWidget {

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _RoomDetail();
  }
}

class _RoomDetail extends State<RoomDetail> {
  var width, height;
  bool swipe = false;
  swapingCall() {
    setState(() {
      swipe = true;
    });
    // Future.delayed(Duration(seconds: 10), () {
    //   AppRoutes.makeFirst(context, MyHomePage());
    // });
  }

  List bitmapList = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
   // uploadImages();
    // setData();
    // CameraNotifier().setIdImage(context, widget.byte);
    print("data i got is : ${User.userData.faces}");
    // convesiontoFile();

    // callMethod(widget.byte);
    // print("finaly i got faces: ${CameraNotifier.cameraData.value}");
  }

  setData() {
    Future.delayed(Duration(seconds: 2), () {
      CameraNotifier().setIdImage(context, User.userData.faces.first);
    });
  }

  static Future<ui.Image> bytesToImage(imgBytes) async {
    ui.Codec codec = await ui.instantiateImageCodec(imgBytes);
    ui.FrameInfo frame = await codec.getNextFrame();
    return frame.image;
  }

  // convesiontoFile() async {
  //   // var d = await bytesToImage(data);
  //   // print("after conversion: ${d}");
  //   print("finaly i got a photo");
  //   final stuff = widget.byte;
  //   final directory = await getApplicationDocumentsDirectory();
  //   final pathOfImage = await File('${directory.path}/legendary.png').create();
  //   final databytes = stuff.buffer.asUint8List();
  //   var a = await pathOfImage.writeAsBytes(databytes);
  //   ByteData imageBytes = await rootBundle.load("${a.path}");
  //   List<int> values = imageBytes.buffer.asUint8List();
  //   img.Image photo;
  //   photo = img.decodeImage(values);
  //   print("finaly i got a photo2222222");
  //   print("finaly i got a photo: ${photo}");
  //   setState(() {
  //     file = a;
  //   });
  //   print("after conversion is: ${a.path}");
  // }

  var file;
  callMethod(bytes) async {
    // var _image = MemoryImage(widget.byte);
    // print("the image i get is: ${_image}");
    // // setState(() {
    // //   Bitmap bitmap = Bitmap.fromHeadful(500, 500, bytes);
    // //   // print("content: ${bitmap.content}");
    // //   bitmapList.add(bitmap.content);
    // // });
    // Map<String, dynamic> data = <String, dynamic>{
    //   "bytes": bytes,
    // };

    // // print("data: $data");
    const platform = const MethodChannel('flutter.native/helper');

    var sharedData =
        await platform.invokeMethod("changeColor", "").then((value) {
      print("the data count of face detection from  java file: $value");
    });
    // CameraNotifier().callNative(data);
  }

  List<String> images = [room1, room2, room3];
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    // TODO: implement build
    return Scaffold(
        // backgroundColor: Color.fromARGB(244, 158, 158, 158),
        body: Container(
      width: width,
      height: height,
      child: Stack(
        children: [
          SimpelloPoweredTermsBackground(),
          Column(
            children: [
              SizedBox(
                height: height * .06,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.network(
                    maummeBay,
                    height: height * .1,
                    width: width * .5,
                    allowDrawingOutsideViewBox: true,
                  ),
                ],
              ),
              SizedBox(
                height: height * .02,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                      child: Text(
                    "1750 State Park Road #22 \n Oregon, OH 43616",
                    textAlign: TextAlign.center,
                    style: headingStyle.copyWith(
                        fontWeight: FontWeight.w300, color: Colors.black),
                  ))
                ],
              ),
              SizedBox(
                height: height * .02,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [title("Room No: "), detail("209")],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [title("Check in Date: "), detail("Aug 17th 2022")],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [title("Check out Date: "), detail("Aug 20th 2022")],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [title("Total Stay: "), detail("2 days")],
              ),
              SizedBox(
                height: height * .04,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: width * .76,
                    height: height * .08,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(width * .4),
                      color: mainColor,
                    ),
                    padding: EdgeInsets.all(width * .01),
                    child: Center(
                      child: Container(
                        width: width * .7,
                        child: SliderButton(
                          action: () {
                            AppRoutes.push(context, KeyScreen());

                            ///Do something here OnSlide
                          },

                          ///Put label over here
                          label: Text(
                            "Slide to Confirm Check IN",
                            style: TextStyle(
                                color: Color(0xff4a4a4a),
                                fontWeight: FontWeight.w600,
                                fontSize: height * .02),
                          ),
                          icon: Center(
                              child: Icon(
                            Icons.keyboard_arrow_right_rounded,
                            color: Colors.white,
                            size: height * .06,
                            semanticLabel:
                                'Text to announce in accessibility modes',
                          )),

                          ///Change All the color and size from here.
                          width: 120,
                          radius: height * .08,
                          buttonColor: Colors.black,
                          backgroundColor: mainColor,
                          highlightedColor: Colors.black,
                          baseColor: Colors.white,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ],
      ),
    )

        // Container(
        //   width: width,
        //   height: height,
        //   child: ValueListenableBuilder(
        //       valueListenable: CameraNotifier.cameraData,
        //       // ignore: missing_return
        //       builder: (context, value, child) {
        //         if (User.userData.faces == null) {
        //           return Center(
        //             child: CircularProgressIndicator(),
        //           );
        //         } else {
        //           return swipe == false
        //               ? Container(
        //                   width: width,
        //                   // height: height,
        //                   // padding: EdgeInsets.all(width * .03),
        //                   child: Column(
        //                     children: [
        //                       // SizedBox(
        //                       //   height: height,
        //                       // ),
        //                       Row(
        //                         mainAxisAlignment: MainAxisAlignment.center,
        //                         children: [
        //                           Container(
        //                               // margin: EdgeInsets.only(top: height * .03),
        //                               // padding: EdgeInsets.all(width * .05),
        //                               width: width,
        //                               height: height * .4,
        //                               decoration: BoxDecoration(
        //                                 borderRadius:
        //                                     BorderRadius.circular(width * .05),
        //                               ),
        //                               child: Swiper(
        //                                 itemBuilder:
        //                                     (BuildContext context, int index) {
        //                                   return new Image.asset(
        //                                     images[index],
        //                                     fit: BoxFit.cover,
        //                                   );
        //                                 },
        //                                 // indicatorLayout: PageIndicatorLayout.COLOR,
        //                                 autoplay: true,
        //                                 itemCount: images.length,
        //                                 pagination: new SwiperPagination(),
        //                                 control: new SwiperControl(),
        //                               ))
        //                         ],
        //                       ),
        //                       SizedBox(
        //                         height: height * .05,
        //                       ),

        //                       Row(
        //                         mainAxisAlignment: MainAxisAlignment.center,
        //                         children: [
        //                           Container(
        //                             width: width * .97,
        //                             height: height * .4,

        //                             // margin: EdgeInsets.only(
        //                             //     left: width * .02, right: width * .02),
        //                             decoration: BoxDecoration(
        //                               borderRadius:
        //                                   BorderRadius.circular(width * .03),
        //                               boxShadow: [
        //                                 BoxShadow(
        //                                     color: Colors.white,
        //                                     spreadRadius: 0.5,
        //                                     blurRadius: 0.5)
        //                               ],
        //                               color: greyColor,
        //                             ),
        //                             padding: EdgeInsets.all(width * .02),
        //                             child: Column(
        //                               children: [
        //                                 Row(
        //                                   mainAxisAlignment:
        //                                       MainAxisAlignment.center,
        //                                   children: [
        //                                     SizedBox(
        //                                       width: width * .02,
        //                                     ),
        //                                     Flexible(
        //                                       child: Text(
        //                                         "Welcome John Doe to Hyatt Regency",
        //                                         maxLines: 1,
        //                                         textAlign: TextAlign.center,
        //                                         overflow: TextOverflow.ellipsis,
        //                                         style: TextStyle(
        //                                             fontSize: height * .03,
        //                                             color: Colors.white,
        //                                             fontWeight:
        //                                                 FontWeight.bold),
        //                                       ),
        //                                     ),
        //                                     SizedBox(
        //                                       width: width * .02,
        //                                     ),
        //                                   ],
        //                                 ),
        //                                 SizedBox(
        //                                   height: height * .02,
        //                                 ),
        //                                 Row(
        //                                   mainAxisAlignment:
        //                                       MainAxisAlignment.center,
        //                                   children: [
        //                                     SizedBox(
        //                                       width: width * .02,
        //                                     ),
        //                                     Flexible(
        //                                       child: Text(
        //                                         "Room No: 203",
        //                                         maxLines: 1,
        //                                         textAlign: TextAlign.center,
        //                                         overflow: TextOverflow.ellipsis,
        //                                         style: TextStyle(
        //                                             fontSize: height * .03,
        //                                             color: Colors.white,
        //                                             fontWeight:
        //                                                 FontWeight.w300),
        //                                       ),
        //                                     ),
        //                                     SizedBox(
        //                                       width: width * .02,
        //                                     ),
        //                                   ],
        //                                 ),
        //                                 SizedBox(
        //                                   height: height * .02,
        //                                 ),
        //                                 Row(
        //                                   mainAxisAlignment:
        //                                       MainAxisAlignment.center,
        //                                   children: [
        //                                     SizedBox(
        //                                       width: width * .02,
        //                                     ),
        //                                     Flexible(
        //                                       child: Text(
        //                                         "Check In  Date: 18 August 2022",
        //                                         maxLines: 1,
        //                                         textAlign: TextAlign.center,
        //                                         overflow: TextOverflow.ellipsis,
        //                                         style: TextStyle(
        //                                             fontSize: height * .03,
        //                                             color: Colors.white,
        //                                             fontWeight:
        //                                                 FontWeight.w300),
        //                                       ),
        //                                     ),
        //                                     SizedBox(
        //                                       width: width * .02,
        //                                     ),
        //                                   ],
        //                                 ),
        //                                 SizedBox(
        //                                   height: height * .02,
        //                                 ),
        //                                 Row(
        //                                   mainAxisAlignment:
        //                                       MainAxisAlignment.center,
        //                                   children: [
        //                                     SizedBox(
        //                                       width: width * .02,
        //                                     ),
        //                                     Flexible(
        //                                       child: Text(
        //                                         "Check out Date: 20 August 2022",
        //                                         maxLines: 1,
        //                                         textAlign: TextAlign.center,
        //                                         overflow: TextOverflow.ellipsis,
        //                                         style: TextStyle(
        //                                             fontSize: height * .03,
        //                                             color: Colors.white,
        //                                             fontWeight:
        //                                                 FontWeight.w300),
        //                                       ),
        //                                     ),
        //                                     SizedBox(
        //                                       width: width * .02,
        //                                     ),
        //                                   ],
        //                                 ),
        //                                 SizedBox(
        //                                   height: height * .02,
        //                                 ),
        //                                 Row(
        //                                   mainAxisAlignment:
        //                                       MainAxisAlignment.center,
        //                                   children: [
        //                                     SizedBox(
        //                                       width: width * .02,
        //                                     ),
        //                                     Flexible(
        //                                       child: Text(
        //                                         "Total Stay: 2 days",
        //                                         maxLines: 1,
        //                                         textAlign: TextAlign.center,
        //                                         overflow: TextOverflow.ellipsis,
        //                                         style: TextStyle(
        //                                             fontSize: height * .03,
        //                                             color: Colors.white,
        //                                             fontWeight:
        //                                                 FontWeight.w300),
        //                                       ),
        //                                     ),
        //                                     SizedBox(
        //                                       width: width * .02,
        //                                     ),
        //                                   ],
        //                                 ),
        //                               ],
        //                             ),
        //                           )
        //                         ],
        //                       ),
        //                       SizedBox(
        //                         height: height * .03,
        //                       ),
        //                       // detail(
        //                       //     "Lorem ipsum dolor sit amet. Aut dolorem facilis et dolores recusandae ut reiciendis consequatur? Aut ducimus expedita rem eaque quo officia excepturi et consectetur consequatur. A sunt doloremque aut vitae nesciunt At quia quos ut corrupti nemo in quibusdam corrupti. Sit deserunt doloremque aut possimus minus ex cumque cupiditate et consequatur inventore in galisum suscipit ut odit velit ut veritatis deserunt."),

        //                       // SizedBox(
        //                       //   height: height * .06,
        //                       // ),
        //                     ],
        //                   ),
        //                 )
        //               : Container(
        //                   width: width,
        //                   height: height,
        //                   decoration: BoxDecoration(
        //                       // image: DecorationImage(
        //                       //     image: AssetImage("images/swiping.gif"),
        //                       //     fit: BoxFit.cover)
        //                       ),
        //                   padding: EdgeInsets.all(width * .03),
        //                   child: Column(
        //                     children: [
        //                       SizedBox(
        //                         height: height * .05,
        //                       ),
        //                       Row(
        //                         mainAxisAlignment: MainAxisAlignment.center,
        //                         children: [
        //                           Text(
        //                             "Let us get your room key",
        //                             textAlign: TextAlign.center,
        //                             style: headingStyle.copyWith(
        //                                 fontSize: height * .04,
        //                                 color: lightPurple,
        //                                 fontWeight: FontWeight.w600),
        //                           ),
        //                         ],
        //                       ),
        //                       SizedBox(
        //                         height: height * .02,
        //                       ),
        //                       Row(
        //                         mainAxisAlignment: MainAxisAlignment.center,
        //                         children: [
        //                           Container(
        //                             width: width * .9,
        //                             height: height * .5,
        //                             decoration: BoxDecoration(
        //                                 color: Colors.grey[350],
        //                                 image: DecorationImage(
        //                                     image: AssetImage(
        //                                         "images/testing.gif"),
        //                                     fit: BoxFit.contain)),
        //                           ),
        //                         ],
        //                       ),
        //                       SizedBox(
        //                         height: height * .08,
        //                       ),
        //                       Row(
        //                         mainAxisAlignment: MainAxisAlignment.center,
        //                         children: [
        //                           InkWell(
        //                             onTap: () {
        //                               AppRoutes.push(context, Thankyou());
        //                               // AppRoutes.makeFirst(context, SplashScreen());
        //                             },
        //                             child: Container(
        //                               width: width * .9,
        //                               height: height * .06,
        //                               decoration: BoxDecoration(
        //                                 borderRadius:
        //                                     BorderRadius.circular(width * .03),
        //                                 color: lightPurple,
        //                               ),
        //                               // margin: EdgeInsets.only(bottom: height * .08),
        //                               child: Center(
        //                                 child: Text(
        //                                   "I am Done!",
        //                                   style: TextStyle(
        //                                       fontSize: 16,
        //                                       fontWeight: FontWeight.bold,
        //                                       color: Colors.white),
        //                                 ),
        //                               ),
        //                             ),
        //                           ),
        //                         ],
        //                       ),
        //                       SizedBox(
        //                         height: height * .04,
        //                       ),
        //                       Row(
        //                         mainAxisAlignment: MainAxisAlignment.center,
        //                         children: [
        //                           InkWell(
        //                             onTap: () {},
        //                             child: Container(
        //                               width: width * .9,
        //                               height: height * .06,
        //                               decoration: BoxDecoration(
        //                                 borderRadius:
        //                                     BorderRadius.circular(width * .03),
        //                                 color: lightPurple,
        //                               ),
        //                               // margin: EdgeInsets.only(bottom: height * .08),
        //                               child: Center(
        //                                 child: Text(
        //                                   "Problem activating KeyCard, Try again!",
        //                                   style: TextStyle(
        //                                       fontSize: 16,
        //                                       fontWeight: FontWeight.bold,
        //                                       color: Colors.white),
        //                                 ),
        //                               ),
        //                             ),
        //                           ),
        //                         ],
        //                       ),
        //                     ],
        //                   ),
        //                 );
        //         }
        //       }),
        // )
        );
  }

  Widget title(text) {
    return Padding(
      padding: EdgeInsets.only(left: width * .05, top: height * .04),
      child: Text(
        "$text",
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
            fontSize: height * .027,
            color: mainColor,
            fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget detail(text) {
    return Padding(
      padding: EdgeInsets.only(right: width * .05, top: height * .04),
      child: Text(
        "$text",
        style:
            TextStyle(fontSize: height * .027, fontWeight: FontWeight.normal),
      ),
    );
  }
}
