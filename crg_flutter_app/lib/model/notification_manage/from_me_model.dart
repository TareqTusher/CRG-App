import 'dart:convert';

List<FromMeDetailsModel> fromMeDetailsModelFromJson(String str) => List<FromMeDetailsModel>.from(json.decode(str).map((x) => FromMeDetailsModel.fromJson(x)));

String fromMeDetailsModelToJson(List<FromMeDetailsModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class FromMeDetailsModel {
    int id;
    String receiverName;
    String receiverImage;
    String subject;
    String propertyName;
    bool isRead;
    DateTime timestamp;

    FromMeDetailsModel({
        required this.id,
        required this.receiverName,
        required this.receiverImage,
        required this.subject,
        required this.propertyName,
        required this.isRead,
        required this.timestamp,
    });

    factory FromMeDetailsModel.fromJson(Map<String, dynamic> json) => FromMeDetailsModel(
        id: json["id"],
        receiverName: json["receiverName"],
        receiverImage: json["receiverImage"],
        subject: json["subject"],
        propertyName: json["propertyName"],
        isRead: json["isRead"],
        timestamp: DateTime.parse(json["timestamp"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "receiverName": receiverName,
        "receiverImage": receiverImage,
        "subject": subject,
        "propertyName": propertyName,
        "isRead": isRead,
        "timestamp": timestamp.toIso8601String(),
    };
}
