import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tmo_institution/features/version/presentation/pages/version_screen.dart';

import '../../../../widgets/tab_bar_section_tile.dart';
import 'WebViewScreen.dart';

class AboutScreen extends StatefulWidget {
  static const String name = "About";

  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  final _formKey = GlobalKey<FormState>();
  bool clearText = false;

  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(GetOrganizationDataEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          if (state is ChangePasswordProgress) {
            EasyLoading.show(status: "Loading...".tr());
          } else if (state is GetProfileDataState) {}
        },
        child: Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Column(
                  children: [
                    _buildCustomHeader(context),
                    25.heightBox,
                    TabBarSectionTile(
                      text: "label_about_terms_service".tr(),
                      onTap: (value) async {
                        // context.setLocale(Locale('ar'));
                        //  context.pushNamed(PersonalInformationScreen.name);
                        context.pushNamed(WebViewScreen.name,
                            queryParameters: {"policy": "terms"});
                      },
                    ),
                    5.heightBox,
                    TabBarSectionTile(
                      text: "label_about_privacy_policy".tr(),
                      onTap: (value) async {
                        context.pushNamed(WebViewScreen.name,
                            queryParameters: {"policy": "policy"});
                      },
                    ),
                    5.heightBox,
                    TabBarSectionTile(
                      text: "label_version".tr(),
                      onTap: (value) async {
                        context.pushNamed(VersionScreen.name);
                      },
                    ),
                  ],
                ),
              ),
            )));
  }

  Widget _buildCustomHeader(BuildContext context) {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          SizedBox(
            width: 80,
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  Positioned(
                    left: 0,
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: Colors.blue,
                      size: 18,
                    ),
                  ),
                  Positioned(
                    left: 14,
                    child: Text(
                      'label_me'.tr(),
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Center(
            child: Text(
              "label_about".tr(),
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
