import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import 'package:tmo_institution/core/services/user_session_service.dart';
import 'package:tmo_institution/features/explore/presentation/pages/explore_screen.dart';
import 'package:tmo_institution/features/organization/presentation/pages/organization_screen.dart';
import 'package:tmo_institution/features/profile/data/models/OrganisationDetail.dart';
import 'package:tmo_institution/features/verifyOtp/domain/use_cases/send_a_push_notification_usecase.dart';
import 'package:tmo_institution/widgets/other_plugin/flutter_otp_text_field.dart';

import '../../../../core/constant/colors.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/input_form_button.dart';
import '../../../../widgets/input_text_form_field.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../forgotPassword/presentation/bloc/forget_password_bloc.dart';
import '../../data/models/newResponse/OrganizationDetails.dart';
import '../../domain/use_cases/verify_otp_usecase.dart';
import '../bloc/verify_otp_bloc.dart';

class VerifyOtpScreen extends StatefulWidget {
  static const String name = "VerifyOtp";
  final String email;
  final String password;
  const VerifyOtpScreen(
      {super.key, required this.email, required this.password});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpViewState();
}

class _VerifyOtpViewState extends State<VerifyOtpScreen> {
  final _formKey = GlobalKey<FormState>();
  bool clearText = false;
  final controller = TextEditingController();
  final focusNode = FocusNode();
  String? fcmToken;

