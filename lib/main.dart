import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:niklaar_fintech_smartrob/core/Router/goRouter.dart';
import 'package:niklaar_fintech_smartrob/core/Router/goRouter.dart';
import 'package:niklaar_fintech_smartrob/core/shared/service locator/service_locator.dart';

/// The entry point of the application.
///
/// This file initializes the Flutter binding, sets up error handling,
/// registers services via GetIt, and runs the application within a [ProviderScope].
Future<void> main() async {
  await runZonedGuarded(
    () async {
      // Ensure bindings are initialized in the same zone that runs the app.
      WidgetsFlutterBinding.ensureInitialized();

      // Report Flutter framework errors to the console and present them.
      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.presentError(details);
        // Also print so it appears in Xcode/console logs.
        // ignore: avoid_print
        print('FlutterError: ${details.exceptionAsString()}\n${details.stack}');
      };

      // Initialize and register app services before the UI (so GetIt is ready)
      initializeServiceLocator();

      runApp(const ProviderScope(child: MyApp()));
    },
    (error, stack) {
      // Catch any errors that occur outside of the Flutter context.
      // ignore: avoid_print
      print('Uncaught error in zone: $error\n$stack');
    },
  );
}

/// The root widget of the application.
///
/// This widget initializes [ScreenUtil] for responsive design and sets up the
/// [GoRouter] for navigation. It also applies the global app theme.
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
