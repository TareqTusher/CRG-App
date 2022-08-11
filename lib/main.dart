import 'package:crg_flutter_app/common/controllers/binder_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

// const AndroidNotificationChannel channel = AndroidNotificationChannel(
//   'high_importance_channel',
//   'High Importance Notifications',
//   importance: Importance.max,
//   playSound: true,
// );

// final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await dotenv.load(fileName: Environment.fileName);
  // Stripe.publishableKey = Environment.stripePublicKey;
  // Stripe.instance.applySettings();
  // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // await flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(channel);

  // await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(alert: true, badge: true, sound: true);

  //* status bar theme
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then((_) {
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // return GetBuilder<MoreController>(builder: (_) {
    //   return GetBuilder<HomeController>(builder: (_) {
    return GestureDetector(
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
          FocusManager.instance.primaryFocus!.unfocus();
        }
      },
      child: GetMaterialApp(
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        debugShowCheckedModeBanner: false,
        //* app theme
        theme: ThemeData(
          shadowColor: cWhiteColor,
          // splashColor: cGrey2Color,
          primaryColor: cPrimaryColor,
          scaffoldBackgroundColor: cWhiteColor,
          fontFamily: ksPoppins,
          inputDecorationTheme: const InputDecorationTheme(),
          dialogBackgroundColor: cWhiteColor,
        ),
        initialRoute: krMainScreen,
        getPages: routes,
        initialBinding: BinderController(),
        defaultTransition: Transition.rightToLeft,
      ),
    );
    //   });
    // });9611
  }
}
