import 'dart:convert';

PersonalInformationModel personalInformationModelFromJson(String str) => PersonalInformationModel.fromJson(json.decode(str));

String personalInformationModelToJson(PersonalInformationModel data) => json.encode(data.toJson());

class PersonalInformationModel {
    CurrentResidence? currentResidence;
    CurrentEmploymentInformation? currentEmploymentInformation;
    PreviousEmploymentInformation? previousEmploymentInformation;
    EmergencyContact? emergencyContact;

    PersonalInformationModel({
        this.currentResidence,
        this.currentEmploymentInformation,
        this.previousEmploymentInformation,
        this.emergencyContact,
    });

    factory PersonalInformationModel.fromJson(Map<String, dynamic> json) => PersonalInformationModel(
        currentResidence: json["current_residence"] == null ? null : CurrentResidence.fromJson(json["current_residence"]),
        currentEmploymentInformation: json["current_employment_information"] == null ? null : CurrentEmploymentInformation.fromJson(json["current_employment_information"]),
        previousEmploymentInformation: json["previous_employment_information"] == null ? null : PreviousEmploymentInformation.fromJson(json["previous_employment_information"]),
        emergencyContact: json["emergency_contact"] == null ? null : EmergencyContact.fromJson(json["emergency_contact"]),
    );

    Map<String, dynamic> toJson() => {
        "current_residence": currentResidence?.toJson(),
        "current_employment_information": currentEmploymentInformation?.toJson(),
        "previous_employment_information": previousEmploymentInformation?.toJson(),
        "emergency_contact": emergencyContact?.toJson(),
    };
}

class CurrentEmploymentInformation {
    String? currentEmployer;
    String? position;
    String? telephone;
    String? supervisorName;
    int? salaryPerMonth;
    DateTime? dateOfHire;

    CurrentEmploymentInformation({
        this.currentEmployer,
        this.position,
        this.telephone,
        this.supervisorName,
        this.salaryPerMonth,
        this.dateOfHire,
    });

    factory CurrentEmploymentInformation.fromJson(Map<String, dynamic> json) => CurrentEmploymentInformation(
        currentEmployer: json["current_employer"],
        position: json["position"],
        telephone: json["telephone"],
        supervisorName: json["supervisor_name"],
        salaryPerMonth: json["salary_per_month"],
        dateOfHire: json["date_of_hire"] == null ? null : DateTime.parse(json["date_of_hire"]),
    );

    Map<String, dynamic> toJson() => {
        "current_employer": currentEmployer,
        "position": position,
        "telephone": telephone,
        "supervisor_name": supervisorName,
        "salary_per_month": salaryPerMonth,
        "date_of_hire": "${dateOfHire!.year.toString().padLeft(4, '0')}-${dateOfHire!.month.toString().padLeft(2, '0')}-${dateOfHire!.day.toString().padLeft(2, '0')}",
    };
}

class CurrentResidence {
    String? streetAddress;
    String? city;
    String? state;
    String? zipCode;
    String? landlord;
    String? landlordPhoneNumber;
    String? landlordCity;
    String? landlordState;
    String? landlordZipCode;
    String? reasonForVacating;
    String? haveYouGiveLegalNoticeToVacate;
    String? statusOfCurrentResidence;
    DateTime? moveInDate;
    DateTime? moveOutDate;
    int? monthlyRent;

    CurrentResidence({
        this.streetAddress,
        this.city,
        this.state,
        this.zipCode,
        this.landlord,
        this.landlordPhoneNumber,
        this.landlordCity,
        this.landlordState,
        this.landlordZipCode,
        this.reasonForVacating,
        this.haveYouGiveLegalNoticeToVacate,
        this.statusOfCurrentResidence,
        this.moveInDate,
        this.moveOutDate,
        this.monthlyRent,
    });

