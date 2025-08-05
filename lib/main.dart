import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'constants/app_colors.dart';
import 'constants/app_routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Clinic Appointment',
        theme: ThemeData(
          useMaterial3: false,
          primarySwatch: AppColors.primaryPalette,
          scaffoldBackgroundColor: AppColors.colorWhite,
        ),
        getPages: AppRoutes.pages,
        initialRoute: AppRoutes.initial,

      ),
    );
  }
}






