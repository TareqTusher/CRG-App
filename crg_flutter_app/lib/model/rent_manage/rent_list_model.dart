
import 'dart:convert';

List<RentListModel> rentListModelFromJson(String str) => List<RentListModel>.from(json.decode(str).map((x) => RentListModel.fromJson(x)));

String rentListModelToJson(List<RentListModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class RentListModel {
    int? id;
    String? propertyName;
    String? date;
    String? status;
    String? propertyImage;

    RentListModel({
        this.id,
        this.propertyName,
        this.date,
        this.status,
        this.propertyImage,
    });

    factory RentListModel.fromJson(Map<String, dynamic> json) => RentListModel(
        id: json["id"],
        propertyName: json["propertyName"],
        date: json["date"],
        status: json["status"],
        propertyImage: json["propertyImage"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "propertyName": propertyName,
        "date": date,
        "status": status,
        "propertyImage": propertyImage,
    };
}