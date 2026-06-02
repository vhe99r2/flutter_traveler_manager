import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tmo/core/constant/colors.dart';
import 'package:tmo/featuers/recoverUsername/presentation/bloc/recover_username_bloc.dart';
import 'package:tmo/widgets/input_form_button.dart';

class RecoverUsernameScreen extends StatefulWidget {
  var emailId = "Jane@museumone.org";
  static const String name="RecoverUsername";
   RecoverUsernameScreen({super.key});

  @override
  State<RecoverUsernameScreen> createState() => _RecoverUsernameScreenState();
}

class _RecoverUsernameScreenState extends State<RecoverUsernameScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RecoverUsernameBloc,RecoverUsernameState>(builder:(context, state) {

      return mainUi(context);
    },

        listener:  (context, state) {});
  }


  Widget mainUi(BuildContext context,){
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "label_header_recover_username".tr(),
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontSize: 30, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 80.0),
              Text(
                "label_see_email".tr(),
                style: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(fontSize: 26),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8.0),
              Text(
                "label_sent_to".tr(),
                style: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(fontSize: 26),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8.0),
              Text(
                widget.emailId,
                style: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(fontSize: 26),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 110.0),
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
                  "label_didn'nt_receiver_email".tr(),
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
                  'label_resend_email'.tr(),
                  style: TextStyle(
                    fontSize: 17.0,
                    color: Colors.blue,
                  ),
                ),
              ),
              SizedBox(height: 30.0),
            ],
          ),
        ),
      ),
    );;}
}
