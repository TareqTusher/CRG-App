import 'package:crg_flutter_app/rent/screen/rent_details.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

const String krMainScreen = '/main-screen';
const String krRentDetails = '/rent-details';

List<GetPage<dynamic>>? routes = [
  GetPage(name: krMainScreen, page: () => MainScreen(), transition: Transition.noTransition),
  GetPage(name: krRentDetails, page: () => RentDetails(), transition: Transition.noTransition),
];
