import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/widgets/input_password_text_form_field.dart';
import '../../../../core/constant/colors.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../core/util/validation_password_email.dart';
import '../../../../widgets/input_form_button.dart';
import '../../../../widgets/input_text_form_field.dart';
import '../../../signin/presentation/pages/signin_screen.dart';
import '../../domain/use_cases/Reset_password_usecase.dart';
import '../bloc/reset_password_bloc.dart';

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

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ResetPasswordBloc, ResetPasswordState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          if (state is ResetPasswordLoadingState) {
            EasyLoading.show(status: 'Loading...'.tr());
          } else if (state is ResetPasswordSuccessState) {
            showSnackBar(context, "msg_password_change_success".tr());
            context.replaceNamed(SignInScreen.name);
          } else if (state is ResetPasswordFail) {
            print("failure-->${state.failure.props.first}");
            if(state.failure is ExceptionFailure) {
              // Handle the failure case
            showSnackBar(context, state.failure.props.first.toString());
          }else if(state.failure is NetworkFailure){
              showSnackBarNoInternet(context);
            }else{
              showSnackBar(context, state.failure.props.first.toString());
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
                    padding: const EdgeInsets.symmetric(horizontal: 20),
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
                                const SizedBox(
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
                                InputPasswordTextFormField(
                                  controller: confirmPasswordController,
                                  textInputAction: TextInputAction.go,
                                  hint: 'hint_confirm_password'.tr(),
                                  isSecureField: true,
                                  validation: validatePassword,
                                  onFieldSubmitted: (_) {
                                    if (_formKey.currentState!.validate()) {
                                      if (newPasswordController.text !=
                                          confirmPasswordController.text) {
                                        showSnackBar(
                                            context,
                                            "new_password_and_confirm_password_is_not_matched"
                                                .tr());
                                      } else {
                                        context.read<ResetPasswordBloc>().add(
                                                ResetPasswordSubmitEvent(
                                                    ResetPasswordParams(
                                              email: widget.email,
                                              newPassword:
                                                  newPasswordController.text,
                                            )));
                                      }
                                    }
                                  },
                                ),
                                const SizedBox(
                                  height: 24,
                                ),
                                InputFormButton(
                                  color: kLightPrimaryColor,
                                  onClick: () {
                                    if (_formKey.currentState!.validate()) {
                                      if (newPasswordController.text !=
                                          confirmPasswordController.text) {
                                        showSnackBar(
                                            context,
                                            "new_password_and_confirm_password_is_not_matched"
                                                .tr());
                                      } else {
                                        context.read<ResetPasswordBloc>().add(
                                                ResetPasswordSubmitEvent(
                                                    ResetPasswordParams(
                                              email: widget.email,
                                              newPassword:
                                                  newPasswordController.text,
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
