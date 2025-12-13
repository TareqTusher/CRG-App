import 'dart:convert';

List<NotificationManageModel> notificationManageModelFromJson(String str) => List<NotificationManageModel>.from(json.decode(str).map((x) => NotificationManageModel.fromJson(x)));

String notificationManageModelToJson(List<NotificationManageModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class NotificationManageModel {
    int? id;
    String? issue;
    String? propertyName;
    String? userImage;
    bool? hasNotification;

    NotificationManageModel({
        this.id,
        this.issue,
        this.propertyName,
        this.userImage,
        this.hasNotification,
    });

    factory NotificationManageModel.fromJson(Map<String, dynamic> json) => NotificationManageModel(
        id: json["id"],
        issue: json["issue"],
        propertyName: json["propertyName"],
        userImage: json["userImage"],
        hasNotification: json["hasNotification"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "issue": issue,
        "propertyName": propertyName,
        "userImage": userImage,
        "hasNotification": hasNotification,
    };
}
