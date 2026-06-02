import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constant/colors.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/input_form_button.dart';
import '../../../signin/presentation/pages/signin_screen.dart';
import '../bloc/email_verification_bloc.dart';

class EmailVerificationScreen extends StatefulWidget {
  static const String name = "EmailVerification";
  String? emailId = "jane@museumone.org";
  EmailVerificationScreen({super.key, this.emailId});

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // Future.delayed(Duration(seconds: 3), () {
    //
    //   // Do something
    // });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<EmailVerificationBloc, EmailVerificationState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          if (state is EmailVerificationLoading) {
            EasyLoading.show(status: 'Loading...');
          } else if (state is EmailVerifySuccessState) {
            context.replaceNamed(SignInScreen.name);
            showSnackBar(context, state.response.message);
          } else if(state is ResendEmailSuccessState){
            showSnackBar(context, state.response.message);
          }
          else if (state is EmailVerificationFailureState) {
            if (state.failure is ExceptionFailure) {
              showSnackBar(context, state.failure.props.first.toString());
              //EasyLoading.showError(state.failure.props.first.toString());
            } else if(state.failure is NetworkFailure) {
              showSnackBarNoInternet(context);
              // showToast('No Internet Available', duration: Duration(seconds: 3),position: ToastPosition.bottom);
              // EasyLoading.showError("No Internet Available, Please check your internet connection");
            }
          }
        },
        child: Scaffold(
          body: SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "label_email_verification".tr(),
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
                        ?.copyWith(fontSize: 22),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.0),
                  Text(
                    "label_sent_to".tr(),
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium
                        ?.copyWith(fontSize: 22),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.0),
                  Text(
                    widget.emailId!,
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium
                        ?.copyWith(fontSize: 22),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 160.0),


                  InputFormButton(
                    color: kLightPrimaryColor,
                    cornerRadius: 8.0,
                    onClick: () {
                      context.read<EmailVerificationBloc>().add(EmailVerifyEvent(
                          widget.emailId!
                      )
                      );
                    },
                    titleText: 'btn_continue'.tr(),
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
                      context.read<EmailVerificationBloc>().add(ResendEmailEvent(
                       widget.emailId!
                      )
                      );
                    },
                    child: Text(
                      'btn_resent_verification_email'.tr(),
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium
                          ?.copyWith(fontSize: 16, color: kLightPrimaryColor),
                    ),
                  ),
                  SizedBox(height: 30.0),
                ],
              ),
            ),
          ),
        ));
  }
}
