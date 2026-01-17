import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungery/core/routes/app_routes.dart';
import 'package:hungery/core/routes/routes.dart';
import 'package:hungery/core/theme/app_color.dart';

// ignore: must_be_immutable
class HungeryApp extends StatelessWidget {
  Routes appRoute;
  HungeryApp({super.key, required this.appRoute});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(393, 937),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Hungery',
          theme: ThemeData(primarySwatch: Colors.green, fontFamily: 'Poppins', scaffoldBackgroundColor: AppColor.background),
          initialRoute: AppRoute.splashscreen,
          onGenerateRoute: appRoute.generateRoute,
          builder: (context, child) {
            SystemChrome.setSystemUIOverlayStyle(
              SystemUiOverlayStyle(
                statusBarColor: Colors.transparent,
                statusBarIconBrightness: Brightness.dark,
              ),
            );
            return child!;
          },
        );
      },
    );
  }
}
