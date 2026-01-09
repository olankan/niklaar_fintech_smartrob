import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:niklaar_fintech_smartrob/core/Router/goRouter.dart';
import 'package:niklaar_fintech_smartrob/core/Router/goRouter.dart';
import 'package:niklaar_fintech_smartrob/core/shared/service locator/service_locator.dart';

Future<void> main() async {
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      initializeServiceLocator();

      runApp(const ProviderScope(child: MyApp()));
    },
    (error, stack) {
      print('Uncaught error in zone: $error\n$stack');
    },
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Initialize ScreenUtil with the design size from Figma.
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: false,
      builder: (context, child) {
        return MaterialApp.router(
          routerConfig: router,
          debugShowCheckedModeBanner: false,
          themeMode: ThemeMode.light,
          theme: ThemeData.light(),
        );
      },
    );
  }
}
