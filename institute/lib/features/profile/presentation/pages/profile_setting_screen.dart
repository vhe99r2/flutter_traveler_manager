import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/constant/colors.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/core/theme/bloc/theme_bloc.dart';
import 'package:tmo_institution/features/dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import 'package:tmo_institution/features/profile/presentation/bloc/profile_bloc.dart';

import '../../../../core/constant/images.dart';
import '../../../../widgets/text_switch_and_suffix.dart';
import '../../../../widgets/text_with_bottom_and_suffix.dart';
import '../../../localization/presentation/bloc/locale_bloc.dart';
import 'LanguageSelectionBottomSheet.dart';
import 'distance_setting_screen.dart';

class ProfileSettingScreen extends StatefulWidget {
  static const String name = "ProfileSetting";

  const ProfileSettingScreen({super.key});

  @override
  State<ProfileSettingScreen> createState() => ProfileSettingScreenState();
}

class ProfileSettingScreenState extends State<ProfileSettingScreen> {
  final _formKey = GlobalKey<FormState>();
  bool clearText = false;
  bool isDarkTheme = false;

  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(ProfileLoadTheme());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(builder: (context, state) {
      if (state is ProfileThemeChangeState) {
        isDarkTheme = state.themeMode == ThemeMode.dark ? true : false;
      }
      return Scaffold(
          appBar: AppBar(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            leading: IconButton(
              icon: Icon(Icons.arrow_back,
                  color: Theme.of(context).iconTheme.color),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            title: Text(
              'label_personal_settings'
                  .tr(), // Replace with your actual screen name
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            centerTitle: true,
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 0),
              child: Column(
                children: [
                  20.heightBox,
                  // UnderlinedTextWithSuffix(
                  //   text: "Appearance",
                  //   onTap: (){
                  //   }, suffix: null,
                  // ),
                  //
                  // //   TabBarSectionTile(text: "Profile",onTap:(String value){
                  // //
                  // // } ),
                  // // Divider(height: 2,color: kLightCommonTextColor,),
                  //
                  // 5.heightBox,

                  TextSwitchAndSuffix(
                    text: "label_dark_theme".tr(),
                    suffix: Switch(
                      value: isDarkTheme,
                      onChanged: (bool value) {
                        _handleThemeChange(value);
                      },
                    ),
                    onTap: () {
                      // context.read<ThemeBloc>().add(ChangeTheme(state.themeMode==ThemeMode.dark?ThemeMode.dark:ThemeMode.light));
                    },
                  ),
                  1.heightBox,
                  TextSwitchAndSuffix(
                    text: "distance_settings".tr(),
                    suffix: Icon(
                      CupertinoIcons.forward,
                      color: Colors.grey,
                    ),
                    onTap: () {
                      context.pushNamed(DistanceSettingScreen.name);
                    },
                  ),


                  1.heightBox,
                  TextSwitchAndSuffix(
                    text: "select_language".tr(),
                    suffix: Icon(
                      CupertinoIcons.forward,
                      color: Colors.grey,
                    ),
                    onTap: () {
                      _showLanguageSelectionBottomSheet();
                    },
                  ),

                ],
              ),
            ),
          ));
    });
  }
  void onToggleMode(bool value){
    context.read<ProfileBloc>().add(ProfileChangeTheme(
        value ? ThemeMode.dark : ThemeMode.light));
    BlocProvider.of<ThemeBloc>(context).add(ChangeTheme(
        value ? ThemeMode.dark : ThemeMode.light));
  }
  void _showLanguageSelectionBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return LanguageSelectionBottomSheet(
        onClick: (Locale  local) {
          _selectLanguage(local);
        },
        );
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


  void _handleThemeChange(bool value) {
    if (!mounted) return;

    // setState(() {
    //   isDarkTheme = value;
    // });

    // Apply theme changes immediately without delay
    WidgetsBinding.instance.addPostFrameCallback((_) async{
      if (!mounted) return;

      final ThemeMode newTheme = value ? ThemeMode.dark : ThemeMode.light;

      // Update theme in bloc
      context.read<ProfileBloc>().add(ProfileChangeTheme(newTheme));
      context.read<ThemeBloc>().add(ChangeTheme(newTheme));

      // Trigger navigation refresh
    //  context.read<BottomNavigationBloc>().isUpdateProfileHomeRefresh = true;


    });
    refreshNavigation();
  }




  void  refreshNavigation(){
  //  context.read<BottomNavigationBloc>().isUpdateProfileHomeRefresh=true;
   // context.read<BottomNavigationBloc>().add(ChangeLanguageEvent());
    BlocProvider.of<BottomNavigationBloc>(context)
        .add(AfterLoginEvent());
  }
}
