import 'package:crg_flutter_app/model/application_manage/application_details_model.dart';

const applicationDetailsMockData = {
  "firstName": "shohag",
  "lastName": "jalal",
  "email": "sshohagjalal@gmail.com",
  "phoneNumber": "01993144278",
  "socialSecurityNumber": "7838838",
  "drivingLicence": "898987897",
  "dateOfBirth": "1933-03-03",
  "expectedMovingDate": "2022-08-01",
  "propertyName": "Test Home 1",
};
class ApplicationDetailsData {
  Future<ApplicationDetailsModel> fetchMockUser() async {
    return ApplicationDetailsModel.fromJson(applicationDetailsMockData);
  }
}