import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/features/auth/view/screens/login_page.dart';
import 'package:crg_flutter_app/features/home/screens/home_page.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/add_property_widget.dart';
import 'package:crg_flutter_app/features/property_manage/screens/edit_details_page.dart';
import 'package:crg_flutter_app/features/property_manage/screens/property_details_page.dart';
import 'package:crg_flutter_app/features/property_manage/screens/property_manage_page.dart';
import 'package:crg_flutter_app/features/service_request/screens/edit_service_details_page.dart';
import 'package:crg_flutter_app/features/service_request/screens/service_request_details_page.dart';
import 'package:crg_flutter_app/features/service_request/screens/service_request_list_page.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: "/",
      name: AppRouteConst.loginPage,
      pageBuilder: (context, state) => NoTransitionPage(child: LoginPage()),
    ),

    GoRoute(
      path: "/homePage",

      name: AppRouteConst.homePage,
      pageBuilder: (context, state) => NoTransitionPage(child: HomePage()),
    ),

    GoRoute(
      path: "/propertyDetails",

      name: AppRouteConst.propertyDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: PropertyDetailsPage()),
    ),

    GoRoute(
      path: "/propertyManage",

      name: AppRouteConst.propertyManage,
      pageBuilder: (context, state) => NoTransitionPage(child: PropertyManagePage()),
    ),
    GoRoute(
      path: "/editDetails",

      name: AppRouteConst.editDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: PropertyEditDetailsPage()),
    ),

    GoRoute(
      path: "/addProperty",

      name: AppRouteConst.addProperty,
      pageBuilder: (context, state) => NoTransitionPage(child: AddProperty()),
    ),
    GoRoute(
      path: "/serviceRequestListPage",

      name: AppRouteConst.serviceHistory,
      pageBuilder: (context, state) => NoTransitionPage(child: ServiceRequestListPage()),
    ),

    GoRoute(
      path: "/serviceRequestDetails",

      name: AppRouteConst.serviceRequestDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: ServiceRequestDetailsPage()),
    ),

    GoRoute(
      path: "/editServiceDetails",

      name: AppRouteConst.editServiceDetails,
      pageBuilder: (context, state) => NoTransitionPage(child: EditServiceDetailsPage()),
    ),
  ],
);
