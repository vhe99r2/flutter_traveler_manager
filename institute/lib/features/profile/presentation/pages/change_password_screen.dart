import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/profile/presentation/bloc/profile_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/input_text_form_field_with_bottom.dart';

class ChangePasswordScreen extends StatefulWidget {
  static const String name = "ChangePassword";

  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  TextEditingController currentPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  String? validatePassword(String? value) {
    String pattern =
        r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*#?&.])[A-Za-z\d@$!%*#?&.]{8,}$';
    RegExp regExp = RegExp(pattern);
    if (value == null || value.isEmpty) {
      return 'valid_msg_password_required'.tr();
    } else if (!regExp.hasMatch(value)) {
      return 'valid_msg_password_min_length_special_char'.tr();
    }
    return null;
  }

  String? validateConfirmPassword(String? value) {
    String pattern =
        r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*#?&.])[A-Za-z\d@$!%*#?&.]{8,}$';
    RegExp regExp = RegExp(pattern);
    if (value == null || value.isEmpty) {
      return 'valid_msg_password_required'.tr();
    } else if (value != newPasswordController.value.text) {
      return 'valid_msg_password_confirm_match'.tr();
    }
    return null;
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state is ChangePasswordProgress) {
          // EasyLoading.
        } else if (state is ChangePasswordSuccessState) {
          context.pop();
        } else if (state is ChangePasswordFailureState) {
          if(state.failure is ExceptionFailure) {
            // Handle the failure case
            showSnackBar(context, state.failure.props.first.toString());
          } else if(state.failure is NetworkFailure) {
            showSnackBarNoInternet(context);
          } else {
            showSnackBar(context, state.failure.props.first.toString());
          }
        }
      },
      builder: (context, state) {
        return Scaffold(
            appBar: AppBar(
              backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
              leading: IconButton(
                icon: Icon(Icons.arrow_back,
                    color: Theme.of(context).iconTheme.color),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              title: Text(
                'label_header_change_password'
                    .tr(), // Replace with your actual screen name
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              centerTitle: true,
            ),
            body: SafeArea(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          InputTextFormFieldWithBottom(
                            controller: currentPasswordController,
                            textInputAction: TextInputAction.next,
                            prefixIcon: const Icon(Icons.lock_outline),
                            isSecureField: true,
                            validation: validatePassword,
                            hint: "hint_current_password".tr(),
                          ),
                          20.heightBox,
                          InputTextFormFieldWithBottom(
                            controller: newPasswordController,
                            textInputAction: TextInputAction.next,
                            prefixIcon: const Icon(Icons.lock_outline),
                            isSecureField: true,
                            validation: validatePassword,
                            hint: "hint_new_password".tr(),
                          ),
                          20.heightBox,
                          InputTextFormFieldWithBottom(
                            controller: confirmPasswordController,
                            textInputAction: TextInputAction.done,
                            isSecureField: true,
                            prefixIcon: const Icon(Icons.lock_outline),
                            hint: "hint_confirm_password".tr(),
                            validation: validateConfirmPassword,
                            onFieldSubmitted: (_) {
                              if (_formKey.currentState!.validate()) {
                                context.read<ProfileBloc>().add(
                                    ChangePasswordEvent(
                                        oldPassword:
                                            currentPasswordController
                                                .value.text
                                                .trim()
                                                .toString(),
                                        newPassword: newPasswordController
                                            .value.text
                                            .trim()
                                            .toString()));
                              }
                            },
                          )
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 8.0, horizontal: 12.0),
                            child: Text(
                              "cancel".tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(color: Colors.blue),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            //Navigator.of(context).pop();
                            if (_formKey.currentState!.validate()) {
                              context.read<ProfileBloc>().add(
                                  ChangePasswordEvent(
                                      oldPassword: currentPasswordController
                                          .value.text
                                          .trim()
                                          .toString(),
                                      newPassword: newPasswordController
                                          .value.text
                                          .trim()
                                          .toString()));
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 8.0, horizontal: 12.0),
                            child: Text(
                              "btn_save".tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(color: Colors.blue),
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ));
      },
    );
  }
}
