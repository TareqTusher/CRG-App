import 'package:crg_flutter_app/lease_manage/screens/add_leased_agreement.dart';
import 'package:crg_flutter_app/lease_manage/screens/edit_service_details.dart';
import 'package:crg_flutter_app/lease_manage/screens/leased_details.dart';
import 'package:crg_flutter_app/lease_manage/screens/service_request_details.dart';
import 'package:crg_flutter_app/notification/screens/create_notification.dart';
import 'package:crg_flutter_app/application_manage/screens/applicant_details.dart';
import 'package:crg_flutter_app/common/common_imports.dart';
import 'package:crg_flutter_app/main_screen/main_screen.dart';
import 'package:crg_flutter_app/notification/screens/notification_details.dart';
import 'package:crg_flutter_app/rent/screen/add_rent.dart';
import 'package:crg_flutter_app/rent/screen/edit_rent_details.dart';
import 'package:crg_flutter_app/rent/screen/rent_details.dart';
import 'package:crg_flutter_app/home/screen/login_page_design.dart';
import 'package:crg_flutter_app/lease_manage/screens/service_request_list.dart';

const String krMainScreen = '/main-screen';

//* rent pages routes
const String krRentDetails = '/rent-details';
const String krEditRentDetails = '/edit-rent-details';
const String krAddRent = '/add-rent';
//*info:: lease management route
const String krAddLeasedAgreement = '/add-leased-agreement';
const String krLeasedAgreementDetails = '/leased-agreement-details';
const String krServiceRequestList = '/service-request-list';
const String krServiceRequestDetails = '/service-request-details';
const String krEditServiceDetails = '/edit-service-details';
const String krNotificationDetails = '/notification-details';
const String krCreateNewNotification = '/create-new-notification';

//* application manage pages routes
const String krApplicationDetails = '/application-details';
const String krLogin = '/login';

List<GetPage<dynamic>>? routes = [
  GetPage(name: krMainScreen, page: () => MainScreen(), transition: Transition.noTransition),

//* rent pages routes
  GetPage(name: krRentDetails, page: () => RentDetails(), transition: Transition.noTransition),
  GetPage(name: krEditRentDetails, page: () => EditRentDetails(), transition: Transition.noTransition),
  GetPage(name: krAddRent, page: () => AddRent(), transition: Transition.noTransition),
//*info:: lease management route
  GetPage(name: krAddLeasedAgreement, page: () => AddLeasedAgreement(), transition: Transition.noTransition),
  GetPage(name: krLeasedAgreementDetails, page: () => LeasedAgreementDetails(), transition: Transition.noTransition),
  GetPage(name: krServiceRequestList, page: () => ServiceRequestList(), transition: Transition.noTransition),
  GetPage(name: krServiceRequestDetails, page: () => ServiceRequestDetails(), transition: Transition.noTransition),
  GetPage(name: krEditServiceDetails, page: () => EditServiceDetails(), transition: Transition.noTransition),
  GetPage(name: krNotificationDetails, page: () => NotificationDetails(), transition: Transition.noTransition),
  GetPage(name: krCreateNewNotification, page: () => CreateNewNotification(), transition: Transition.noTransition),

//* application manage pages routes
  GetPage(name: krApplicationDetails, page: () => ApplicantDetails(), transition: Transition.noTransition),
  GetPage(name: krLogin, page: () => Login(), transition: Transition.noTransition),
];
