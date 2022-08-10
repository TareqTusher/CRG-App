import 'package:crg_flutter_app/home/screen/login_page_design.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

const String krHome = '/home';
const String krLogin = '/login';

List<GetPage<dynamic>>? routes = [
  //* info:: home screens
  GetPage(name: krHome, page: () => MainScreen(), transition: Transition.noTransition),
  GetPage(name: krLogin, page: () => Login(), transition: Transition.noTransition),
];
