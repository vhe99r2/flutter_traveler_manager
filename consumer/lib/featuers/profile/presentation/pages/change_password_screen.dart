import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/core/util/show_snackbar.dart';

import '../../../../core/error/failures.dart';
import '../bloc/profile_bloc.dart';

class ChangePasswordScreen extends StatefulWidget {
  static const String name = "ChangePassword";
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final TextEditingController currentPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  String? validatePassword(String? value) {
    String pattern = r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*#?&])[A-Za-z\d@$!%*#?&]{8,}$';
    RegExp regExp = RegExp(pattern);
    if (value == null || value.isEmpty) {
      return 'valid_msg_password_required'.tr();
    } else if (!regExp.hasMatch(value)) {
      return 'valid_msg_password_min_length_special_char'.tr();
    }
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'valid_msg_password_required'.tr();
    } else if (value != newPasswordController.text) {
      return 'valid_msg_password_confirm_match'.tr();
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state is ChangePasswordProgress) {
          EasyLoading.show(status: 'loading'.tr());
        } else {
          EasyLoading.dismiss();
        }

        if (state is ChangePasswordSuccessState) {
          context.pop();
          showSnackBar(context, "label_password_change_successfully".tr());
        } else if (state is ChangePasswordFailureState) {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBarNoInternet(context);
          }
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () => context.pop(),
            ),
            title: Text(
              'label_header_change_password'.tr(),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            centerTitle: true,
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 0),
              child: Column(
                children: [
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        buildItem(
                          'hint_current_password'.tr(),
                          currentPasswordController,
                          hintText: 'enter_password'.tr(),
                          isEditable: true,
                          isValidationCheck: true,
                          maxLength: 30,
                          obscureText: true,
                          validator: validatePassword,
                        ),
                        3.heightBox,
                        buildItem(
                          'hint_new_password'.tr(),
                          newPasswordController,
                          hintText: 'enter_password'.tr(),
                          isEditable: true,
                          isValidationCheck: true,
                          maxLength: 30,
                          obscureText: true,
                          validator: validatePassword,
                        ),
                        3.heightBox,
                        buildItem(
                          'hint_confirm_password'.tr(),
                          confirmPasswordController,
                          hintText: 'enter_password'.tr(),
                          isEditable: true,
                          isValidationCheck: true,
                          maxLength: 30,
                          obscureText: true,
                          validator: validateConfirmPassword,
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () => context.pop(),
                        child: Text(
                          "dialog_btn_cancel".tr(),
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.blue),
                        ),
                      ),
                      TextButton(
                        onPressed: _submit,
                        child: Text(
                          "btn_save".tr(),
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<ProfileBloc>().add(
        ChangePasswordEvent(
          oldPassword: currentPasswordController.text.trim(),
          newPassword: newPasswordController.text.trim(),
        ),
      );
    }
  }

  Widget buildItem(
      String title,
      TextEditingController editingController, {
        required String hintText,
        bool isEditable = true,
        bool isValidationCheck = true,
        int maxLines = 1,
        int maxLength = 75,
        bool obscureText = false,
        String? Function(String?)? validator,
        VoidCallback? onTap,
        bool rightArrow = false,
      }) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return GestureDetector(
      onTap: isEditable ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          const SizedBox(height: 2),
          Container(
            color: isLightMode ? const Color(0xFFF0F0F0) : const Color(0xFF202020),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 100),
                  child: Text(
                    title,
                    style: TextStyle(
                      color: const Color(0xFF8E8E93),
                      fontSize: 15,
                      fontFamily: "SF Ui Text",
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: AbsorbPointer(
                    absorbing: !isEditable,
                    child: TextFormField(
                      controller: editingController,
                      obscureText: obscureText,
                      maxLines: maxLines,
                      maxLength: maxLength,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      style: TextStyle(
                        fontSize: 16,
                        color: isLightMode ? const Color(0xFFF0F0F0) : const Color(0xFF202020),
                      ),
                      decoration: InputDecoration(
                        hintText: hintText,
                        hintStyle: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                        contentPadding: EdgeInsets.zero,
                        isDense: true,
                        border: InputBorder.none,
                        counterText: '',
                      ),
                      validator: isValidationCheck
                          ? validator ??
                              (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'validation_message_this_field_cannot_be_empty'.tr();
                            }
                            return null;
                          }
                          : null,
                      onTapOutside: (_) => FocusScope.of(context).unfocus(),
                    ),
                  ),
                ),
                if (rightArrow)
                  Icon(Icons.arrow_forward_ios, size: 18, color: Theme.of(context).iconTheme.color),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
