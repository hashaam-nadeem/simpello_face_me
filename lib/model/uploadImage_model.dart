import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';


class uploadImage {
  String id = UniqueKey().toString();
  String? boundingBox;
  double? headEulerAngleY;
  double? headEulerAngleZ;
  double? leftEyeOpenProbability;
  double? rightEyeOpenProbability;
  double? smilingProbability;
  int? trackingId;

  uploadImage(
      this.boundingBox,
      this.headEulerAngleZ,
      this.trackingId,
      this.smilingProbability,
      this.rightEyeOpenProbability,
      this.leftEyeOpenProbability,
      this.headEulerAngleY);

  uploadImage.fromDocumentSnapshot(DocumentSnapshot jsonMap) {
    try {
      id = jsonMap.id;
      boundingBox = jsonMap.get('boundingBox') !=  null ? jsonMap.get('boundingBox') : '';
      headEulerAngleY = jsonMap.get('headEulerAngleY') !=  null ? jsonMap.get('headEulerAngleY') : 0.0;
      headEulerAngleZ = jsonMap.get('headEulerAngleZ') !=  null ? jsonMap.get('headEulerAngleZ') : 0.0;
      leftEyeOpenProbability = jsonMap.get('leftEyeOpenProbability') !=  null ? jsonMap.get('leftEyeOpenProbability') : 0.0;
      rightEyeOpenProbability = jsonMap.get('rightEyeOpenProbability') !=  null ? jsonMap.get('rightEyeOpenProbability') : 0.0;
      smilingProbability = jsonMap.get('smilingProbability') !=  null ? jsonMap.get('smilingProbability') : 0.0;
      trackingId = jsonMap.get('trackingId') !=  null ? jsonMap.get('trackingId') : 0;
    } catch (e) {
      print(e);
    }
  }

  Map<String, dynamic> toJson() {
    var map = new Map<String, dynamic>();
    map["id"] = id;
    map["boundingBox"] = boundingBox.toString();
    map["headEulerAngleY"] = headEulerAngleY;
    map["headEulerAngleZ"] = headEulerAngleZ;
    map["leftEyeOpenProbability"] = leftEyeOpenProbability;
    map["rightEyeOpenProbability"] = rightEyeOpenProbability;
    map["smilingProbability"] = smilingProbability;
    if (trackingId != null) {
      map["trackingId"] = trackingId;
    }

    return map;
  }


}
