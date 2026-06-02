import 'package:easy_localization/easy_localization.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/constant/colors.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/input_form_button.dart';
import '../../../../widgets/input_text_form_field.dart';
import '../../../confirmOtp/presentation/pages/confrim_otp_screen.dart';
import '../bloc/forget_password_bloc.dart';

class ForgotPasswordScreen extends StatefulWidget {
  static const String name = "ForgotPassword";
  const ForgotPasswordScreen({super.key});
  @override
  State<StatefulWidget> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final String _value = "password";
  @override
  Widget build(BuildContext context) {
    String? validateEmail(String? value) {
      const pattern = r"(?:[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'"
          r'*+/=?^_`{|}~-]+)*|"(?:[\x01-\x08\x0b\x0c\x0e-\x1f\x21\x23-\x5b\x5d-'
          r'\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])*")@(?:(?:[a-z0-9](?:[a-z0-9-]*'
          r'[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?|\[(?:(?:(2(5[0-5]|[0-4]'
          r'[0-9])|1[0-9][0-9]|[1-9]?[0-9]))\.){3}(?:(2(5[0-5]|[0-4][0-9])|1[0-9]'
          r'[0-9]|[1-9]?[0-9])|[a-z0-9-]*[a-z0-9]:(?:[\x01-\x08\x0b\x0c\x0e-\x1f\'
          r'x21-\x5a\x53-\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])+)\])';
      final regex = RegExp(pattern);

      return value!.isEmpty || !regex.hasMatch(value)
          ? 'validation_msg_email'.tr()
          : null;
    }

    return BlocListener<ForgetPasswordBloc, ForgetPasswordState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          if (state is ForgetPasswordLoading) {
            EasyLoading.show(status: 'Loading...'.tr());
          } else if (state is ApiCallSuccessState) {
            showSnackBar(context, state.response.message!);
          } else if (state is ApiCallFailState) {

            try{
              if(state.failure is ExceptionFailure) {
                showSnackBar(context, state.failure.props.first.toString());
              } else if (state.failure is ServerFailure) {
                showSnackBar(context, state.failure.props.first.toString());
              } else if (state.failure is CacheFailure) {
                showSnackBar(context, state.failure.props.first.toString());
              } else {
                showSnackBar(context, "Something went wrong");
              }

            } catch (e) {
              print("error-->$e");
            }

            print("failure-->${state.failure.props.first}");
           // EasyLoading.showError(state.failure.props.first.toString());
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
                          const SizedBox(
                            height: 60,
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 25.0),
                            child: Text(
                                "label_email_associated_with_your_account".tr(),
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
                              hint: 'hint_contact_email'.tr(),
                              validation: (value) =>
                                  EmailValidator.validate(value!)
                                      ? null
                                      : "validation_msg_email".tr(),
                            ),
                          ),
                          const SizedBox(
                            height: 100,
                          ),
                          InputFormButton(
                            color: kLightPrimaryColor,
                            onClick: () {
                              if (_formKey.currentState!.validate()) {
                                // context
                                //     .read<ForgetPasswordBloc>()
                                //     .add(SubmitEmail(emailController.text));
                                context.goNamed(ConfirmOtpScreen.name,
                                    queryParameters: {
                                      'email': emailController.text
                                    });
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
