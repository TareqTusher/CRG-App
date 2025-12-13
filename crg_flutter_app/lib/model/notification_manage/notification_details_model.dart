import 'dart:convert';

NotificationDetailsModel notificationDetailsModelFromJson(String str) => NotificationDetailsModel.fromJson(json.decode(str));

String notificationDetailsModelToJson(NotificationDetailsModel data) => json.encode(data.toJson());

class NotificationDetailsModel {
    int? leasedId;
    int? propertyId;
    String? creatingDate;
    String? creatingTime;
    String? userName;
    String? active;
    String? status;

    NotificationDetailsModel({
        this.leasedId,
        this.propertyId,
        this.creatingDate,
        this.creatingTime,
        this.userName,
        this.active,
        this.status,
    });

    factory NotificationDetailsModel.fromJson(Map<String, dynamic> json) => NotificationDetailsModel(
        leasedId: json["leasedId"],
        propertyId: json["propertyId"],
        creatingDate: json["creatingDate"],
        creatingTime: json["creatingTime"],
        userName: json["userName"],
        active: json["active"],
        status: json["status"],
    );

    Map<String, dynamic> toJson() => {
        "leasedId": leasedId,
        "propertyId": propertyId,
        "creatingDate": creatingDate,
        "creatingTime": creatingTime,
        "userName": userName,
        "active": active,
        "status": status,
    };
}
