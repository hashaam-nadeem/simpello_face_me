//@dart=2.9
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class User {
  // singleton
  static final User _singleton = User._internal();
  factory User() => _singleton;
  User._internal();
  static User get userData => _singleton;

  String mobile;
  var mobileVerify;
  var appChecks;
  String token;
  var faces;
}
