import 'package:face_me/helper/repository.dart';
import 'package:flutter/material.dart';

import '../notifiers/constdatanotifier.dart';
import '../routes/routes.dart';

var termsText =
    "Your reservation is guaranteed with a valid credit card on file until the day of your arrival. After that time, a \$100 incidental hold for the room reservation will be applied to your credit card which will be released upon check out after the room is confirmed in good condition. Additionally, the total amount of your reservation will be charged to your credit card 24 hours prior to your arrival. If your credit card transaction is declined, the hotel has the right to cancel your reservation, your room will no longer be guaranteed, and the room may be reassigned. We will send you a cancellation confirmation via email immediately after canceling your booking. Cancellation fees and charges may apply. All guests have to be 21 years old and present to book a room. Is it really you? A valid photo ID is required upon check-in (this will be done digitally via our Guest App) All requests to reserve a room must include the first and last name of the adult occupying the room and a valid credit card for a guarantee of arrival. Our room rates are always awesome, and they are subject to change All rooms are subject to a 10% occupancy tax, 2% TBID Tourism Business Improvement District. (Taxes and Fees are Subject to Change) Group trips are fun! When booking, keep maximum occupancy rules in mind- two people max for rooms with a single bed (Queen or King) and four people max for rooms with multiple beds. Additional guests must be confirmed with management or a 250 fine will be charged to the guest for any violation. Check-in / Check-Out / Business hours Normal Business Hours are 8am to 9pm, seven days a week. Check-in time: 4:00 p.m. Your Room Will Be Ready.  Check-out time: 10:00 a.m. Have Safe Travels! Check-in at 4pm PST You can check-in any time after 4PM (Pacific Standard Time). Room Number and Check-in Codes will be provided to you the day of your arrival via email and your Guest App. The balance (if any) of your reservation will be charged to your credit card 24 hours prior to your arrival. Please Note: that check-in cannot be completed until full payment and security deposit pre-authorization for the room has been received and approved. Our check-in process is fully automated. We do not have a receptionist or front desk clerk. If you need to speak with Customer Support, you can do so via Our Guest app on the top right corner there is an Icon Button to reach our Customer Support team. Our Guest App will also provide you with local information during your stay such as the location of near-by shops, good places where you can eat, sights you may like to see, places to go at night, etc";

class ConstValue {
  // ImageSelection(BuildContext context) {
  //   return showDialog(
  //       context: context,
  //       builder: (context) => AlertDialog(
  //             backgroundColor: Colors.transparent,
  //             // shape: RoundedRectangleBorder(
  //             //     borderRadius: BorderRadius.all(Radius.circular(15.0))),
  //             contentPadding: EdgeInsets.only(top: 10.0),
  //             content: Container(
  //                 width: MediaQuery.of(context).size.width * .7,
  //                 height: MediaQuery.of(context).size.height * .3,
  //                 child: Stack(
  //                   children: [
  //                     Align(
  //                         alignment: Alignment.bottomCenter,
  //                         child: Container(
  //                             width: MediaQuery.of(context).size.width * .7,
  //                             height: MediaQuery.of(context).size.height * .25,
  //                             decoration: BoxDecoration(
  //                                 color: Colors.white,
  //                                 borderRadius:
  //                                     BorderRadius.all(Radius.circular(12))),
  //                             child: Column(
  //                               mainAxisAlignment: MainAxisAlignment.center,
  //                               children: [
  //                                 SizedBox(
  //                                   height: 15,
  //                                 ),
  //                                 Row(
  //                                   mainAxisAlignment: MainAxisAlignment.center,
  //                                   children: [
  //                                     GestureDetector(
  //                                       onTap: () {
  //                                         Repository()
  //                                             .chooseImage(true)
  //                                             .then((value) {
  //                                           if (value != null) {
  //                                             // setState(() {
  //                                             //   final bytes = Io.File(value.path)
  //                                             //       .readAsBytesSync();
  //                                             //   var img64 = base64Encode(bytes);
  //                                             //   base64Images = img64;
  //                                             //   image = value;
  //                                             //   // images.add(img64);
  //                                             //   // _image.value.add(value);
  //                                             // });
  //                                             ConstValueNotifier()
  //                                                 .setIdImage(context, value);
  //                                             AppRoutes.pop(context);
  //                                             //   setState(() {
  //                                             //     if (id == 1) {
  //                                             //       final bytes = Io.File(value.path)
  //                                             //           .readAsBytesSync();
  //                                             //       var img64 = base64Encode(bytes);
  //                                             //       idFront = img64;
  //                                             //       qataridFront = value;
  //                                             //     } else if (id == 2) {
  //                                             //       final bytes = Io.File(value.path)
  //                                             //           .readAsBytesSync();
  //                                             //       var img64 = base64Encode(bytes);
  //                                             //       idBack = img64;
  //                                             //       qataridBack = value;
  //                                             //     } else if (id == 3) {
  //                                             //       final bytes = Io.File(value.path)
  //                                             //           .readAsBytesSync();
  //                                             //       var img64 = base64Encode(bytes);
  //                                             //       pasport = img64;
  //                                             //       passport = value;
  //                                             //     } else if (id == 4) {
  //                                             //       final bytes = Io.File(value.path)
  //                                             //           .readAsBytesSync();
  //                                             //       var img64 = base64Encode(bytes);
  //                                             //       licence = img64;
  //                                             //       lic = value;
  //                                             //     }
  //                                             //   });
  //                                             //   print("selectedc images: $value");
  //                                             //   final bytes = Io.File(value.path)
  //                                             //       .readAsBytesSync();
  //                                             //   final img = base64Encode(bytes);
  //                                             //   setState(() {
  //                                             //     _img = img;
  //                                             //   });
  //                                           }
  //                                         });
  //                                       },
  //                                       child: Container(
  //                                         margin: EdgeInsets.only(
  //                                           top: 10,
  //                                         ),
  //                                         width: MediaQuery.of(context)
  //                                                 .size
  //                                                 .width *
  //                                             .3,
  //                                         height: MediaQuery.of(context)
  //                                                 .size
  //                                                 .height *
  //                                             .06,
  //                                         decoration: BoxDecoration(
  //                                             borderRadius:
  //                                                 BorderRadius.circular(10),
  //                                             border: Border.all(
  //                                                 color: Colors.green),
  //                                             color: Colors.green),
  //                                         child: Center(
  //                                           child: Text("Gallery",
  //                                               textAlign: TextAlign.center,

