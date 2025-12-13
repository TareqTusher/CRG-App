// To parse this JSON data, do
//
//     final leasedDetailsModel = leasedDetailsModelFromJson(jsonString);

import 'dart:convert';

LeasedDetailsModel leasedDetailsModelFromJson(String str) => LeasedDetailsModel.fromJson(json.decode(str));

String leasedDetailsModelToJson(LeasedDetailsModel data) => json.encode(data.toJson());

class LeasedDetailsModel {
    ApplicationDetails applicationDetails;
    LeaseAgreementInfo leaseAgreementInfo;

    LeasedDetailsModel({
        required this.applicationDetails,
        required this.leaseAgreementInfo,
    });

    factory LeasedDetailsModel.fromJson(Map<String, dynamic> json) => LeasedDetailsModel(
        applicationDetails: ApplicationDetails.fromJson(json["application_details"]),
        leaseAgreementInfo: LeaseAgreementInfo.fromJson(json["lease_agreement_info"]),
    );

    Map<String, dynamic> toJson() => {
        "application_details": applicationDetails.toJson(),
        "lease_agreement_info": leaseAgreementInfo.toJson(),
    };
}

class ApplicationDetails {
    String firstName;
    String lastName;
    String email;
    String phoneNumber;
    String socialSecurityNumber;
    String drivingLicence;
    DateTime dateOfBirth;
    DateTime expectedMovingDate;
    String propertyName;

    ApplicationDetails({
        required this.firstName,
        required this.lastName,
        required this.email,
        required this.phoneNumber,
        required this.socialSecurityNumber,
        required this.drivingLicence,
        required this.dateOfBirth,
        required this.expectedMovingDate,
        required this.propertyName,
    });

    factory ApplicationDetails.fromJson(Map<String, dynamic> json) => ApplicationDetails(
        firstName: json["first_name"],
        lastName: json["last_name"],
        email: json["email"],
        phoneNumber: json["phone_number"],
        socialSecurityNumber: json["social_security_number"],
        drivingLicence: json["driving_licence"],
        dateOfBirth: DateTime.parse(json["date_of_birth"]),
        expectedMovingDate: DateTime.parse(json["expected_moving_date"]),
        propertyName: json["property_name"],
    );

    Map<String, dynamic> toJson() => {
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "phone_number": phoneNumber,
        "social_security_number": socialSecurityNumber,
        "driving_licence": drivingLicence,
        "date_of_birth": "${dateOfBirth.year.toString().padLeft(4, '0')}-${dateOfBirth.month.toString().padLeft(2, '0')}-${dateOfBirth.day.toString().padLeft(2, '0')}",
        "expected_moving_date": "${expectedMovingDate.year.toString().padLeft(4, '0')}-${expectedMovingDate.month.toString().padLeft(2, '0')}-${expectedMovingDate.day.toString().padLeft(2, '0')}",
        "property_name": propertyName,
    };
}

class LeaseAgreementInfo {
    String userName;
    String propertyName;
    String creatingTime;
    String updatingTime;
    String applicationId;
    String active;
    DateTime rentFrom;
    DateTime rentTo;
    String paymentDeadline;
    int rentAmount;
    int depositAmount;
    int lateFeeAmount;

    LeaseAgreementInfo({
        required this.userName,
        required this.propertyName,
        required this.creatingTime,
        required this.updatingTime,
        required this.applicationId,
        required this.active,
        required this.rentFrom,
        required this.rentTo,
        required this.paymentDeadline,
        required this.rentAmount,
        required this.depositAmount,
        required this.lateFeeAmount,
    });

    factory LeaseAgreementInfo.fromJson(Map<String, dynamic> json) => LeaseAgreementInfo(
        userName: json["user_name"],
        propertyName: json["property_name"],
        creatingTime: json["creating_time"],
        updatingTime: json["updating_time"],
        applicationId: json["application_id"],
        active: json["active"],
        rentFrom: DateTime.parse(json["rent_from"]),
        rentTo: DateTime.parse(json["rent_to"]),
        paymentDeadline: json["payment_deadline"],
        rentAmount: json["rent_amount"],
        depositAmount: json["deposit_amount"],
        lateFeeAmount: json["late_fee_amount"],
    );

    Map<String, dynamic> toJson() => {
        "user_name": userName,
        "property_name": propertyName,
        "creating_time": creatingTime,
        "updating_time": updatingTime,
        "application_id": applicationId,
        "active": active,
        "rent_from": "${rentFrom.year.toString().padLeft(4, '0')}-${rentFrom.month.toString().padLeft(2, '0')}-${rentFrom.day.toString().padLeft(2, '0')}",
        "rent_to": "${rentTo.year.toString().padLeft(4, '0')}-${rentTo.month.toString().padLeft(2, '0')}-${rentTo.day.toString().padLeft(2, '0')}",
        "payment_deadline": paymentDeadline,
        "rent_amount": rentAmount,
        "deposit_amount": depositAmount,
        "late_fee_amount": lateFeeAmount,
    };
}
