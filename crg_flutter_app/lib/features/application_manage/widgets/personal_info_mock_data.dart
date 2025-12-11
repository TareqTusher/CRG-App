import 'package:crg_flutter_app/model/application_manage/perosonal_information_model.dart';

const personalInfoMockData = {
  "current_residence": {
    "street_address": "dhaka",
    "city": "Dhaka",
    "state": "Select Location",
    "zip_code": "1213",
    "landlord": "https://genieInfotech.tech",
    "landlord_phone_number": "01993144278",
    "landlord_city": "dhaka",
    "landlord_state": "dhaka",
    "landlord_zip_code": "2016",
    "reason_for_vacating": "2",
    "have_you_give_legal_notice_to_vacate": "Yes",
    "status_of_current_residence": "Rent",
    "move_in_date": "2022-08-01",
    "move_out_date": "2022-12-30",
    "monthly_rent": 500,
  },
  "current_employment_information": {
    "current_employer": "genie infotech",
    "position": "ajol",
    "telephone": "099888888",
    "supervisor_name": "dlfwajltj",
    "salary_per_month": 5000,
    "date_of_hire": "2022-03-01",
  },
  "previous_employment_information": {
    "previous_employer": "genie infotech",
    "position": "ajol",
    "telephone": "099888898",
    "supervisor_name": "dlfwajltj",
    "salary_per_month": 5000,
    "starting_date": "2022-03-01",
    "ending_date": "2022-03-01",
  },
  "emergency_contact": {"name": "Raxa", "relation": "Brother", "address": "Dhaka, https://genieinfo.tech", "phone_number": "090908080808"},
};

class PersonalInformationData {
  Future<PersonalInformationModel> fetchMockUser() async {
    return PersonalInformationModel.fromJson(personalInfoMockData);
  }
}
