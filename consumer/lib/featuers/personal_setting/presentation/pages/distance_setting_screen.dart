import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/extension/color_code_extension.dart';
import 'package:tmo/featuers/dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import 'package:tmo/featuers/personal_setting/domian/use_case/personal_setting_update_usecase.dart';
import 'package:tmo/featuers/personal_setting/presentation/bloc/personal_setting_event.dart';
import 'package:tmo/featuers/personal_setting/presentation/bloc/personal_setting_state.dart';
import 'package:tmo/featuers/personal_setting/presentation/bloc/personal_setting_bloc.dart';

import '../../../../core/util/show_snackbar.dart';
import '../../../explore/presentation/bloc/explore_bloc.dart';

class DistanceSettingScreen extends StatefulWidget {
  static const String name = "DistanceSetting";

  const DistanceSettingScreen({Key? key}) : super(key: key);

  @override
  State<DistanceSettingScreen> createState() => _DistanceSettingScreenState();
}

class _DistanceSettingScreenState extends State<DistanceSettingScreen> {
  String _distanceUnit = 'kilometers'.tr();
  int _distanceValue = 1;

  @override
  void initState() {
    super.initState();
    var userProfileSettings = userInfo?.userProfileSettings;
    if (userProfileSettings != null) {
      if (userProfileSettings.distanceMeasurementUnit == "km") {
        _distanceUnit = 'kilometers'.tr();
      }
      if (userProfileSettings.distanceMeasurementUnit == "mi") {
        _distanceUnit = 'miles'.tr().tr();
      }
      _distanceValue = userProfileSettings.distanceSettings?.toInt() ?? 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PersonalSettingBloc, PersonalSettingState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          // if (state is ChangePasswordProgress) {
          //   EasyLoading.show(status: "Loading...");
          // } else
          if (state is SettingUpdateSuccessState) {
            showSnackBar(context, 'Updated successfully!');
            context.read<BottomNavigationBloc>().add(DistanceSettingEvent());
            // SOLUTION 1: Try to set flag in ExploreBloc
            // try {
            //   refreashExplore();
            //   // context.read<ExploreBloc>().add(RefreshExploreDataEvent());
            // } catch (e) {
            //   print('ExploreBloc not found, using alternative approach');
            //   // SOLUTION 2: Set flag for app lifecycle refresh
            //   try {
            //     context.read<ExploreBloc>().isDistanceSettingsRefresh = true;
            //   } catch (e2) {
            //     print('Could not set refresh flag: $e2');
            //   }
            // }
          } else if (state is SettingFailStat) {
            // Show error Snackbar
            showSnackBar(context, 'Failed to Update. Please try again!');

          }
         else if (state is GetPersonalSettingDataState) {}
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
                'distance_settings'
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
                padding: const EdgeInsets.fromLTRB(16, 34, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Distance Unit Selector
                    Text(
                      'display_distances_as'.tr(),
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Row(
                      children: [
                        Radio<String>(
                          activeColor: Colors.blue,
                          value: 'kilometers'.tr(),
                          groupValue: _distanceUnit,
                          onChanged: (value) {
                            setState(() {
                              _distanceUnit = value!;
                            });
                          },
                        ),
                        Text('kilometers'.tr()),
                        SizedBox(width: 20),
                        Radio<String>(
                          activeColor: Colors.blue,
                          value: 'miles'.tr(),
                          groupValue: _distanceUnit,
                          onChanged: (value) {
                            setState(() {
                              _distanceUnit = value!;
                            });
                          },
                        ),
                        Text('miles'.tr()),
                      ],
                    ),
                    SizedBox(height: 40),

                    // Distance Range Selector
                    Text(
                      'show_photospaces_within'.tr(),
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: Theme.of(context).appBarTheme.backgroundColor ==
                                Colors.white
                            ? HexColor.fromHex("#F0F0F0")
                            : HexColor.fromHex("#202020"),
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Display the distance value as text
                          Text(
                            '$_distanceValue ${_distanceUnit == 'kilometers'.tr() ? (_distanceValue == 1 ? 'kilometer'.tr() : 'kilometers'.tr()) : (_distanceValue == 1 ? 'mile'.tr() : 'miles'.tr())}',
                            style: TextStyle(fontSize: 16),
                          ),
                          // Plus and minus buttons
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(Icons.remove),
                                onPressed: () {
                                  setState(() {
                                    if (_distanceValue > 1) {
                                      _distanceValue -= 1;
                                    }
                                  });
                                },
                              ),
                              IconButton(
                                icon: Icon(Icons.add),
                                onPressed: () {
                                  setState(() {
                                    if (_distanceValue < 50) {
                                      _distanceValue += 1;
                                    }
                                  });
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    TextButton(
                      onPressed: () {
                        EasyLoading.show(status: 'Loading...');
                      var distanceUnit = _distanceUnit == 'kilometers'.tr() ? "km" : "mi";
                        context.read<PersonalSettingBloc>().add(
                            UpdateSettingDetailEvent(PersonalSettingParams(
                                isDarkAppearance: false,
                                distanceMeasurementUnit: distanceUnit,
                                distanceSettings: _distanceValue,
                                tmoNotifications: true)));

                        userInfo?.userProfileSettings?.setDistanceSettings =
                            _distanceValue;
                        userInfo?.userProfileSettings
                                ?.setDistanceMeasurementUnit =
                            _distanceUnit == 'kilometers'.tr() ? "km" : "mi";
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.blue,
                        minimumSize: const Size(
                            double.infinity, 50), // Same size as before
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              10), // Set corner radius here
                        ),
                      ),
                      child: Text(
                        'btn_save'.tr(),
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .copyWith(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            )));
  }

  refreashExplore(){
    context.read<BottomNavigationBloc>().add(DistanceSettingEvent());
  }
}
