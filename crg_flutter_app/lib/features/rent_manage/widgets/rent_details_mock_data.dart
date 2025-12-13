import 'package:crg_flutter_app/model/rent_manage/rent_details_model.dart';

const rentDetailsMockData = {
  "userName": "Hasnain Nisann",
  "leasedId": 4,
  "totalAmount": 12000,
  "totalPaid": 12000,
  "dueAmount": 12000,
  "late": "No",
  "status": "Partially Paid",
  "paymentConsideration": "No",
  "paymentDate": "2021-07-08",
  "paymentMonth": "July",
  "paymentFor": "Rent Payment",
  "creatingTime": "06:14 | 13/07/2021",
  "updatingTime": "06:14 | 13/07/2021",
  
  
};

class RentDetailsData {
  Future<RentDetailsModel> fetchData() async {
    return RentDetailsModel.fromJson(rentDetailsMockData);
  }
}
