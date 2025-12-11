import 'dart:convert';

import 'package:flutter/material.dart';

List<ApplicationManageModel> applicationManageModelFromJson(String str) =>
    List<ApplicationManageModel>.from(json.decode(str).map((x) => ApplicationManageModel.fromJson(x)));

String applicationManageModelToJson(List<ApplicationManageModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ApplicationManageModel {
  int? id;
  String? userName;
  String? propertyName;
  String? userImage;
  IconData? icons;

  ApplicationManageModel({this.id, this.userName, this.propertyName, this.userImage,this.icons});

  factory ApplicationManageModel.fromJson(Map<String, dynamic> json) =>
      ApplicationManageModel(id: json["id"], userName: json["userName"], propertyName: json["propertyName"],icons: json["icons"], userImage: json["userImage"]);

  Map<String, dynamic> toJson() => {"id": id, "userName": userName, "propertyName": propertyName, "userImage": userImage,"icons":icons};
}
