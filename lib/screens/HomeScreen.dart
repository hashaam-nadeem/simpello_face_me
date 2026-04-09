import 'package:face_me/routes/routes.dart';
import 'package:face_me/screens/restaurnatDetail.dart';
import 'package:face_me/utils/asstesUsed.dart';
import 'package:face_me/utils/colors.dart';
import 'package:face_me/utils/textstyle.dart';
import 'package:face_me/widgets/simpelloPowered.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class HomeScreen extends StatefulWidget {
  bool isFaceMatched;
  HomeScreen({required this.isFaceMatched});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _SplashScreen();
  }
}

class _SplashScreen extends State<HomeScreen> {
  var width, height;
  bool accept = false;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      floatingActionButton: Container(
        padding: EdgeInsets.only(bottom: height * .09),
        child: InkWell(
          onTap: () {
            showInfo();
          },
          child: Image.asset(
            "images/info.png",
            // width: width * .38,
            height: height * .05,
          ),
        ),
      ),
      body: Container(
        width: width,
        height: height,
        // padding: EdgeInsets.all(width * .03),
        decoration: BoxDecoration(
            image: DecorationImage(
          image: AssetImage("$splashBackground"),
          fit: BoxFit.fill,
          // colorFilter: new ColorFilter.mode(
          //     Colors.black.withOpacity(0.), BlendMode.darken),
        )),
        child: Stack(
          children: [
            SimpelloPowered(),
            Column(
              children: [
                SizedBox(
                  height: height * .12,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'images/logo.svg',
                      height: height * .15,
                      width: width * .7,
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
                        "Welcome to the Great Ohio Lodges",
                        textAlign: TextAlign.center,
                        style: headingStyle.copyWith(
                            fontSize: height * .03,
                            color: mainColor,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: height * .04,
                ),

                // InkWell(
                //     onTap: () {
                //       showInfo();
                //     },
                //     child:
                //     CustomButton(
                //       width: width * .25,
                //       height: height * .2,
                //       title: "INFO",
                //       icon: Icons.info,
                //     )
                //     ),
                // SizedBox(
                //   width: width * .02,
                // ),
                widget.isFaceMatched
                    ? Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () {
                                  AppRoutes.push(context, RoomDetail());
                                },
                                child: Image.asset(
                                  "images/checkIN.png",
                                  width: width * .38,
                                  height: height * .13,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: height * .03,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "CHECK IN",
                                textAlign: TextAlign.center,
                                style: headingStyle.copyWith(
                                    fontSize: height * .025,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: height * .02,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "     A very warm welcome to you,please click on the\n  check-in button and we will have you on your way to\n                              your room in no time!.",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: height * .025,
                                ),
                              ),
                            ],
                          ),
                        ],
                      )
                    : Padding(
                        padding: EdgeInsets.only(left: width * .05),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "Hmmm!",
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: height * .03,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "Looks like we could not locate your booking.\n",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: height * .022,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "If you have a booking and pre-checked in one the app then\nplease make sure the app is running and the bluetooth is\neabled.\n",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: height * .022,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "If you still cannot check-in, please proceed to the front desk.\n",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: height * .021,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "We apologize for the inconvenience.",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: height * .022,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void showInfo() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
            height: MediaQuery.of(context).size.height * .7,
            margin:
                EdgeInsets.only(top: MediaQuery.of(context).size.height * .02),
            width: MediaQuery.of(context).size.width,
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                top: height * .03,
                right: 10,
                left: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(width * .1),
                topRight: Radius.circular(width * .1),
              ),
              color: Colors.white,
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  RichText(
                      text: TextSpan(
                    text: 'Introduction ',
                    style: labelTextStyle.copyWith(
                        fontSize: height * .045,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                    children: <TextSpan>[
                      TextSpan(
                          text:
                              "\n Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum. Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos qui ratione voluptatem sequi nesciunt. Neque porro quisquam est, qui dolorem ipsum quia dolor sit amet, consectetur, adipisci velit, sed quia non numquam eius modi tempora incidunt ut labore et dolore magnam aliquam quaerat voluptatem. Ut enim ad minima veniam, quis nostrum exercitationem ullam corporis suscipit laboriosam, nisi ut aliquid ex ea commodi consequatur? Quis autem vel eum iure reprehenderit qui in ea voluptate velit esse quam nihil molestiae consequatur, vel illum qui dolorem eum fugiat quo voluptas nulla pariatur At vero eos et accusamus et iusto odio dignissimos ducimus qui blanditiis praesentium voluptatum deleniti atque corrupti quos dolores et quas molestias excepturi sint occaecati cupiditate non provident, similique sunt in culpa qui officia deserunt mollitia animi, id est laborum et dolorum fuga. Et harum quidem rerum facilis est et expedita distinctio. Nam libero tempore, cum soluta nobis est eligendi optio cumque nihil impedit quo minus id quod maxime placeat facere possimus, omnis voluptas assumenda est, omnis dolor repellendus. Temporibus autem quibusdam et aut officiis debitis aut rerum necessitatibus saepe eveniet ut et voluptates repudiandae sint et molestiae non recusandae. Itaque earum rerum hic tenetur a sapiente delectus, ut aut reiciendis voluptatibus maiores alias consequatur aut perferendis doloribus asperiores repellat.",
                          style: labelTextStyle.copyWith(
                              fontSize: height * .03,
                              fontWeight: FontWeight.normal,
                              color: Colors.grey[700])),
                    ],
                  ))
                ],
              ),
            ));
      },
    );
  }
}
