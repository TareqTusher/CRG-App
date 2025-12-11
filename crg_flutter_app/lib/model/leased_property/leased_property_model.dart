
import 'dart:convert';

List<LeasedPropertyModel> leasedPropertyModelFromJson(String str) => List<LeasedPropertyModel>.from(json.decode(str).map((x) => LeasedPropertyModel.fromJson(x)));

String leasedPropertyModelToJson(List<LeasedPropertyModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class LeasedPropertyModel {
    int? id;
    String? propertyName;
    String? tenantName;
    String? propertyImage;

    LeasedPropertyModel({
        this.id,
        this.propertyName,
        this.tenantName,
        this.propertyImage,
    });

    factory LeasedPropertyModel.fromJson(Map<String, dynamic> json) => LeasedPropertyModel(
        id: json["id"],
        propertyName: json["propertyName"],
        tenantName: json["tenantName"],
        propertyImage: json["propertyImage"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "propertyName": propertyName,
        "tenantName": tenantName,
        "propertyImage": propertyImage,
    };
}
