// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';

// final Uri _url = Uri.parse('https://google.com');

// class Openbrower extends StatefulWidget {
//   const Openbrower({Key? key}) : super(key: key);

//   @override
//   State<Openbrower> createState() => _OpenbrowerState();
// }

// class _OpenbrowerState extends State<Openbrower> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           Center(
//             child: ElevatedButton(
//               onPressed: _launchUrl,
//               child: Text('OpenBrowser'),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   _launchUrl() async {
//     if (!await launchUrl(_url)) {
//       throw 'Could not launch $_url';
//     }
//   }
// }
