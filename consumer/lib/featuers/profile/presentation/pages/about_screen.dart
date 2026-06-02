import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/extension/number_extension.dart';
import '../../../../widgets/tab_bar_section_header.dart';
import '../../../../widgets/tab_bar_section_tile.dart';
import '../bloc/profile_bloc.dart';
import 'WebViewScreen.dart';
import 'contactUs_screen.dart';

class AboutScreen extends StatefulWidget {
  static const String name = "About";

  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  final _formKey = GlobalKey<FormState>();
  bool clearText = false;
  String name = "";
  String profileImageUrl = "";
  String bannerImageUrl = "";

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
          } else if (state is GetProfileDataState) {
            setState(() {
              name = "${state.details.userInfo?.consumerDetails?.firstName ?? ""} "
                  "${state.details.userInfo?.consumerDetails?.lastName ?? ""}";
              profileImageUrl = state.details.userInfo?.consumerDetails?.profileImage ?? "";
              bannerImageUrl  = state.details.userInfo?.consumerDetails?.bannerImage ?? "";
            });
          }
        },
        child: Scaffold(
            // appBar: AppBar(
            //   backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            //   leading: IconButton(
            //     icon: Icon(Icons.arrow_back,
            //         color: Theme.of(context).iconTheme.color),
            //     onPressed: () {
            //       Navigator.of(context).pop();
            //       // context.setLocale(Locale('en'));
            //     },
            //   ),
            //   title: Text(
            //     'label_about'.tr(), // Replace with your actual screen name
            //     style: Theme.of(context)
            //         .textTheme
            //         .bodySmall
            //         ?.copyWith(fontWeight: FontWeight.w700),
            //   ),
            //   centerTitle: true,
            // ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCustomHeader(context),
                    25.heightBox,
                    TabBarSectionTile(
                      notificationCount: 0,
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
                      notificationCount: 0,
                      text: "label_privacy_policy".tr(),
                      onTap: (value) async {
                        context.pushNamed(WebViewScreen.name,
                            queryParameters: {"policy": "policy"});
                      },
                    ),
                    5.heightBox,
                    TabBarSectionTile(
                      notificationCount: 0,
                      text: "contact_us".tr(),
                      onTap: (value)  {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const ContactUsScreen(),
                          ),
                        );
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
                      'button_nav_tab_me'.tr(),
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
  List<Widget> profileHeader(context) {
    return [
      Container(
        height: 115,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: bannerImageUrl.isNotEmpty
                ? NetworkImage(bannerImageUrl)
                : AssetImage(
                'assets/other_images/temp.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 25),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: SizedBox(
                  height: 60,
                  width: 60,
                  child: Container(
                    padding: const EdgeInsets.all(2), // Border width
                    decoration: const BoxDecoration(
                      color: Colors.white, // Border color
                      shape: BoxShape.circle,
                    ),
                    child: CircleAvatar(
                      backgroundImage: profileImageUrl.isNotEmpty
                          ? NetworkImage(profileImageUrl)
                          : AssetImage(
                          'assets/profile/profile_picture.png'), // Replace with your profile image
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    name,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 22,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 80),
              // Add some padding on the right to balance the layout
            ],
          ),
        ),
      )
    ];
  }
}
