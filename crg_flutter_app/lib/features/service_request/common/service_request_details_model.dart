import 'dart:convert';

ServiceRequestDetailsModel serviceRequestDetailsModelFromJson(String str) => ServiceRequestDetailsModel.fromJson(json.decode(str));

String serviceRequestDetailsModelToJson(ServiceRequestDetailsModel data) => json.encode(data.toJson());

class ServiceRequestDetailsModel {
    String? userName;
    String? propertyName;
    String? creatingTime;
    String? updatingTime;
    int? leasedId;
    String? active;
    String? status;
    int? cost;
    String? userPay;

    ServiceRequestDetailsModel({
        this.userName,
        this.propertyName,
        this.creatingTime,
        this.updatingTime,
        this.leasedId,
        this.active,
        this.status,
        this.cost,
        this.userPay,
    });

    factory ServiceRequestDetailsModel.fromJson(Map<String, dynamic> json) => ServiceRequestDetailsModel(
        userName: json["userName"],
        propertyName: json["propertyName"],
        creatingTime: json["creatingTime"],
        updatingTime: json["updatingTime"],
        leasedId: json["leasedId"],
        active: json["active"],
        status: json["status"],
        cost: json["cost"],
        userPay: json["userPay"],
    );

    Map<String, dynamic> toJson() => {
        "userName": userName,
        "propertyName": propertyName,
        "creatingTime": creatingTime,
        "updatingTime": updatingTime,
        "leasedId": leasedId,
        "active": active,
        "status": status,
        "cost": cost,
        "userPay": userPay,
    };
}