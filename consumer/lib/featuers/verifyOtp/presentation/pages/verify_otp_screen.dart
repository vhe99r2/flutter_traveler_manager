import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/featuers/explore/presentation/pages/explore_screen.dart';
import 'package:tmo/featuers/organization/presentation/pages/consume_home_screen.dart';
import 'package:tmo/featuers/verifyOtp/domain/use_cases/resend_otp_usecase.dart';
import 'package:tmo/featuers/verifyOtp/domain/use_cases/verify_otp_usecase.dart';
import 'package:tmo/featuers/verifyOtp/presentation/bloc/verify_otp_bloc.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/input_form_button.dart';
import '../../../../widgets/input_text_form_field.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../email_verification/presentation/pages/email_verification_screen.dart';
import '../../../forgotPassword/presentation/bloc/forget_password_bloc.dart';

class VerifyOtpScreen extends StatefulWidget {
  static const String name = "VerifyOtp";
  final String email;
  final String password;
  final bool isFRomSignUpPage;
  const VerifyOtpScreen(
      {Key? key,
      required this.email,
      required this.password,
      required this.isFRomSignUpPage})
      : super(key: key);

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpViewState();
}

class _VerifyOtpViewState extends State<VerifyOtpScreen> {
  final TextEditingController otpController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool clearText = false;
  final controller = TextEditingController();
  final focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    focusNode.requestFocus();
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
            EasyLoading.show(status: 'Loading...');
          } else if (state is VerifyOtpSuccess) {
            print("successfully");
            // EasyLoading.showSuccess("User Login success");
            if (widget.isFRomSignUpPage == false) {
              showSnackBar(context, "User login successful.");
              BlocProvider.of<BottomNavigationBloc>(context)
                  .add(OnTabClickEvent(0));
              BlocProvider.of<BottomNavigationBloc>(context).isUpdateProfileHomeRefresh=true;
              BlocProvider.of<BottomNavigationBloc>(context).isUpdateProfileMeRefresh=true;
              context.replaceNamed(ExploreScreen.name);
              BlocProvider.of<BottomNavigationBloc>(context)
                  .add(AfterLoginEvent());
            } else {
              context.replaceNamed(EmailVerificationScreen.name,
                  queryParameters: {'email': widget.email});
            }
          } else if (state is ResendVerifyOtpSuccess) {
            showSnackBar(context, state.responseResend.message);
          } else if (state is VerifyOtpFail) {
            controller.clear();
            if (state.failure is ExceptionFailure) {
              controller.clear();
              showSnackBar(context, state.failure.props.first.toString());
              if (state.failure.props.first.toString() ==
                  "Email is not verified") {
                context.replaceNamed(EmailVerificationScreen.name,
                    queryParameters: {'email': widget.email});
              }
            } else if (state.failure is NetworkFailure) {
              showSnackBarNoInternet(context);
            }
          }
        },
        child: Scaffold(
            appBar: AppBar(
              backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
              leading: IconButton(
                icon: Icon(Icons.arrow_back),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "label_two_factor_authentication".tr(),
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                  fontSize: 32, fontWeight: FontWeight.w500),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      20.heightBox,
                      Text(
                        "label_code_sent_you_via_sms".tr(),
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(fontSize: 22),
                        textAlign: TextAlign.center,
                      ),
                      30.heightBox,
                      // OtpTextField(
                      //   numberOfFields: 7,
                      //   keyboardType: TextInputType.number,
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
                      //           passcode: verificationCode.substring(0, 7),
                      //         )));
                      //   }, // end onSubmit
                      // ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
                                ? "valid_msg_enter_passcode".tr()
                                : null;
                          },
                          onCompleted: (pin) {
                            context
                                .read<VerifyOtpBloc>()
                                .add(VerifyOtp(VerifyOtpParams(
                                  email: widget.email,
                                  passcode: pin,
                                )));
                          },
                        ),
                      ),
                      70.heightBox,
                      Text("label_didn't_received_text".tr(),
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(fontSize: 18)),
                      20.heightBox,
                      Align(
                        alignment: Alignment.center,
                        child: InkWell(
                          onTap: () {
                            context.read<VerifyOtpBloc>().add(ResendOtpEvent(
                                ResendVerifyOtpParams(
                                    email: widget.email,
                                    password: widget.password)));
                          },
                          child: Text(
                            'label_resend_code'.tr(),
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
            )));
  }
}
