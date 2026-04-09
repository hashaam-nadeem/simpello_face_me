//@dart=2.9
import 'package:face_me/routes/routes.dart';
import 'package:face_me/utils/colors.dart';
import 'package:face_me/utils/textstyle.dart';
import 'package:face_me/widgets/customButton.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../screens/thankyouScreen.dart';

KeyDialog(BuildContext context) {
  showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
            backgroundColor: Colors.transparent,
            // shape: RoundedRectangleBorder(
            //     borderRadius: BorderRadius.all(Radius.circular(15.0))),
            // contentPadding: EdgeInsets.only(top: 10.0),
            content: Container(
                width: MediaQuery.of(context).size.width * .8,
                height: MediaQuery.of(context).size.height * .4,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(20))),
                child: Column(
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width * .8,
                      height: MediaQuery.of(context).size.height * .08,
                      decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20))),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * .1,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * .6,
                          height: MediaQuery.of(context).size.height * .06,
                          decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(20))),
                          child: TextField(
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Enter Number of key",
                                hintStyle: headingStyle.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.grey[350])),
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * .03,
                    ),
                    InkWell(
                        onTap: () {
                          AppRoutes.push(context, Thankyou());
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              margin: EdgeInsets.only(
                                  top:
                                      MediaQuery.of(context).size.height * .02),
                              width: MediaQuery.of(context).size.width * .4,
                              height: MediaQuery.of(context).size.height * .06,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                      MediaQuery.of(context).size.width * .12),
                                  color: mainColor),
                              child: Center(
                                child: Text(
                                  "Get",
                                  style: headingStyle.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              .03),
                                ),
                              ),
                            )
                          ],
                        ))
                    // Align(
                    //     alignment: Alignment.bottomCenter,
                    //     child: Container(
                    //         width: MediaQuery.of(context).size.width * .7,
                    //         height: MediaQuery.of(context).size.height * .25,
                    //         decoration: BoxDecoration(
                    //             color: Colors.white,
                    //             borderRadius:
                    //                 BorderRadius.all(Radius.circular(12))),
                    //         padding: EdgeInsets.only(left: 12, right: 12),
                    //         child: Column(
                    //           mainAxisAlignment: MainAxisAlignment.center,
                    //           children: [
                    //             SizedBox(
                    //               height:
                    //                   MediaQuery.of(context).size.height * .06,
                    //             ),
                    //             Row(
                    //               mainAxisAlignment: MainAxisAlignment.center,
                    //               children: [
                    //                 Flexible(
                    //                     child: Text(
                    //                   "Thank you for your order ",
                    //                   maxLines: 1,
                    //                   style:
                    //                       Theme.of(context).textTheme.subtitle1,
                    //                 )),
                    //               ],
                    //             ),
                    //             SizedBox(
                    //               height: 15,
                    //             ),
                    //             Row(
                    //               mainAxisAlignment: MainAxisAlignment.center,
                    //               children: [
                    //                 GestureDetector(
                    //                   onTap: () {
                    //                     Navigator.of(context).pop();
                    //                     // AppRoutes.makeFirst(
                    //                     //     context, HomePage1());
                    //                   },
                    //                   child: Container(
                    //                     margin: EdgeInsets.only(top: 10),
                    //                     width:
                    //                         MediaQuery.of(context).size.width *
                    //                             .3,
                    //                     height:
                    //                         MediaQuery.of(context).size.height *
                    //                             .06,
                    //                     decoration: BoxDecoration(
                    //                         borderRadius:
                    //                             BorderRadius.circular(10),
                    //                         color:
                    //                             Colors.grey.withOpacity(0.2)),
                    //                     child: Center(
                    //                       child: Text(
                    //                         "oK",
                    //                         textAlign: TextAlign.center,
                    //                         //   maxLines: 1,
                    //                         overflow: TextOverflow.clip,
                    //                         style: Theme.of(context)
                    //                             .textTheme
                    //                             .subtitle1,
                    //                       ),
                    //                     ),
                    //                   ),
                    //                 ),
                    //               ],
                    //             ),
                    //             SizedBox(
                    //               height: 10,
                    //             ),
                    //           ],
                    //         ))),
                    // Align(
                    //   alignment: Alignment.topCenter,
                    //   child: Container(
                    //     width: MediaQuery.of(context).size.width * .2,
                    //     height: MediaQuery.of(context).size.height * .1,
                    //     decoration: BoxDecoration(
                    //         shape: BoxShape.circle,
                    //         color: Theme.of(context).primaryColor),
                    //     child: Center(
                    //       child: Icon(
                    //         FontAwesomeIcons.bookmark,
                    //         color: Colors.white,
                    //         size: 40,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                )),
          ));
}
