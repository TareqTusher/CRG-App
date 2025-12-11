
import 'dart:convert';

ApplicationDetailsModel applicationDetailsModelFromJson(String str) => ApplicationDetailsModel.fromJson(json.decode(str));

String applicationDetailsModelToJson(ApplicationDetailsModel data) => json.encode(data.toJson());

class ApplicationDetailsModel {
    String? firstName;
    String? lastName;
    String? email;
    String? phoneNumber;
    String? socialSecurityNumber;
    String? drivingLicence;
    DateTime? dateOfBirth;
    DateTime? expectedMovingDate;
    String? propertyName;

    ApplicationDetailsModel({
        this.firstName,
        this.lastName,
        this.email,
        this.phoneNumber,
        this.socialSecurityNumber,
        this.drivingLicence,
        this.dateOfBirth,
        this.expectedMovingDate,
        this.propertyName,
    });

    factory ApplicationDetailsModel.fromJson(Map<String, dynamic> json) => ApplicationDetailsModel(
        firstName: json["firstName"],
        lastName: json["lastName"],
        email: json["email"],
        phoneNumber: json["phoneNumber"],
        socialSecurityNumber: json["socialSecurityNumber"],
        drivingLicence: json["drivingLicence"],
        dateOfBirth: json["dateOfBirth"] == null ? null : DateTime.parse(json["dateOfBirth"]),
        expectedMovingDate: json["expectedMovingDate"] == null ? null : DateTime.parse(json["expectedMovingDate"]),
        propertyName: json["propertyName"],
    );

    Map<String, dynamic> toJson() => {
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "phoneNumber": phoneNumber,
        "socialSecurityNumber": socialSecurityNumber,
        "drivingLicence": drivingLicence,
        "dateOfBirth": "${dateOfBirth!.year.toString().padLeft(4, '0')}-${dateOfBirth!.month.toString().padLeft(2, '0')}-${dateOfBirth!.day.toString().padLeft(2, '0')}",
        "expectedMovingDate": "${expectedMovingDate!.year.toString().padLeft(4, '0')}-${expectedMovingDate!.month.toString().padLeft(2, '0')}-${expectedMovingDate!.day.toString().padLeft(2, '0')}",
        "propertyName": propertyName,
    };
}
