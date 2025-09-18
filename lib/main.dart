import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:task/app/utils/app_style.dart';
import 'package:toastification/toastification.dart';

import 'app/binding/_binding.dart';
import 'app/routes/app_pages.dart';
import 'app/utils/app_color.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Ensure keyboard is closed after first frame
  WidgetsBinding.instance.addPostFrameCallback((_) {
    FocusManager.instance.primaryFocus?.unfocus();
    SystemChannels.textInput.invokeMethod('TextInput.hide');
  });

  runApp(ToastificationWrapper(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Task',

      // showPerformanceOverlay: true,
      debugShowCheckedModeBanner: false,
      initialBinding: Binding(), // Global binding for dependencies
      smartManagement: SmartManagement.keepFactory, // Controls instance cleanup
      // Handles UI Scaling and Keyboard Dismissal
      builder: (context, child) {
        return GestureDetector(
          behavior: HitTestBehavior
              .translucent, // ensures taps on empty space are detected
          onTap: () {
            // Remove focus from any text field
            FocusScopeNode currentFocus = FocusScope.of(context);
            if (!currentFocus.hasPrimaryFocus &&
                currentFocus.focusedChild != null) {
              currentFocus.focusedChild!.unfocus();
            }
          },
          child: MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(1.0)),
            child: child!,
          ),
        );
      },

      theme: ThemeData(
        textTheme: TextTheme(
          bodyLarge: AppStyles.largeTitle,
          bodyMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          bodySmall: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
        ),
        cardTheme: CardThemeData(
          color: Colors.white, // default card color
          elevation: 4, // shadow depth
          margin: const EdgeInsets.all(8), // default margin around cards
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12), // rounded corners
          ),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColor.primaryColor,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: AppColor.bgcolor,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColor.primaryColor,
          foregroundColor: AppColor.lightText,
          elevation: 0,
          centerTitle: true,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: AppColor.primaryColor,
          foregroundColor: AppColor.lightText,
        ),
        useMaterial3: true,
      ),

      // Routing
      initialRoute: AppPages.INITIAL,

      getPages: AppPages.routes, // wherever you define your routes
    );
  }
}
