import 'package:crg_flutter_app/notification/screens/create_notification.dart';
import 'package:crg_flutter_app/application_manage/screens/applicant_details.dart';
import 'package:crg_flutter_app/common/common_imports.dart';
import 'package:crg_flutter_app/main_screen/main_screen.dart';
import 'package:crg_flutter_app/rent/screen/add_rent.dart';
import 'package:crg_flutter_app/rent/screen/edit_rent_details.dart';
import 'package:crg_flutter_app/rent/screen/rent_details.dart';
import 'package:crg_flutter_app/notification/screens/notification_details.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

const String krMainScreen = '/main-screen';

//* rent pages routes
const String krRentDetails = '/rent-details';
const String krEditRentDetails = '/edit-rent-details';
const String krAddRent = '/add-rent';
const String krNotificationDetails = '/notification-details';
const String krCreateNewNotification = '/create-new-notification';

//* application manage pages routes
const String krApplicationDetails = '/application-details';

List<GetPage<dynamic>>? routes = [
  GetPage(name: krMainScreen, page: () => MainScreen(), transition: Transition.noTransition),

//* rent pages routes
  GetPage(name: krRentDetails, page: () => RentDetails(), transition: Transition.noTransition),
  GetPage(name: krEditRentDetails, page: () => EditRentDetails(), transition: Transition.noTransition),
  GetPage(name: krAddRent, page: () => AddRent(), transition: Transition.noTransition),
  GetPage(name: krNotificationDetails, page: () => NotificationDetails(), transition: Transition.noTransition),
  GetPage(name: krCreateNewNotification, page: () => CreateNewNotification(), transition: Transition.noTransition),

//* application manage pages routes
  GetPage(name: krApplicationDetails, page: () => ApplicantDetails(), transition: Transition.noTransition),
];
