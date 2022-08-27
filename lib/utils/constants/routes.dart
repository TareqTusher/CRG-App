import 'package:crg_flutter_app/lease_manage/screens/add_leased_agreement.dart';
import 'package:crg_flutter_app/lease_manage/screens/edit_service_details.dart';
import 'package:crg_flutter_app/lease_manage/screens/leased_details.dart';
import 'package:crg_flutter_app/lease_manage/screens/service_request_details.dart';
import 'package:crg_flutter_app/rent/screen/add_rent.dart';
import 'package:crg_flutter_app/rent/screen/edit_rent_details.dart';
import 'package:crg_flutter_app/rent/screen/rent_details.dart';
import 'package:crg_flutter_app/lease_manage/screens/service_request_list.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

const String krMainScreen = '/main-screen';
//* info:: rent routes
const String krRentDetails = '/rent-details';
const String krEditRentDetails = '/edit-rent-details';
const String krAddRent = '/add-rent';
//*info:: lease management route
const String krAddLeasedAgreement = '/add-leased-agreement';
const String krLeasedAgreementDetails = '/leased-agreement-details';
const String krServiceRequestList = '/service-request-list';
const String krServiceRequestDetails = '/service-request-details';
const String krEditServiceDetails = '/edit-service-details';

List<GetPage<dynamic>>? routes = [
  GetPage(name: krMainScreen, page: () => MainScreen(), transition: Transition.noTransition),
//* info:: rent routes
  GetPage(name: krRentDetails, page: () => RentDetails(), transition: Transition.noTransition),
  GetPage(name: krEditRentDetails, page: () => EditRentDetails(), transition: Transition.noTransition),
  GetPage(name: krAddRent, page: () => AddRent(), transition: Transition.noTransition),
//*info:: lease management route
  GetPage(name: krAddLeasedAgreement, page: () => AddLeasedAgreement(), transition: Transition.noTransition),
  GetPage(name: krLeasedAgreementDetails, page: () => LeasedAgreementDetails(), transition: Transition.noTransition),
  GetPage(name: krServiceRequestList, page: () => const ServiceRequestList(), transition: Transition.noTransition),
  GetPage(name: krServiceRequestDetails, page: () => ServiceRequestDetails(), transition: Transition.noTransition),
  GetPage(name: krEditServiceDetails, page: () => EditServiceDetails(), transition: Transition.noTransition),
];
