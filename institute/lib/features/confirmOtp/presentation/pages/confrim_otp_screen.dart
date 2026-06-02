import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
//import 'package:otp_text_field_v2/otp_field_v2.dart';
import 'package:tmo_institution/widgets/other_plugin/flutter_otp_text_field.dart';

import '../../../../core/constant/colors.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/input_form_button.dart';
import '../../../../widgets/input_text_form_field.dart';
import '../../../resetPassword/presentation/pages/reset_password_screen.dart';
import '../../domain/use_cases/confirm_otp_usecase.dart';
import '../bloc/confirm_otp_bloc.dart';

class ConfirmOtpScreen extends StatefulWidget {
  static const String name = "ConfirmOtp";
  final String email;

  const ConfirmOtpScreen({super.key, required this.email});

  @override
  State<ConfirmOtpScreen> createState() => _ConfirmOtpViewState(email: email);
}

class _ConfirmOtpViewState extends State<ConfirmOtpScreen> {
  final String email;

  _ConfirmOtpViewState({required this.email});

  final TextEditingController otpController = TextEditingController();
  bool clearText = false;
  final _formKey = GlobalKey<FormState>();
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

    return BlocListener<ConfirmOtpBloc, ConfirmOtpState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          if (state is ConfirmOtpLoading) {
            EasyLoading.show(status: 'Loading...'.tr());
          } else if (state is ConfirmOtpSuccess) {
            //  EasyLoading.showSuccess(state.response.message!);
            context.pushNamed(ResetPasswordScreen.name,
                queryParameters: {'email': email, 'otp': otpController.text});
          } else if (state is ResendOtpSuccess) {
            // showSnackBar(context, state.response.message!);
            context.pushNamed(ResetPasswordScreen.name,
                queryParameters: {'email': email, 'otp': otpController.text});
          } else if (state is ConfirmOtpFail) {
            setState(() {
              clearText = true; // This will clear the text after submission
            });
            if (state.failure is ExceptionFailure) {
              showSnackBar(context, state.failure.props.first.toString());
            } else if (state.failure is NetworkFailure) {
              showSnackBarNoInternet(
                context,
              );
            }
          }
        },
        child: Scaffold(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            appBar: AppBar(
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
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
                          //   clearText: true,
                          //   keyboardType: TextInputType.number,
                          //   borderColor: Theme.of(context).hintColor,
                          //   cursorColor:
                          //       Theme.of(context).textTheme.bodyLarge!.color!,
                          //   focusedBorderColor: Theme.of(context).hintColor,
                          //   //set to true to show as box or false to show as dash
                          //   showFieldAsBox: false,
                          //   //runs when a code is typed in
                          //   onCodeChanged: (String code) {
                          //     //handle validation or checks here
                          //   },
                          //   //runs when every textfield is filled
                          //   onSubmit: (String verificationCode) {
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
                                    .read<ConfirmOtpBloc>()
                                    .add(ConfirmOtp(ConfirmOtpParams(
                                      email: widget.email,
                                      passcode: pin,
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
                                context
                                    .read<ConfirmOtpBloc>()
                                    .add(ResendOtpEvent(
                                      widget.email,
                                    ));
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
}
