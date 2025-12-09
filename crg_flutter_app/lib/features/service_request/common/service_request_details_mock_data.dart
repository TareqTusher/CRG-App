import 'package:crg_flutter_app/features/service_request/common/service_request_details_model.dart';

const serviceDetailsMockData = {
  "userName": "Shohag Noor",
  "propertyName": "Test hoMe 2",
  "creatingTime": "06:14 | 13/07/2021",
  "updatingTime": "06:14 | 13/07/2021",
  "leasedId": 4,
  "active": "Not Active",
  "status": "Partially Paid",
  "cost": 12000,
  "userPay": "yes",
};

class ServiceDetailsClass {
  Future<ServiceRequestDetailsModel> fetchData() async {
    return ServiceRequestDetailsModel.fromJson(serviceDetailsMockData);
  }
}
