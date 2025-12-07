// To parse this JSON data, do
//
//     final properyDetailsModel = properyDetailsModelFromJson(jsonString);

import 'dart:convert';

PropertyDetailsModel propertyDetailsModelFromJson(String str) => PropertyDetailsModel.fromJson(json.decode(str));

String propertyDetailsModelToJson(PropertyDetailsModel data) => json.encode(data.toJson());

class PropertyDetailsModel {
    PropertyDetails? propertyDetails;

    PropertyDetailsModel({
        this.propertyDetails,
    });

    factory PropertyDetailsModel.fromJson(Map<String, dynamic> json) => PropertyDetailsModel(
        propertyDetails: json["propertyDetails"] == null ? null : PropertyDetails.fromJson(json["propertyDetails"]),
    );

    Map<String, dynamic> toJson() => {
        "propertyDetails": propertyDetails?.toJson(),
    };
}

class PropertyDetails {
    String? propertyId;
    String? status;
    String? location;
    String? propertyType;
    String? rentalRate;
    String? rentalDepositAmount;
    String? lateFeeAmount;
    String? propertyBuild;
    String? propertyStyle;
    String? area;
    int? beds;
    int? baths;
    String? parkingFacility;
    String? heatingAirCondition;
    String? petsAllowed;
    String? currentlyLeased;

    PropertyDetails({
        this.propertyId,
        this.status,
        this.location,
        this.propertyType,
        this.rentalRate,
        this.rentalDepositAmount,
        this.lateFeeAmount,
        this.propertyBuild,
        this.propertyStyle,
        this.area,
        this.beds,
        this.baths,
        this.parkingFacility,
        this.heatingAirCondition,
        this.petsAllowed,
        this.currentlyLeased,
    });

    factory PropertyDetails.fromJson(Map<String, dynamic> json) => PropertyDetails(
        propertyId: json["propertyId"],
        status: json["status"],
        location: json["location"],
        propertyType: json["propertyType"],
        rentalRate: json["rentalRate"],
        rentalDepositAmount: json["rentalDepositAmount"],
        lateFeeAmount: json["lateFeeAmount"],
        propertyBuild: json["propertyBuild"],
        propertyStyle: json["propertyStyle"],
        area: json["area"],
        beds: json["beds"],
        baths: json["baths"],
        parkingFacility: json["parkingFacility"],
        heatingAirCondition: json["heatingAirCondition"],
        petsAllowed: json["petsAllowed"],
        currentlyLeased: json["currentlyLeased"],
    );

    Map<String, dynamic> toJson() => {
        "propertyId": propertyId,
        "status": status,
        "location": location,
        "propertyType": propertyType,
        "rentalRate": rentalRate,
        "rentalDepositAmount": rentalDepositAmount,
        "lateFeeAmount": lateFeeAmount,
        "propertyBuild": propertyBuild,
        "propertyStyle": propertyStyle,
        "area": area,
        "beds": beds,
        "baths": baths,
        "parkingFacility": parkingFacility,
        "heatingAirCondition": heatingAirCondition,
        "petsAllowed": petsAllowed,
        "currentlyLeased": currentlyLeased,
    };
}
