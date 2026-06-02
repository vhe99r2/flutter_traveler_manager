import 'dart:async';
import 'dart:convert';
import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:oktoast/oktoast.dart';
import 'package:tmo/featuers/dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import 'package:upgrader/upgrader.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'config/router/app_router.dart';
import 'core/constant/strings.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'core/services/notification_click_service.dart';
import 'core/services/notification_service.dart';
import 'core/theme/app_theme.dart';
import 'core/services/services_locator.dart' as di;
import 'core/theme/bloc/theme_bloc.dart';
import 'featuers/explore/presentation/pages/explore_screen.dart';
import 'featuers/localization/data/loaders/remote_asset_loader.dart';
import 'featuers/localization/presentation/bloc/locale_bloc.dart';
import 'firebase_options.dart';



Future<void> main() async {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    await EasyLocalization.ensureInitialized();
    await dotenv.load(fileName: ".env");
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
   MobileAds.instance.initialize();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    await di.init();


    // await FirebaseMessaging.instance.setAutoInitEnabled(true);
    //Uncaught fatal errors
    FlutterError.onError = (details) {
      // Suppress known dispose assertion errors from ar_location_viewer
      if (details.exceptionAsString().contains('_ArCameraViewerState.dispose') &&
          details.exceptionAsString().contains('super.dispose')) {
        debugPrint('Suppressing known ar_location_viewer dispose warning');
        return;
      }
      FlutterError.presentError(details);
      FirebaseCrashlytics.instance.recordFlutterFatalError(details);
    };
    PlatformDispatcher.instance.onError = (error, stack) {
      // Suppress known dispose assertion errors from ar_location_viewer
      if (error.toString().contains('_ArCameraViewerState.dispose') &&
          error.toString().contains('super.dispose')) {
        debugPrint('Suppressing known ar_location_viewer dispose warning');
        return true;
      }
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
    // FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
// Initialize notification service
    final notificationService = NotificationService(
      onNotificationTap: (route, data) {
        // Handle navigation when notification is tapped
        print('Notification tapped with route: $route and data: $data');

        List<int> siteIds = [];
        if (route != null) {
          if(route=="/site/preview"){
            if (data?['data'] != null && data?['data'] is String) {
              // Handle nested 'data' field as in _handleForegroundMessage
              try {
                final Map<String, dynamic> nestedData = json.decode(data?['data']);
                if (nestedData['siteId'] != null && nestedData['siteId'] is List) {
                  siteIds = (nestedData['siteId'] as List)
                      .map((id) => int.tryParse(id.toString()) ?? 0)
                      .toList();
                  print("sites data  --->${siteIds.first}");
                  GetIt.instance.get<NotificationClickService>().isNotificationClick=true;
                  AppRouter.router.push(
                    "/explore?siteId=${siteIds.first}&ticketId=0",
                  );
                }
                print('Parsed siteIds from nested "data" field (opened app): $siteIds');
                print(siteIds);
              } catch (e) {
                print('Error parsing siteId from nested "data" field (opened app): $e');
              }
            }else{
              print('No valid "data" field found in notification data (opened app).');
            }

          }else{
            AppRouter.router.pushNamed(route, extra: data);
          }
        }
      },
    );
    await notificationService.initialize();
    final initialLocaleState = GetIt.instance<LocaleBloc>().state;
    final initialLocale = initialLocaleState is LocaleTranslationSyncSuccess 
        ? initialLocaleState.locale 
        : const Locale('en', '');

    runApp(
      BlocProvider.value(
        value: GetIt.instance<LocaleBloc>(),
        child: EasyLocalization(
          supportedLocales: const [
            Locale('en', ''),
            Locale('el', ''),
            Locale('es', ''),
            Locale('fr', ''),
            Locale('fr', 'CA'),
            Locale('hi', ''),
            Locale('it', ''),
            Locale('pt', ''),
            Locale('de', ''),
          ],
          path: 'assets/translations',
          assetLoader: GetIt.instance<RemoteAssetLoader>(),
          fallbackLocale: const Locale('en', ''),
          startLocale: initialLocale,
          saveLocale: false,
          child: const MyApp(),
        ),
      ),
    );
    configLoading();
  },
      (error, stackTrace) => FirebaseCrashlytics.instance
          .recordError(error, stackTrace, fatal: true));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
   // StreamSubscription<List<PurchaseDetails>>? _subscription;

  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
       final prefs = await SharedPreferences.getInstance();
       final packageInfo = await PackageInfo.fromPlatform();
       
       bool isFirstRun = prefs.getBool('isFirstRun') ?? true;
       String currentVersion = packageInfo.version;
       String? savedVersion = prefs.getString('appVersion');
       if(mounted){
         print("App opened. Triggering silent background language sync...");
         context.read<LocaleBloc>().add(SyncLocale(context.locale, isSilent: true));
       }

       if (isFirstRun || savedVersion != currentVersion) {
          await prefs.setBool('isFirstRun', false);
          await prefs.setString('appVersion', currentVersion);
       }
    });

    //  _updateLauncherIcon();
  }




  @override
  void dispose() {
    super.dispose();
  }

  @override
  void didChangePlatformBrightness() {
    super.didChangePlatformBrightness();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      if (mounted) {
        print("App resumed. Syncing locale: ${context.locale}");
       // context.read<LocaleBloc>().add(SyncLocale(context.locale));
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    ThemeMode mode = ThemeMode.system;

    return MultiBlocListener(
      listeners: [
        BlocListener<LocaleBloc, LocaleState>(
          listener: (context, state) async {
            if (state is LocaleTranslationSyncSuccess) {
              if (state.loading) {
                 EasyLoading.show(status: 'Updating Language...'.tr());
              } else {
                 EasyLoading.dismiss();
                 if (context.locale != state.locale) {
                    await context.setLocale(state.locale);
                 }
              }
            }
          },
        ),
      ],
      child: BlocProvider<ThemeBloc>.value(
        value: GetIt.instance<ThemeBloc>()..add(LoadTheme()),
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, state) {
          final countryCode =
          (PlatformDispatcher.instance.locale.countryCode ?? 'US')
              .toLowerCase();

          return OKToast(
            child: UpgradeAlert(
              upgrader: Upgrader(countryCode: countryCode),
              navigatorKey:
              AppRouter.router.routerDelegate.navigatorKey,
              dialogStyle: UpgradeDialogStyle.cupertino,
              child: MaterialApp.router(
                debugShowCheckedModeBanner: false,
                title: appTitle,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: state is ThemeChageState
                    ? state.themeMode
                    : ThemeMode.system,
                locale: context.locale,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,
                builder: EasyLoading.init(),
                routerConfig: AppRouter.router,
              ),
            ),
          );
        },
      ),
     ),
    );
  }
}

void configLoading() {
  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 2500)
    ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    ..loadingStyle = EasyLoadingStyle.custom
    ..indicatorSize = 45.0
    ..radius = 10.0
    ..progressColor = Colors.white
    ..backgroundColor = Colors.black
    ..indicatorColor = Colors.white
    ..textColor = Colors.white
    ..userInteractions = true
    ..maskType = EasyLoadingMaskType.none
    ..dismissOnTap = false;
}
 