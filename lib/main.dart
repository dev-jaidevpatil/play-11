import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:play11/core/const/router.dart';
import 'package:play11/core/const/theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const Play11());
}

class Play11 extends StatelessWidget {
  const Play11({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Play11',

          theme: AppTheme.light,
          themeMode: ThemeMode.system,

          // go_router configuration
          routerConfig: goRouter,
        );
      },
    );
  }
}
