import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/features/application_manage/screens/application_details.dart';
import 'package:crg_flutter_app/features/application_manage/screens/application_manage.dart';
import 'package:crg_flutter_app/features/application_manage/screens/application_personal_info.dart';
import 'package:crg_flutter_app/features/auth/view/screens/login_page.dart';
import 'package:crg_flutter_app/features/home/screens/home_page.dart';
import 'package:crg_flutter_app/features/lease_manage/screens/add_leased_agreement.dart';
import 'package:crg_flutter_app/features/lease_manage/screens/add_new_payment.dart';
import 'package:crg_flutter_app/features/lease_manage/screens/edit_details_page.dart';
import 'package:crg_flutter_app/features/lease_manage/screens/leased-details.dart';
import 'package:crg_flutter_app/features/lease_manage/screens/leased_property.dart';
import 'package:crg_flutter_app/features/lease_manage/screens/rent_details.dart';
import 'package:crg_flutter_app/features/lease_manage/screens/rent_list.dart';
import 'package:crg_flutter_app/features/notification_manage/screens/create_new_notification.dart';
import 'package:crg_flutter_app/features/notification_manage/screens/notification_details.dart';
import 'package:crg_flutter_app/features/notification_manage/screens/notification_manage.dart';
import 'package:crg_flutter_app/features/notification_manage/widgets/from_me_notification_details.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/add_property_widget.dart';
import 'package:crg_flutter_app/features/property_manage/screens/edit_details_page.dart';
import 'package:crg_flutter_app/features/property_manage/screens/property_details_page.dart';
import 'package:crg_flutter_app/features/property_manage/screens/property_manage_page.dart';
import 'package:crg_flutter_app/features/rent_manage/screen/rent_manage_details.dart';
import 'package:crg_flutter_app/features/rent_manage/screen/rent_edit_details_page.dart';
import 'package:crg_flutter_app/features/rent_manage/screen/rent_add_new_payment.dart';
import 'package:crg_flutter_app/features/rent_manage/screen/rent_details_page.dart';
import 'package:crg_flutter_app/features/rent_manage/screen/rent_list_page.dart';
import 'package:crg_flutter_app/features/service_request/screens/edit_service_details_page.dart';
import 'package:crg_flutter_app/features/service_request/screens/service_request_details_page.dart';
import 'package:crg_flutter_app/features/service_request/screens/service_request_list_page.dart';

import 'package:go_router/go_router.dart';

GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: Routes.splashScreen,
      name: AppRouteConst.loginPage,
      pageBuilder: (context, state) => NoTransitionPage(child: LoginPage()),
    ),

    GoRoute(
      path: Routes.homePage,

      name: AppRouteConst.homePage,
      pageBuilder: (context, state) => NoTransitionPage(child: HomePage()),
    ),

    GoRoute(
      path: Routes.propertyDetails,

      name: AppRouteConst.propertyDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: PropertyDetailsPage()),
    ),

    GoRoute(
      path: Routes.propertyManage,

      name: AppRouteConst.propertyManage,
      pageBuilder: (context, state) => NoTransitionPage(child: PropertyManagePage()),
    ),
    GoRoute(
      path: Routes.editDetails,

      name: AppRouteConst.editDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: PropertyEditDetailsPage()),
    ),

    GoRoute(
      path: Routes.addProperty,

      name: AppRouteConst.addProperty,
      pageBuilder: (context, state) => NoTransitionPage(child: AddProperty()),
    ),
    GoRoute(
      path: Routes.serviceRequestPage,

      name: AppRouteConst.serviceRequestListPage,
      pageBuilder: (context, state) => NoTransitionPage(child: ServiceRequestListPage()),
    ),

    GoRoute(
      path: Routes.serviceRequestDetails,

      name: AppRouteConst.serviceRequestDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: ServiceRequestDetailsPage()),
    ),

    GoRoute(
      path: Routes.editServiceDetails,

      name: AppRouteConst.editServiceDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: EditServiceDetailsPage()),
    ),
    GoRoute(
      path: Routes.applicationManage,

      name: AppRouteConst.applicationManage,
      pageBuilder: (context, state) => NoTransitionPage(child: ApplicationManage()),
    ),

    GoRoute(
      path: Routes.applicationDetails,

      name: AppRouteConst.applicationDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: ApplicationDetails()),
    ),

    GoRoute(
      path: Routes.applicationPersonalInfo,

      name: AppRouteConst.applicationPersonalInfo,
      pageBuilder: (context, state) => NoTransitionPage(child: ApplicationPersonalInfo()),
    ),

    GoRoute(
      path: Routes.leaseProperty,

      name: AppRouteConst.leaseProperty,
      pageBuilder: (context, state) => NoTransitionPage(child: LeasedPropertyPage()),
    ),

    GoRoute(
      path: Routes.addLeaseProperty,

      name: AppRouteConst.addLeaseProperty,
      pageBuilder: (context, state) => NoTransitionPage(child: AddLeasedAgreementPage()),
    ),
    GoRoute(
      path: Routes.leasedDetails,

      name: AppRouteConst.leasedDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: LeasedDetailsPage()),
    ),

    GoRoute(
      path: Routes.rentList,

      name: AppRouteConst.rentList,
      pageBuilder: (context, state) => NoTransitionPage(child: RentListPage()),
    ),
    GoRoute(
      path: Routes.rentDetailst,

      name: AppRouteConst.rentDetailst,
      pageBuilder: (context, state) => NoTransitionPage(child: RentDetailsPage()),
    ),

    GoRoute(
      path: Routes.editRentdetails,

      name: AppRouteConst.editRentDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: RentEditDetailsPage()),
    ),
    GoRoute(
      path: Routes.addNewPayment,

      name: AppRouteConst.addNewPayment,
      pageBuilder: (context, state) => NoTransitionPage(child: AddNewPayment()),
    ),

    GoRoute(
      path: Routes.rentMangeList,

      name: AppRouteConst.rentMangeList,
      pageBuilder: (context, state) => NoTransitionPage(child: RentManageListPage()),
    ),

    GoRoute(
      path: Routes.rentMangeDetails,

      name: AppRouteConst.rentMangeDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: RentManageDetailsPage()),
    ),
    GoRoute(
      path: Routes.rentDetails,

      name: AppRouteConst.rentDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: RentDetailsManageDetailsPage()),
    ),
    GoRoute(
      path: Routes.rentEdiDetails,

      name: AppRouteConst.rentEdiDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: RentManageEditDetailsPage()),
    ),
    GoRoute(
      path: Routes.rentAddNewPayment,

      name: AppRouteConst.rentAddNewPayment,
      pageBuilder: (context, state) => NoTransitionPage(child: RentAddNewPaymentPage()),
    ),
    GoRoute(
      path: Routes.notificationManage,

      name: AppRouteConst.notificationManage,
      pageBuilder: (context, state) => NoTransitionPage(child: NotificationManagePage()),
    ),

      GoRoute(
      path: Routes.notificationDetails,

      name: AppRouteConst.notificationDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: NotificationDetailsPage()),
    ),
    GoRoute(
      path: Routes.fromMeNotificationDetails,

      name: AppRouteConst.fromMeNotificationDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: FromMeNotificationDetailsPage()),
    ),
       GoRoute(
      path: Routes.createNewNotificationDetails,

      name: AppRouteConst.createNewNotificationDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: CreateNewNotificationPage()),
    ),
  ],
);
