import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:tmo_institution/core/constant/colors.dart';
import 'package:tmo_institution/widgets/input_form_button.dart';
import 'package:tmo_institution/widgets/input_text_form_field.dart';

class LoginCredentialScreen extends StatelessWidget {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  LoginCredentialScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "which_login_credential_do_you_need".tr(),
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontSize: 28, fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 100),
          InputTextFormField(
            controller: usernameController,
            textInputAction: TextInputAction.next,
            hint: 'my_username'.tr(),
            // validation: validateEmail,
          ),
          const SizedBox(height: 30),
          InputTextFormField(
            controller: passwordController,
            textInputAction: TextInputAction.next,
            hint: 'my_password'.tr(),
            validation: (String? val) {
              if (val == null || val.isEmpty) {
                return 'validation_message_this_field_cannot_be_empty'.tr();
              }
              return null;
            },
          ),
          const SizedBox(height: 60),
          InputFormButton(
            color: kLightPrimaryColor,
            cornerRadius: 8.0,
            onClick: () {
              String username = usernameController.text;
              String password = passwordController.text;
              print('Username: $username');
              print('Password: $password');
            },
            titleText: 'btn_continue'.tr(),
          ),
        ],
      ),
    );
  }
}