    factory CurrentResidence.fromJson(Map<String, dynamic> json) => CurrentResidence(
        streetAddress: json["street_address"],
        city: json["city"],
        state: json["state"],
        zipCode: json["zip_code"],
        landlord: json["landlord"],
        landlordPhoneNumber: json["landlord_phone_number"],
        landlordCity: json["landlord_city"],
        landlordState: json["landlord_state"],
        landlordZipCode: json["landlord_zip_code"],
        reasonForVacating: json["reason_for_vacating"],
        haveYouGiveLegalNoticeToVacate: json["have_you_give_legal_notice_to_vacate"],
        statusOfCurrentResidence: json["status_of_current_residence"],
        moveInDate: json["move_in_date"] == null ? null : DateTime.parse(json["move_in_date"]),
        moveOutDate: json["move_out_date"] == null ? null : DateTime.parse(json["move_out_date"]),
        monthlyRent: json["monthly_rent"],
    );

    Map<String, dynamic> toJson() => {
        "street_address": streetAddress,
        "city": city,
        "state": state,
        "zip_code": zipCode,
        "landlord": landlord,
        "landlord_phone_number": landlordPhoneNumber,
        "landlord_city": landlordCity,
        "landlord_state": landlordState,
        "landlord_zip_code": landlordZipCode,
        "reason_for_vacating": reasonForVacating,
        "have_you_give_legal_notice_to_vacate": haveYouGiveLegalNoticeToVacate,
        "status_of_current_residence": statusOfCurrentResidence,
        "move_in_date": "${moveInDate!.year.toString().padLeft(4, '0')}-${moveInDate!.month.toString().padLeft(2, '0')}-${moveInDate!.day.toString().padLeft(2, '0')}",
        "move_out_date": "${moveOutDate!.year.toString().padLeft(4, '0')}-${moveOutDate!.month.toString().padLeft(2, '0')}-${moveOutDate!.day.toString().padLeft(2, '0')}",
        "monthly_rent": monthlyRent,
    };
}

class EmergencyContact {
    String? name;
    String? relation;
    String? address;
    String? phoneNumber;

    EmergencyContact({
        this.name,
        this.relation,
        this.address,
        this.phoneNumber,
    });

    factory EmergencyContact.fromJson(Map<String, dynamic> json) => EmergencyContact(
        name: json["name"],
        relation: json["relation"],
        address: json["address"],
        phoneNumber: json["phone_number"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "relation": relation,
        "address": address,
        "phone_number": phoneNumber,
    };
}

class PreviousEmploymentInformation {
    String? previousEmployer;
    String? position;
    String? telephone;
    String? supervisorName;
    int? salaryPerMonth;
    DateTime? startingDate;
    DateTime? endingDate;

    PreviousEmploymentInformation({
        this.previousEmployer,
        this.position,
        this.telephone,
        this.supervisorName,
        this.salaryPerMonth,
        this.startingDate,
        this.endingDate,
    });

    factory PreviousEmploymentInformation.fromJson(Map<String, dynamic> json) => PreviousEmploymentInformation(
        previousEmployer: json["previous_employer"],
        position: json["position"],
        telephone: json["telephone"],
        supervisorName: json["supervisor_name"],
        salaryPerMonth: json["salary_per_month"],
        startingDate: json["starting_date"] == null ? null : DateTime.parse(json["starting_date"]),
        endingDate: json["ending_date"] == null ? null : DateTime.parse(json["ending_date"]),
    );

    Map<String, dynamic> toJson() => {
        "previous_employer": previousEmployer,
        "position": position,
        "telephone": telephone,
        "supervisor_name": supervisorName,
        "salary_per_month": salaryPerMonth,
        "starting_date": "${startingDate!.year.toString().padLeft(4, '0')}-${startingDate!.month.toString().padLeft(2, '0')}-${startingDate!.day.toString().padLeft(2, '0')}",
        "ending_date": "${endingDate!.year.toString().padLeft(4, '0')}-${endingDate!.month.toString().padLeft(2, '0')}-${endingDate!.day.toString().padLeft(2, '0')}",
    };
}