  //                                               //   maxLines: 1,
  //                                               overflow: TextOverflow.clip,
  //                                               style: TextStyle(
  //                                                   color: Colors.white,
  //                                                   fontSize: 16)),
  //                                         ),
  //                                       ),
  //                                     ),
  //                                   ],
  //                                 ),
  //                                 SizedBox(
  //                                   height: 10,
  //                                 ),
  //                                 Row(
  //                                   mainAxisAlignment: MainAxisAlignment.center,
  //                                   children: [
  //                                     GestureDetector(
  //                                       onTap: () {
  //                                         Repository()
  //                                             .chooseImage(false)
  //                                             .then((value) {
  //                                           if (value != null) {
  //                                             ConstValueNotifier()
  //                                                 .setIdImage(context, value);
  //                                             AppRoutes.pop(context);
  //                                             //   setState(() {
  //                                             //     if (id == 1) {
  //                                             //       final bytes = Io.File(value.path)
  //                                             //           .readAsBytesSync();
  //                                             //       var img64 = base64Encode(bytes);
  //                                             //       idFront = img64;
  //                                             //       qataridFront = value;
  //                                             //     } else if (id == 2) {
  //                                             //       final bytes = Io.File(value.path)
  //                                             //           .readAsBytesSync();
  //                                             //       var img64 = base64Encode(bytes);
  //                                             //       idBack = img64;
  //                                             //       qataridBack = value;
  //                                             //     } else if (id == 3) {
  //                                             //       final bytes = Io.File(value.path)
  //                                             //           .readAsBytesSync();
  //                                             //       var img64 = base64Encode(bytes);
  //                                             //       pasport = img64;
  //                                             //       passport = value;
  //                                             //     } else if (id == 4) {
  //                                             //       final bytes = Io.File(value.path)
  //                                             //           .readAsBytesSync();
  //                                             //       var img64 = base64Encode(bytes);
  //                                             //       licence = img64;
  //                                             //       lic = value;
  //                                             //     }
  //                                             //   });
  //                                             //   print("selectedc images: $value");
  //                                             //   final bytes = Io.File(value.path)
  //                                             //       .readAsBytesSync();
  //                                             //   final img = base64Encode(bytes);
  //                                             //   setState(() {
  //                                             //     _img = img;
  //                                             //   });
  //                                           }
  //                                         });
  //                                       },
  //                                       child: Container(
  //                                         margin: EdgeInsets.only(top: 10),
  //                                         width: MediaQuery.of(context)
  //                                                 .size
  //                                                 .width *
  //                                             .3,
  //                                         height: MediaQuery.of(context)
  //                                                 .size
  //                                                 .height *
  //                                             .06,
  //                                         decoration: BoxDecoration(
  //                                             borderRadius:
  //                                                 BorderRadius.circular(10),
  //                                             border: Border.all(
  //                                                 color: Colors.green),
  //                                             color: Colors.green),
  //                                         child: Center(
  //                                             child: Text("Camera",
  //                                                 textAlign: TextAlign.center,
  //                                                 //   maxLines: 1,
  //                                                 overflow: TextOverflow.clip,
  //                                                 style: TextStyle(
  //                                                     color: Colors.white,
  //                                                     fontSize: 16))),
  //                                       ),
  //                                     ),
  //                                   ],
  //                                 ),
  //                               ],
  //                             ))),
  //                     Align(
  //                       alignment: Alignment.topCenter,
  //                       child: Container(
  //                         width: MediaQuery.of(context).size.width * .2,
  //                         height: MediaQuery.of(context).size.height * .1,
  //                         decoration: BoxDecoration(
  //                             shape: BoxShape.circle,
  //                             color: Theme.of(context).primaryColor),
  //                         child: Center(
  //                           child: Icon(
  //                             Icons.image_search_outlined,
  //                             color: Colors.white,
  //                             size: 40,
  //                           ),
  //                         ),
  //                       ),
  //                     ),
  //                   ],
  //                 )),
  //           ));
  // }

}

void showInfo(context) {}
