import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:panditapp/SplashScreen.dart";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690), // Tumhare design ke base size
      minTextAdapt: true,               // Fonts ko responsive banata hai
      splitScreenMode: true,            // Foldable screens ke liye
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          home: const SplashScreen(),
        );
      },
    );
  }
}

