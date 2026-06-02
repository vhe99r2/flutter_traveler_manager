import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/core/theme/bloc/theme_bloc.dart';
import 'package:tmo/featuers/personal_setting/presentation/bloc/personal_setting_event.dart';
import 'package:tmo/featuers/personal_setting/presentation/bloc/personal_setting_state.dart';
import 'package:tmo/featuers/personal_setting/presentation/bloc/personal_setting_bloc.dart';
import 'package:tmo/featuers/personal_setting/presentation/pages/distance_setting_screen.dart';
import 'package:tmo/featuers/personal_setting/presentation/pages/location_setting_screen.dart';
import 'package:tmo/featuers/personal_setting/presentation/pages/notification_setting_screen.dart';
import '../../../../widgets/tab_bar_section_tile.dart';
import '../../../../widgets/text_with_bottom_and_suffix.dart';
import '../../../localization/presentation/bloc/locale_bloc.dart';
import 'LanguageSelectionBottomSheet.dart';

class PersonalSettingScreen extends StatefulWidget {
  static const String name = "PersonalSetting";

  const PersonalSettingScreen({Key? key}) : super(key: key);

  @override
  State<PersonalSettingScreen> createState() => _PersonalSettingScreenState();
}

class _PersonalSettingScreenState extends State<PersonalSettingScreen> {
  final _formKey = GlobalKey<FormState>();
  bool clearText = false;
  TextEditingController controller = TextEditingController();
  bool isDarkTheme = false;

  @override
  void initState() {
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDarkMode = brightness == Brightness.dark;
    isDarkTheme = isDarkMode;

    return BlocListener<PersonalSettingBloc, PersonalSettingState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          // if (state is ChangePasswordProgress) {
          //   EasyLoading.show(status: "Loading...");
          // } else
          if (state is GetPersonalSettingDataState) {

          }
          if (state is SettingThemeChangeState) {
            isDarkTheme = state.themeMode == ThemeMode.dark ? true : false;
          }
        },
        child: Scaffold(
            appBar: AppBar(
              backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
              leading: IconButton(
                icon:  Icon(Icons.arrow_back_ios, color: Colors.blue, size: 18),
                onPressed: () {
                  Navigator.of(context).pop(); // Navigate back when tapped
                },
              ),
              title: Text(
                'personal_settings'.tr(), // Replace with your actual screen name
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              centerTitle: true,
            ),
            body: SafeArea(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 2, horizontal: 0),
                child: // Replace the UnderlinedTextWithSuffix widgets with this new layout:
                Column(
                  children: [
                    // Theme Settings Section

                    // Dark Mode toggle
                    TabBarSectionTile(
                      notificationCount: 0,
                      text: "dark".tr(),
                      suffix: Switch(
                        value: isDarkTheme,
                        onChanged: (bool value) {
                          context.read<PersonalSettingBloc>().add(
                              SettingChangeTheme(
                                  value ? ThemeMode.dark : ThemeMode.light));
                          BlocProvider.of<ThemeBloc>(context).add(ChangeTheme(
                              value ? ThemeMode.dark : ThemeMode.light));
                        },
                        activeColor: Theme.of(context).colorScheme.secondary,
                        activeTrackColor: Theme.of(context).colorScheme.secondary.withOpacity(0.5),
                      ),
                      onTap: (value) {
                        // Toggle switch when tile is tapped
                        final newValue = !isDarkTheme;
                        context.read<PersonalSettingBloc>().add(
                            SettingChangeTheme(
                                newValue ? ThemeMode.dark : ThemeMode.light));
                        BlocProvider.of<ThemeBloc>(context).add(ChangeTheme(
                            newValue ? ThemeMode.dark : ThemeMode.light));
                      },
                    ),
                    const SizedBox(height: 3),

                    // Settings Section

                    TabBarSectionTile(
                      notificationCount: 0,
                      text: "distance_settings".tr(),
                      // suffix: Icon(
                      //   CupertinoIcons.forward,
                      //   color: Colors.grey,
                      // ),
                      onTap: (value) {
                        context.pushNamed(DistanceSettingScreen.name);
                      },
                    ),
                    const SizedBox(height: 3),

                    TabBarSectionTile(
                      notificationCount: 0,
                      text: "location_settings".tr(),
                      suffix: Icon(
                        CupertinoIcons.forward,
                        color: Colors.grey,
                      ),
                      onTap: (value) {
                        context.pushNamed(LocationSettingScreen.name);
                      },
                    ),
                    const SizedBox(height: 3),

                    TabBarSectionTile(
                      notificationCount: 0,
                      text: "notification_settings".tr(),
                      suffix: Icon(
                        CupertinoIcons.forward,
                        color: Colors.grey,
                      ),
                      onTap: (value) {
                        context.pushNamed(NotificationSettingScreen.name);
                      },
                    ),
                    const SizedBox(height: 3),

                    // Language Section

                    TabBarSectionTile(
                      notificationCount: 0,
                      text: "select_language".tr(),
                      suffix: Icon(
                        CupertinoIcons.forward,
                        color: Colors.grey,
                      ),
                      onTap: (value) {
                        _showLanguageSelectionBottomSheet(context);
                      },
                    ),
                  ],
                ),
              ),
            )));
  }


  void _showLanguageSelectionBottomSheet(BuildContext context1) {
    showModalBottomSheet(
      context: context1,
      builder: (context) {
        return LanguageSelectionBottomSheet(onClick: (Locale local) {
          _selectLanguage(local);
        });
      },
    );
  }
  void _selectLanguage( Locale locale) {
    context.read<LocaleBloc>().add(
      SyncLocale(locale),
    );
    // context.setLocale(locale); // Handled by global BlocListener in main.dart
    context.pop();
  }

}
