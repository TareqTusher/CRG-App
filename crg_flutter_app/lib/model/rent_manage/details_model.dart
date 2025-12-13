import 'dart:convert';

DetailsModel detailsModelFromJson(String str) => DetailsModel.fromJson(json.decode(str));

String detailsModelToJson(DetailsModel data) => json.encode(data.toJson());

class DetailsModel {
    int? propertyId;
    String? status;
    String? location;
    String? propertyType;
    int? rentalRate;
    int? rentalDepositAmount;
    int? lateFeeAmount;
    int? propertyBuild;
    String? propertyStyle;
    String? area;
    int? beds;
    int? baths;
    bool? parkingFacility;
    bool? heatingAirCondition;
    bool? petsAllowed;
    bool? currentlyLeased;

    DetailsModel({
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

    factory DetailsModel.fromJson(Map<String, dynamic> json) => DetailsModel(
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
