import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/featuers/resetPassword/domain/use_cases/Reset_password_usecase.dart';
import 'package:tmo/featuers/resetPassword/presentation/bloc/reset_password_bloc.dart';
import 'package:tmo/featuers/signin/presentation/pages/signin_screen.dart';
import 'package:tmo/widgets/input_password_text_form_field.dart';
import '../../../../core/constant/colors.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/input_form_button.dart';
import '../../../../widgets/input_text_form_field.dart';

class ResetPasswordScreen extends StatefulWidget {
  static const String name = "ResetPassword";
  final String email;
  final String otp;

  const ResetPasswordScreen(
      {super.key, required this.email, required this.otp});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  _ResetPasswordScreenState();

  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();

  String? validatePassword(String? value) {
    String pattern =
        r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*#?&])[A-Za-z\d@$!%*#?&]{8,}$';
    RegExp regExp = RegExp(pattern);
    if (value == null || value.isEmpty) {
      return 'valida_password_required'.tr();
    } else if (!regExp.hasMatch(value)) {
      return 'Password must be at least 8 characters, include an upper case letter,'
          'a number and a special character';
    }
    return null;
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ResetPasswordBloc, ResetPasswordState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          if (state is ResetPasswordLoadingState) {
            EasyLoading.show(status: 'Loading...');
          } else if (state is ResetPasswordSuccessState) {
            context.replaceNamed(SignInScreen.name);
            // EasyLoading.showSuccess(state.response.message!);
            // context.goNamed(ConfirmOtpScreen.name,queryParameters: {'email':email,'otp':otpController.text});
          } else if (state is ResetPasswordFail) {
            if (state.failure is ExceptionFailure) {
              showSnackBar(context, state.failure.props.first.toString());
            } else if (state.failure is NetworkFailure) {
             showSnackBarNoInternet(context);
            }
          }
        },
        child: Scaffold(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            // appBar: AppBar(
            //   leading: IconButton(
            //     icon: Icon(Icons.arrow_back),
            //     onPressed: () {
            //       Navigator.of(context).pop();
            //     },
            //   ),
            // ),
            body: SafeArea(
                child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Center(
                        child: SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: MediaQuery.of(context).size.height,
                        ),
                        child: Form(
                          key: _formKey,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.vertical,
                            // Add this widget
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                SizedBox(
                                  height: 110,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  child: Text(
                                    "label_create_a_new_password_below".tr(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                            fontSize: 26,
                                            fontWeight: FontWeight.w500),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                const SizedBox(
                                  height: 110,
                                ),
                                InputPasswordTextFormField(
                                  controller: newPasswordController,
                                  textInputAction: TextInputAction.go,
                                  hint: 'hint_new_password'.tr(),
                                  isSecureField: true,
                                  validation: validatePassword,
                                  onValidation: true,
                                ),
                                const SizedBox(
                                  height: 12,
                                ),
                                InputTextFormField(
                                  controller: confirmPasswordController,
                                  textInputAction: TextInputAction.go,
                                  hint: 'hint_confirm_password'.tr(),
                                  isSecureField: true,
                                  validation: validatePassword,
                                  onFieldSubmitted: (_) {
                                    if (_formKey.currentState!.validate()) {
                                      if (newPasswordController.text !=
                                          confirmPasswordController.text) {
                                        showSnackBar(context,
                                            "valida_password_miss_matched".tr());
                                      } else {
                                        context.read<ResetPasswordBloc>().add(
                                                ResetPasswordSubmitEvent(
                                                    ResetPasswordParams(
                                              email: widget.email,
                                              newPassword:
                                                  newPasswordController.text,
                                              otp: widget.otp,
                                            )));
                                      }
                                    }
                                  },
                                ),
                                const SizedBox(
                                  height: 80,
                                ),
                                InputFormButton(
                                  color: kLightPrimaryColor,
                                  onClick: () {
                                    if (_formKey.currentState!.validate()) {
                                      if (newPasswordController.text !=
                                          confirmPasswordController.text) {
                                        showSnackBar(context,
                                            "valida_password_miss_matched".tr());
                                      } else {
                                        context.read<ResetPasswordBloc>().add(
                                                ResetPasswordSubmitEvent(
                                                    ResetPasswordParams(
                                              email: widget.email,
                                              newPassword:
                                                  newPasswordController.text,
                                              otp: widget.otp,
                                            )));
                                      }
                                    }
                                  },
                                  titleText: 'btn_continue'.tr(),
                                ),
                                const SizedBox(
                                  height: 24,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ))))));
  }
}
