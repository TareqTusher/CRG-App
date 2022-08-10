import 'package:crg_flutter_app/utils/constants/imports.dart';

const String krHome = '/home';

List<GetPage<dynamic>>? routes = [
  //* info:: home screens
  GetPage(name: krHome, page: () => MainScreen(), transition: Transition.noTransition),
];
