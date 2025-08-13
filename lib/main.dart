import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:carticket/account/login.dart';
import 'package:carticket/general/widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:page_transition/page_transition.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
        supportedLocales: [Locale('en', 'US'), Locale('my', 'MY')],
        path:
            'assets/translations', // <-- change the path of the translation files
        fallbackLocale: Locale('en', 'US'),
        child: MyApp()),
  );
  configLoading();
}

void configLoading() {
  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 2000)
    ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    ..loadingStyle = EasyLoadingStyle.custom
    ..indicatorSize = 45.0
    ..radius = 10.0
    ..progressColor = Colors.grey
    ..backgroundColor = bgcolor
    ..indicatorColor = Colors.yellow
    ..textColor = Colors.white
    ..maskColor = Colors.blue.withOpacity(0.5)
    ..userInteractions = true
    ..dismissOnTap = false;
  //..customAnimation = CustomAnimation();
}

class MyApp extends StatefulWidget {
  //MyApp({Key key}) : super(key: key);

  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
    OneSignal.initialize('4e3f7ea9-1507-40cf-a460-1188b52cceca');
    OneSignal.Notifications.requestPermission(true).then((value) {
      print("Signal Value: $value");
      print("/////////////////////");
      print(OneSignal.User.pushSubscription.id);
      print("/////////////////////");
    });
  }

  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
              title: 'TGI Education Group',
              builder: EasyLoading.init(),
              debugShowCheckedModeBanner: false,
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              theme: new ThemeData(
                primarySwatch: bgcolor,
                appBarTheme: AppBarTheme(
                  foregroundColor: txtcolor,
                ),
              ),
              home: SplashScreenPage());
        });
  }
}

class SplashScreenPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
        splash: Center(
        child: SizedBox(
          width: 300,  // Adjust this value as needed
          height: 300, // Adjust this value as needed
          child: FittedBox(
            fit: BoxFit.cover,  // Adjust this fit as needed
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20), // Set your desired radius
              child: Image.asset(
                "assets/tgi.jpg"),
            ),
          ),
        ),
      ),
        nextScreen: LoginDart(),
        splashTransition: SplashTransition.fadeTransition,
        // pageTransitionType: PageTransitionType.scale,
        backgroundColor: Colors.blue);
  }
}
