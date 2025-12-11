import 'package:crg_flutter_app/model/property_manage/property_details_model.dart';

const propertiesDetailsData = 
  {
    "propertyId": 1,
    "status": "Available",
    "location": "Uttara Sector 7",
    "propertyType": "single family",
    "rentalRate": 10000,
    "rentalDepositAmount": 10000,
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


class DataClass {
  Future<PropertyDetails> fetchMockUser() async {
    return PropertyDetails.fromJson(propertiesDetailsData );
  }
}