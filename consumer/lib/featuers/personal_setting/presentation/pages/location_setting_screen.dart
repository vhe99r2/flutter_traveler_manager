import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:app_settings/app_settings.dart';
import 'package:tmo/featuers/personal_setting/presentation/bloc/personal_setting_state.dart';
import 'package:tmo/featuers/personal_setting/presentation/bloc/personal_setting_bloc.dart';
import '../../../../widgets/tab_bar_section_tile.dart';
import '../../../../widgets/text_with_bottom_and_suffix.dart';

class LocationSettingScreen extends StatefulWidget {
  static const String name = "LocationSetting";

  const LocationSettingScreen({Key? key}) : super(key: key);

  @override
  State<LocationSettingScreen> createState() => _LocationSettingScreenState();
}

class _LocationSettingScreenState extends State<LocationSettingScreen> {
  String _distanceUnit = 'kilometers'.tr();
  double _distanceValue = 1;
  List<double> _distanceOptions = [1, 5, 10, 20, 50];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PersonalSettingBloc, PersonalSettingState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          // if (state is ChangePasswordProgress) {
          //   EasyLoading.show(status: "Loading...");
          // } else
          if (state is GetPersonalSettingDataState) {}
        },
        child: Scaffold(
            appBar: AppBar(
              backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
              leading: IconButton(
                icon: Icon(Icons.arrow_back_ios, color: Colors.blue, size: 18),
                onPressed: () {
                  Navigator.of(context).pop(); // Navigate back when tapped
                },
              ),
              title: Text(
                'location_settings'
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
              padding: const EdgeInsets.fromLTRB(0, 4, 0, 16),
              child: Column(children: [
                TabBarSectionTile(
                  notificationCount: 0,
                  text: "go_to_settings_to_change_tmo_location_settings".tr(),
                  suffix: Icon(
                    CupertinoIcons.forward,
                    color: Colors.grey,
                  ),
                  onTap: (value) {
                    AppSettings.openAppSettings(type: AppSettingsType.location);
                  },
                ),
                // child: UnderlinedTextWithSuffix(
                //   text: "go_to_settings_to_change_tmo_location_settings".tr(),
                //   suffix: Icon(
                //     CupertinoIcons.forward,
                //     color: Colors.grey,
                //   ),
                //   onTap: () {
                //     AppSettings.openAppSettings(type: AppSettingsType.location);
                //   },
                // ),
              ]),
            ))));
  }
}