  @override
  void initState() {
    super.initState();
    // focusNode.requestFocus();
       getFcmToken();

  }
  void setIsRegional(bool isRegional,OrganizationDetails? organizationDetail) {
    GetIt.instance.get<UserSessionService>().isRegional = isRegional;
    GetIt.instance.get<UserSessionService>().organisationMemberName = null;
    GetIt.instance.get<UserSessionService>().organisationName = null;
    GetIt.instance.get<UserSessionService>().organisationProfileImage = null;
    GetIt.instance.get<UserSessionService>().organisationBannerImage = null;
    GetIt.instance.get<UserSessionService>().organisationHomeImage = null;
    GetIt.instance.get<UserSessionService>().organisationLogo = null;
    print("Regional ---->${isRegional}");
     print("Line 55 --->");
  }
  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontSize: 22, color: Theme.of(context).colorScheme.secondary),
      decoration: const BoxDecoration(),
    );

    final notFocusTheme = defaultPinTheme.copyWith(
        decoration: BoxDecoration(
            border: Border(
                bottom: BorderSide(
                    width: 2.0,
                    color: Theme.of(context).textTheme.labelMedium!.color!))));
    final cursor = Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 45,
          height: 3,
          decoration: BoxDecoration(
            color: Theme.of(context).textTheme.bodySmall?.color,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ],
    );
    final preFilledWidget = Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 56,
          height: 3,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ],
    );
    return BlocListener<VerifyOtpBloc, VerifyOtpState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          if (state is VerifyOtpLoading) {
            EasyLoading.show(status: 'Loading...'.tr());
          } else if (state is VerifyOtpSuccess) {
            // print("successfully");
            print("Successfully");
            print(state.response.data?.organizationDetails?.organizationType?.id);
            print(state.response.data?.organizationDetails?.organizationType?.name);
            print(state.response.data?.organizationDetails?.organizationType?.status);
            print(state.response.data?.organizationDetails?.organizationType?.isRegional);

            setIsRegional(state.response.data?.organizationDetails?.organizationType?.isRegional??false,state.response.data?.organizationDetails);

            // showSnackBar(context, "msg_user_login_success".tr());

            // Future.delayed(Duration(seconds: 1), () {
              // context.replaceNamed(ExploreScreen.name);
              context.goNamed(ExploreScreen.name);
              context.read<BottomNavigationBloc>().add(AfterLoginEvent());
              // BlocProvider.of<BottomNavigationBloc>(context)
              //     .add(AfterLoginEvent());
            // });
          } else if (state is VerifyOtpFail) {
            setState(() {
              clearText = true; // This will clear the text after submission
            });
            controller.clear();
            if (state.failure is ExceptionFailure) {
              showSnackBar(context, state.failure.props.first.toString());
            } else if (state.failure is NetworkFailure) {
              showSnackBarNoInternet(context);
            }
          }
        },
        child: Scaffold(
            appBar: AppBar(
              backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
              leading: IconButton(
                icon: Icon(Icons.arrow_back,
                    color: Theme.of(context).iconTheme.color),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ),
            body: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(
                            height: 70,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              "label_two_factor_authentication".tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                      fontSize: 32,
                                      fontWeight: FontWeight.w500),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text(
                            "label_your_authenticator_app".tr(),
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(fontSize: 22),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          // OtpTextField(
                          //   numberOfFields: 6,
                          //     clearText: clearText,
                          //     keyboardType:TextInputType.number,
                          //   borderColor: Theme.of(context).hintColor,
                          //   cursorColor:
                          //       Theme.of(context).textTheme.bodyLarge?.color,
                          //   focusedBorderColor: Theme.of(context).hintColor,
                          //   //set to true to show as box or false to show as dash
                          //   showFieldAsBox: false,
                          //   //runs when a code is typed in
                          //   onCodeChanged: (String code) {
                          //     //handle validation or checks here
                          //   },
                          //   //runs when every textfield is filled
                          //   onSubmit: (String verificationCode) {
                          //     context
                          //         .read<VerifyOtpBloc>()
                          //         .add(VerifyOtp(VerifyOtpParams(
                          //           email: widget.email,
                          //           password: widget.password,
                          //           passcode: verificationCode.substring(0, 6),
                          //         )));
                          //
                          //   }, // end onSubmit
                          // ),

                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Pinput(
                              length: 6,
                              pinAnimationType: PinAnimationType.slide,
                              controller: controller,
                              focusNode: focusNode,
                              focusedPinTheme: defaultPinTheme,
                              defaultPinTheme: notFocusTheme,
                              showCursor: true,
                              cursor: cursor,
                              preFilledWidget: preFilledWidget,
                              validator: (value) {
                                return value!.length < 6
                                    ? "valid_msg_confirm_passcode".tr()
                                    : null;
                              },
                              onCompleted: (pin) {
                                context
                                    .read<VerifyOtpBloc>()
                                    .add(VerifyOtp(VerifyOtpParams(
                                      email: widget.email,
                                      password: widget.password,
                                      passcode: pin,
                                     fcmToken: fcmToken??""
                                    )));
                              },
                            ),
                          ),
                          const SizedBox(
                            height: 70,
                          ),
                          Text("label_or".tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(fontSize: 18)),
                          const SizedBox(
                            height: 70,
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: InkWell(
                              onTap: () {
                                context.read<VerifyOtpBloc>().add(
                                        SendPushNotificationEvent(
                                            SendAPushParams(
                                      email: widget.email,
                                      password: widget.password,
                                              fcmToken: fcmToken??"",
                                              fcmDevice: Platform.isAndroid?"android":"ios"
                                    )));
                              },
                              child: Text(
                                'label_send_push_notification_authenticator_app'
                                    .tr(),
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                        fontSize: 18,
                                        color: HexColor.fromHex("#69A8FF")),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ))));
  }
  void getFcmToken() async {


    FirebaseMessaging messaging = FirebaseMessaging.instance;
    if (Platform.isIOS) {
      String? apnsToken =  await FirebaseMessaging.instance.getAPNSToken();
      print('APNs Token: $apnsToken');
      if (apnsToken != null) {
        fcmToken = apnsToken;
      }
    }else{
      FirebaseMessaging.instance.onTokenRefresh.listen((fcmToken) {
        print("Fcm token----->$fcmToken");
        fcmToken=fcmToken;
      }).onError((err) {
        // Error getting token.
      });
    }
  }
}
