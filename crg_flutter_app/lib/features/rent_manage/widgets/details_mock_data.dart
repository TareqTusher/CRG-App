import 'package:crg_flutter_app/model/rent_manage/details_model.dart';

const detailsMockData = {
  "propertyId": 1,
  "status": "Available",
  "location": "Uttara Sector 7",
  "propertyType": "single family",
  "rentalRate": 9000,
  "rentalDepositAmount": 9000,
  "lateFeeAmount": 1000,
  "propertyBuild": 2018,
  "propertyStyle": "flat",
  "area": "25sq ft",
  "beds": 4,
  "baths": 4,
  "parkingFacility": true,
  "heatingAirCondition": true,
  "petsAllowed": true,
  "currentlyLeased": false,
};
class DetailsData {
  Future<DetailsModel> fetchData() async {
    return DetailsModel.fromJson(detailsMockData);
  }
}
