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
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_it/get_it.dart';
import 'package:launcher_icon_switcher/launcher_icon_switcher.dart';
import 'package:oktoast/oktoast.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tmo_institution/core/theme/bloc/theme_bloc.dart';
import 'package:upgrader/upgrader.dart';
import 'config/router/app_router.dart';
import 'core/constant/strings.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'core/services/locationService.dart';
import 'core/services/notification_service.dart';
import 'core/theme/app_theme.dart';
import 'core/services/services_locator.dart' as di;
import 'features/dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import 'features/localization/data/loaders/remote_asset_loader.dart';
import 'features/localization/presentation/bloc/locale_bloc.dart';
import 'features/localization/domain/use_case/sync_remote_translations.dart';
import 'firebase_options.dart';

Future<void> main() async {
  // GetIt.instance.registerSingleton<BottomNavigationBloc>(BottomNavigationBloc());
  await runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    await EasyLocalization.ensureInitialized();

    // Initialize Firebase first
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }


    // Then initialize dependencies
    await di.init();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);


    try {
      await FirebaseMessaging.instance.setAutoInitEnabled(true);
      FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

      PlatformDispatcher.instance.onError = (error, stack) {
        FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
        return true;
      };
      final notificationService = NotificationService(
        onNotificationTap: (route, data) {
          // Handle navigation when notification is tapped
          if (route != null) {
            AppRouter.router.pushNamed(route, extra: data);
          }
        },
      );
      await notificationService.initialize();
    } catch (e) {
      FirebaseCrashlytics.instance.recordError(e, null, fatal: true);
    }
    
    final initialLocaleState = GetIt.instance<LocaleBloc>().state;
    final initialLocale = initialLocaleState is LocaleTranslationSyncSuccess 
        ? initialLocaleState.locale 
        : const Locale('en', '');

    // Synchronously pull remote translations before EasyLocalization reads from disk.
    // This ensures that the app ALWAYS launches with the newest server translations!
    try {
      print("Pre-fetching remote translations for $initialLocale before app launch...");
      // Wrap it in a timeout so we don't hang the splash screen on bad network
      await GetIt.instance<SyncRemoteTranslations>().call(initialLocale).timeout(const Duration(seconds: 4));
    } catch (e) {
      print("Pre-launch translation sync skipped or failed: $e");
    }

    runApp(
      BlocProvider.value(
        value: GetIt.instance<LocaleBloc>(),
        child: EasyLocalization(
        supportedLocales: const [Locale('en', ''), Locale('el', ''), Locale('es', ''),Locale('fr', ''),Locale('fr', 'CA'),Locale('hi', ''),Locale('it', ''),Locale('pt', ''),Locale('de', '')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en', ''),
        assetLoader:  GetIt.instance<RemoteAssetLoader>(),
        startLocale: initialLocale,
          saveLocale: false,
          child: const MyApp(),
      
      ),
    ),);

    configLoading();
  }, (error, stackTrace) {
    if (Firebase.apps.isNotEmpty) {
      FirebaseCrashlytics.instance.recordError(error, stackTrace, fatal: true);
    } else {
      print('Error before Firebase init: $error\n$stackTrace');
    }
  });
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  final LauncherIconSwitcher launcherIconSwitcherPlugin = LauncherIconSwitcher();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    //  _updateLauncherIcon();
    FirebaseMessaging.instance.onTokenRefresh.listen((fcmToken) {
      print("Fcm token----->$fcmToken");
    }).onError((err) {
      // Error getting token.
    });

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final prefs = await SharedPreferences.getInstance();
      final packageInfo = await PackageInfo.fromPlatform();

      bool isFirstRun = prefs.getBool('isFirstRun') ?? true;
      String currentVersion = packageInfo.version;
      String? savedVersion = prefs.getString('appVersion');

      // Always sync locale on app launch to ensure we have the latest strings from the server
      if (mounted) {
        print("App launched. Syncing locale: ${context.locale}");
        context.read<LocaleBloc>().add(SyncLocale(context.locale, isSilent: true));
      }

      if (isFirstRun || savedVersion != currentVersion) {
        await prefs.setBool('isFirstRun', false);
        await prefs.setString('appVersion', currentVersion);
      }
    });

  }
  Future<void> _checkLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print("Location services are disabled.");
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print("Location permission denied.");
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      print("Location permission permanently denied.");
      return;
    }

    // Location permission granted
    print("Location permission granted.");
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
    ..userInteractions = false
    ..maskType = EasyLoadingMaskType.black
    ..dismissOnTap = true;
}
