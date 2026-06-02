import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tmo_institution/core/constant/colors.dart';
import 'package:tmo_institution/widgets/input_form_button.dart';

class ResetPasswordScreen extends StatelessWidget {
  ResetPasswordScreen({super.key});

  var emailId = "Jane@museumone.org";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "password_reset".tr(),
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontSize: 30, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 80.0),
              Text(
                "label_see_email".tr(),
                style: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(fontSize: 26),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8.0),
              Text(
                "label_sent_to".tr(),
                style: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(fontSize: 26),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8.0),
              Text(
                emailId,
                style: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(fontSize: 26),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 110.0),
              Padding(
                padding: const EdgeInsets.fromLTRB(30, 30, 30, 20),
                child: InputFormButton(
                  color: kLightPrimaryColor,
                  cornerRadius: 8.0,
                  onClick: () {},
                  titleText: 'btn_continue'.tr(),
                ),
              ),
              TextButton(
                onPressed: () {
                  // Add your resend email logic here
                },
                child: Text(
                  "label_didnot_receive_email".tr(),
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium
                      ?.copyWith(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ),
              // SizedBox(height: 8.0),
              TextButton(
                onPressed: () {
                  // Add your resend email logic here
                },
                child: Text(
                  'resend_the_email'.tr(),
                  style: const TextStyle(
                    fontSize: 17.0,
                    color: Colors.blue,
                  ),
                ),
              ),
              const SizedBox(height: 30.0),
            ],
          ),
        ),
      ),
    );
  }
}
