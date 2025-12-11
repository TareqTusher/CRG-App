

import 'dart:convert';

List<PropertyManageModel> propertyManageModelFromJson(String str) => List<PropertyManageModel>.from(json.decode(str).map((x) => PropertyManageModel.fromJson(x)));

String propertyManageModelToJson(List<PropertyManageModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class PropertyManageModel {
    int? id;
    String? name;
    String? address;
    String? status;
    String? image;

    PropertyManageModel({
        this.id,
        this.name,
        this.address,
        this.status,
        this.image,
    });

    factory PropertyManageModel.fromJson(Map<String, dynamic> json) => PropertyManageModel(
        id: json["id"],
        name: json["name"],
        address: json["address"],
        status: json["status"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "address": address,
        "status": status,
        "image": image,
    };
}
