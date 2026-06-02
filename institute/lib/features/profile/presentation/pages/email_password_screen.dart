import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/profile/presentation/pages/change_password_screen.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/util/show_snackbar.dart';
import '../bloc/profile_bloc.dart';

class EmailPasswordScreen extends StatefulWidget {
  static const String name = "EmailPassword";
  final String email;
  const EmailPasswordScreen(this.email, {super.key});

  @override
  State<EmailPasswordScreen> createState() => _EmailPasswordScreenState();
}

class _EmailPasswordScreenState extends State<EmailPasswordScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    emailController.text = widget.email;
    passwordController.text = "**********";
    return BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is ChangePasswordFailureState) {
            if(state.failure is ExceptionFailure) {
              // Handle the failure case
              showSnackBar(context, state.failure.props.first.toString());
            } else if(state.failure is NetworkFailure){
              showSnackBarNoInternet(context);
            } else {
              showSnackBar(context, state.failure.props.first.toString());
            }
          }
        },
        builder: (context, state) {
          if (state is GetProfileDataState) {
          } else   {

          }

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
                  'email_and_password'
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
                      const EdgeInsets.symmetric(vertical: 20, horizontal: 2.0),
                  child: Column(
                    children: [
                      // InputTextFormFieldWithBottom(
                      //   controller: emailController,
                      //   textInputAction: TextInputAction.next,
                      //   prefixIcon: const Icon(Icons.mail_outline),
                      //   hint: "Email",
                      //   readOnly: true,
                      // ),

                      buildItem(
                        'lable_contact_email'.tr(),
                        emailController,
                        isEditable: false,
                      ),
                      8.heightBox,

                      buildItemSuffix(
                          "label_profile_password".tr(), passwordController,
                          isEditable: false, onTap: () {
                        context.pushNamed(ChangePasswordScreen.name);
                      })

                      // InputTextFormFieldWithBottom(
                      //   controller: passwordController,
                      //   textInputAction: TextInputAction.done,
                      //   prefixIcon: const Icon(Icons.lock_outline),
                      //   isSecureField: true,
                      //   hint: "Password",
                      //   readOnly: true,
                      //   suffixWidget: Padding(
                      //     padding: const EdgeInsets.symmetric(
                      //         vertical: 8, horizontal: 4.0),
                      //     child: Text(
                      //       "Change",
                      //       style: Theme.of(context)
                      //           .textTheme
                      //           .labelMedium
                      //           ?.copyWith(color: Colors.blue),
                      //     ),
                      //   ),
                      //   onSuffixTap: () {
                      //     print("Suffix tapped");
                      //     // Add your logic here
                      //     context.pushNamed(ChangePasswordScreen.name);
                      //   },
                      // )
                    ],
                  ),
                ),
              ));
        });
  }

  Widget buildItem(String title, TextEditingController editingController,
      {bool isEditable = true,
      VoidCallback? onTap,
      bool isValidationCheck = true,
      bool showHintText = true}) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return GestureDetector(
      onTap: isEditable ? null : onTap, // Handle tap if not editable
      behavior: HitTestBehavior.opaque, // Ensures full area is touchable
      child: Column(
        children: [
          const SizedBox(height: 2),
          Container(
            color: isLightMode
                ? HexColor.fromHex("#F0F0F0")
                : HexColor.fromHex("#202020"),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 100, // Set the minimum width
                  ),
                  child: Text(
                    title,
                    style: TextStyle(
                      color: HexColor.fromHex("#8E8E93"),
                      fontSize: 15,
                      fontFamily: "SF Ui Text",
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: GestureDetector(
                    onTap: isEditable
                        ? null // Do nothing if editable
                        : onTap, // Trigger action if not editable
                    child: AbsorbPointer(
                      absorbing: !isEditable, // Absorb input if not editable
                      child: TextFormField(
                        style: TextStyle(
                          fontSize: 16,
                          color: isLightMode ? Colors.black : Colors.white,
                        ),
                        controller: editingController,
                        maxLength: isEditable ? 75 : 150,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(0.0),
                          isDense: true,
                          fillColor: Colors.transparent,
                          filled: true,
                          hintText: showHintText
                              ? isEditable
                                  ? "label_hint_enter_text_here".tr()
                                  : "label_hint_select".tr(args: [title])
                              : "",
                          hintStyle: TextStyle(
                            color: HexColor.fromHex("#8E8E93"),
                            fontSize: 15,
                            fontFamily: "SF Ui Text",
                          ),
                          // Ensure the field is filled
                          border: InputBorder.none,
                          // Removes the border
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          counterText: '',
                        ),
                        validator: (String? value) {
                          if (isValidationCheck) {
                            if (value == null || value.trim().isEmpty) {
                              return 'validation_message_this_field_cannot_be_empty'
                                  .tr();
                            }
                          }
                          return null;
                        },

                        onChanged: (String? value) {},

                        onTapOutside: (PointerDownEvent event) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                        readOnly:
                            !isEditable, // Make TextField non-editable if needed
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildItemSuffix(String title, TextEditingController editingController,
      {bool isEditable = true,
      VoidCallback? onTap,
      bool isValidationCheck = true,
      bool showHintText = true}) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return GestureDetector(
      onTap: () {}, // Handle tap if not editable
      behavior: HitTestBehavior.opaque, // Ensures full area is touchable
      child: Column(
        children: [
          const SizedBox(height: 2),
          Container(
            color: isLightMode
                ? HexColor.fromHex("#F0F0F0")
                : HexColor.fromHex("#202020"),
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 100, // Set the minimum width
                  ),
                  child: Text(
                    title,
                    style: TextStyle(
                      color: HexColor.fromHex("#8E8E93"),
                      fontSize: 15,
                      fontFamily: "SF Ui Text",
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: GestureDetector(
                    onTap: isEditable
                        ? null
                        : onTap, // Trigger action if not editable
                    child: AbsorbPointer(
                      absorbing: !isEditable, // Absorb input if not editable
                      child: TextFormField(
                        style: TextStyle(
                          fontSize: 16,
                          color: isLightMode ? Colors.black : Colors.white,
                        ),
                        obscureText: true,
                        controller: editingController,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(0.0),
                          isDense: true,
                          fillColor: Colors.transparent,
                          filled: true,
                          suffix: TextButton(
                            onPressed: onTap,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4.0),
                              child: Text(
                                "txt_change".tr(),
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium
                                    ?.copyWith(
                                        color: HexColor.fromHex("#007AFF"),
                                        fontSize: 15),
                              ),
                            ),
                          ),
                          hintStyle: TextStyle(
                            color: HexColor.fromHex("#8E8E93"),
                            fontSize: 15,
                            fontFamily: "SF Ui Text",
                          ),
                          // Ensure the field is filled
                          border: InputBorder.none,
                          // Removes the border
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          counterText: '',
                        ),
                        validator: (String? value) {
                          if (isValidationCheck) {
                            if (value == null || value.trim().isEmpty) {
                              return 'validation_message_this_field_cannot_be_empty'
                                  .tr();
                            }
                          }
                          return null;
                        },

                        onChanged: (String? value) {},

                        onTapOutside: (PointerDownEvent event) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                        readOnly: !isEditable,
                        // Make TextField non-editable if needed
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
