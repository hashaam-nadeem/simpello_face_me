//@dart=2.9
import 'dart:io';

import 'package:flutter/material.dart';

class ConstValueNotifier extends ChangeNotifier {
  static var token = "";
  static var userId = "";
  static ValueNotifier<File> idCardimage = ValueNotifier<File>(null);
  void setIdImage(context, image) {
    // address = value;
    idCardimage.value = image;
    notifyListeners();
  }
}

final profileNotifier = ConstValueNotifier();
