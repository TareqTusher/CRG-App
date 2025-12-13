import 'package:crg_flutter_app/model/leased_property/leased_property_details_model.dart';

const leasedDetailsMockData={

  "application_details": {
    "first_name": "shohag",
    "last_name": "jalal",
    "email": "sshohagjalal@gmail.com",
    "phone_number": "01993144278",
    "social_security_number": "7838838",
    "driving_licence": "898987897",
    "date_of_birth": "1933-03-03",
    "expected_moving_date": "2022-08-01",
    "property_name": "Test Home 1"
  },
  "lease_agreement_info": {
    "user_name": "Hasnain Nisann",
    "property_name": "Test Home 2",
    "creating_time": "13:43 | 04/03/2021",
    "updating_time": "15:53 | 12/07/2021",
    "application_id": "No application",
    "active": "Active",
    "rent_from": "2021-03-01",
    "rent_to": "2022-03-01",
    "payment_deadline": "Within first 10 days of every month",
    "rent_amount": 12000,
    "deposit_amount": 10000,
    "late_fee_amount": 1000
  }

};

class LeasedDetailsData{
  Future<LeasedDetailsModel> fetchdata() async{
    return LeasedDetailsModel.fromJson(leasedDetailsMockData);
  }
} 