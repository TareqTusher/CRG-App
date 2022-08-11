import 'package:crg_flutter_app/notification/screens/notification_details.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

const String krHome = '/home';
const String krNotificationDetails = '/notification-details';

List<GetPage<dynamic>>? routes = [
  //* info:: home screens
  GetPage(name: krHome, page: () => MainScreen(), transition: Transition.noTransition),
  GetPage(name: krNotificationDetails, page: () => NotificationDetails(), transition: Transition.noTransition),
];
