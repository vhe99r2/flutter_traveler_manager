import 'package:easy_localization/easy_localization.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/constant/colors.dart';
import 'package:tmo/core/extension/color_code_extension.dart';
import 'package:tmo/featuers/confirmOtp/presentation/pages/confrim_otp_screen.dart';
import 'package:tmo/featuers/recoverUsername/presentation/pages/recover_username_screen.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/input_form_button.dart';
import '../../../../widgets/input_text_form_field.dart';
import '../bloc/forget_password_bloc.dart';

class ForgotPasswordScreen extends StatefulWidget {
  static const String name = "ForgotPassword";

  const ForgotPasswordScreen({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String _value = "username";

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgetPasswordBloc, ForgetPasswordState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          if (state is ForgetPasswordLoading) {
            EasyLoading.show(status: 'Loading...');
          } else if (state is ApiCallSuccessState) {
            // EasyLoading.showSuccess(state.response.message!);
              context.goNamed(ConfirmOtpScreen.name,
                  queryParameters: {'email': emailController.text});

          } else if (state is ApiCallFailState) {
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
              iconTheme: Theme.of(context).iconTheme,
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
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 60,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 25.0),
                            child: Text("label_email_address_associated_account".tr(),
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                    fontSize: 26,
                                    fontWeight: FontWeight.w500)),
                          ),
                          const SizedBox(
                            height: 110,
                          ),
                          Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 8.0),
                            child: InputTextFormField(
                              controller: emailController,
                              textInputAction: TextInputAction.next,
                              hint: 'hint_enter_email'.tr(),
                              validation: (value) =>EmailValidator.validate(value!)?null:"valid_msg_forgot_email_address".tr(),
                            ),
                          ),
                          const SizedBox(
                            height: 100,
                          ),
                          InputFormButton(
                            color: kLightPrimaryColor,
                            onClick: () {
                              if (_formKey.currentState!.validate()) {
                                context
                                    .read<ForgetPasswordBloc>()
                                    .add(SubmitEmail(emailController.text));
                              }
                            },
                            titleText: 'btn_continue'.tr(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ))));
  }
}
