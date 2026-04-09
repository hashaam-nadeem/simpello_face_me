import 'package:face_me/routes/routes.dart';
import 'package:face_me/utils/const.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../notifiers/constdatanotifier.dart';

class AddDetail extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _AddDetail();
  }
}

class _AddDetail extends State<AddDetail> {
  var width, height;
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            AppRoutes.pop(context);
          },
          child: Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        width: width,
        height: height,
        padding: EdgeInsets.all(width * .03),
        child: Column(
          children: [
            SizedBox(
              height: height * .03,
            ),
            textField("CNIC", "USER CNIC:"),
            SizedBox(
              height: height * .03,
            ),
            textField("enter user name", "User Name:"),
            SizedBox(
              height: height * .03,
            ),
            Row(
              children: [
                Text(
                  "Select Id-Card image:",
                  style: TextStyle(
                      fontSize: height * .03,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                )
              ],
            ),
            SizedBox(
              height: height * .03,
            ),
            // ValueListenableBuilder(
            //     valueListenable: ConstValueNotifier.idCardimage,
            //     // ignore: missing_return
            //     builder: (context, value, child) {
            //       if (value == null) {
            //         return Row(
            //           mainAxisAlignment: MainAxisAlignment.center,
            //           children: [
            //             InkWell(
            //               onTap: () {
            //                 ConstValue().ImageSelection(context);
            //               },
            //               child: Icon(
            //                 Icons.camera_enhance,
            //                 size: height * .06,
            //                 color: Colors.grey,
            //               ),
            //             ),
            //           ],
            //         );
            //       } else {
            //         return Row(
            //           mainAxisAlignment: MainAxisAlignment.center,
            //           children: [
            //             Container(
            //               width: width * .85,
            //               height: height * .25,
            //               decoration: BoxDecoration(
            //                   borderRadius: BorderRadius.circular(width * .03),
            //                   image: DecorationImage(
            //                       image: FileImage(
            //                           ConstValueNotifier.idCardimage.value),
            //                       fit: BoxFit.cover)),
            //             )
            //           ],
            //         );
            //       }
            //     }),

            SizedBox(
              height: height * .04,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    // callMethod(arrBytes);
                    // print("hello world:");
                    // print("$bytes");
                    // ConstValueNotifier().setIdImage(context, null);
                    // AppRoutes.replace(context, AddDetail());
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
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget textField(hint, title) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              "$title",
              style: TextStyle(
                  fontSize: height * .03,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
            )
          ],
        ),
        SizedBox(
          height: height * .02,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: width * .85,
              height: height * .06,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(width * .02),
                  color: Colors.white,
                  border: Border.all(color: Colors.grey)),
              padding: EdgeInsets.all(width * .02),
              child: TextField(
                decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(width * .02),
                    hintText: "$hint"),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
