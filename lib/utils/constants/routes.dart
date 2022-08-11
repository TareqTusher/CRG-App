import 'package:crg_flutter_app/notification/screens/create_notification.dart';
import 'package:crg_flutter_app/rent/screen/add_rent.dart';
import 'package:crg_flutter_app/rent/screen/edit_rent_details.dart';
import 'package:crg_flutter_app/rent/screen/rent_details.dart';
import 'package:crg_flutter_app/notification/screens/notification_details.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

const String krMainScreen = '/main-screen';
const String krRentDetails = '/rent-details';
const String krEditRentDetails = '/edit-rent-details';
const String krAddRent = '/add-rent';
const String krNotificationDetails = '/notification-details';
const String krCreateNewNotification = '/create-new-notification';

List<GetPage<dynamic>>? routes = [
  GetPage(name: krMainScreen, page: () => MainScreen(), transition: Transition.noTransition),
  GetPage(name: krRentDetails, page: () => RentDetails(), transition: Transition.noTransition),
  GetPage(name: krEditRentDetails, page: () => EditRentDetails(), transition: Transition.noTransition),
  GetPage(name: krAddRent, page: () => AddRent(), transition: Transition.noTransition),
  GetPage(name: krNotificationDetails, page: () => NotificationDetails(), transition: Transition.noTransition),
  GetPage(name: krCreateNewNotification, page: () => CreateNewNotification(), transition: Transition.noTransition),
];
