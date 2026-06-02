import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import 'package:tmo/featuers/confirmOtp/presentation/bloc/confirm_otp_bloc.dart';
import 'package:tmo/featuers/resetPassword/presentation/pages/reset_password_screen.dart';

import '../../../../core/constant/colors.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/input_form_button.dart';
import '../../../../widgets/input_text_form_field.dart';
import '../../domain/use_cases/confirm_otp_usecase.dart';

class ConfirmOtpScreen extends StatefulWidget {
  static const String name = "ConfirmOtp";
  final String email;
  const ConfirmOtpScreen({Key? key, required this.email}) : super(key: key);

  @override
  State<ConfirmOtpScreen> createState() => _ConfirmOtpViewState(email: email);
}

class _ConfirmOtpViewState extends State<ConfirmOtpScreen> {
  final String email;
  bool clearText = false;
  _ConfirmOtpViewState({required this.email});
  final TextEditingController otpController = TextEditingController();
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
            EasyLoading.show(status: 'Loading...');
          } else if (state is ConfirmOtpSuccess) {
            EasyLoading.showSuccess(state.response.message!);
            context.goNamed(ResetPasswordScreen.name,
                queryParameters: {'email': email, 'otp': otpController.text});
          } else if (state is ResendOtpSuccess) {
            showSnackBar(context, state.response.message!);
          } else if (state is ConfirmOtpFail) {
            controller.clear();
            print("failure-->" + state.failure.props.first.toString());
            // showSnackBar(context, state.failure.props.first.toString());
            if (state.failure is ExceptionFailure) {
              showSnackBar(context, state.failure.props.first.toString());
            } else if (state.failure is NetworkFailure) {
              showSnackBarNoInternet(context);
            }
          }
        },
        child: Scaffold(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            appBar: AppBar(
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
                    child: Center(
                        child: SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: MediaQuery.of(context).size.height,
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const SizedBox(
                                height: 80,
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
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
                                "label_code_sent_you_via_sms".tr(),
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium
                                    ?.copyWith(fontSize: 22),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(
                                height: 30,
                              ),

                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0),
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
                              Text("label_didn't_received_text".tr(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(fontSize: 18)),
                              const SizedBox(
                                height: 20,
                              ),
                              Align(
                                alignment: Alignment.center,
                                child: InkWell(
                                  onTap: () {
                                    context
                                        .read<ConfirmOtpBloc>()
                                        .add(ResendOtpEvent(email));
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
                    ))))));
  }
}
