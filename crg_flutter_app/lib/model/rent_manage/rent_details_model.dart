import 'dart:convert';

RentDetailsModel rentDetailsModelFromJson(String str) => RentDetailsModel.fromJson(json.decode(str));

String rentDetailsModelToJson(RentDetailsModel data) => json.encode(data.toJson());

class RentDetailsModel {
    String? userName;
    int? leasedId;
    int? totalAmount;
    int? totalPaid;
    int? dueAmount;
    String? late;
    String? status;
    String? paymentConsideration;
    DateTime? paymentDate;
    String? paymentMonth;
    String? paymentFor;
    String? creatingTime;
    String? updatingTime;

    RentDetailsModel({
        this.userName,
        this.leasedId,
        this.totalAmount,
        this.totalPaid,
        this.dueAmount,
        this.late,
        this.status,
        this.paymentConsideration,
        this.paymentDate,
        this.paymentMonth,
        this.paymentFor,
        this.creatingTime,
        this.updatingTime,
    });

    factory RentDetailsModel.fromJson(Map<String, dynamic> json) => RentDetailsModel(
        userName: json["userName"],
        leasedId: json["leasedId"],
        totalAmount: json["totalAmount"],
        totalPaid: json["totalPaid"],
        dueAmount: json["dueAmount"],
        late: json["late"],
        status: json["status"],
        paymentConsideration: json["paymentConsideration"],
        paymentDate: json["paymentDate"] == null ? null : DateTime.parse(json["paymentDate"]),
        paymentMonth: json["paymentMonth"],
        paymentFor: json["paymentFor"],
        creatingTime: json["creatingTime"],
        updatingTime: json["updatingTime"],
    );

    Map<String, dynamic> toJson() => {
        "userName": userName,
        "leasedId": leasedId,
        "totalAmount": totalAmount,
        "totalPaid": totalPaid,
        "dueAmount": dueAmount,
        "late": late,
        "status": status,
        "paymentConsideration": paymentConsideration,
        "paymentDate": "${paymentDate!.year.toString().padLeft(4, '0')}-${paymentDate!.month.toString().padLeft(2, '0')}-${paymentDate!.day.toString().padLeft(2, '0')}",
        "paymentMonth": paymentMonth,
        "paymentFor": paymentFor,
        "creatingTime": creatingTime,
        "updatingTime": updatingTime,
    };
}