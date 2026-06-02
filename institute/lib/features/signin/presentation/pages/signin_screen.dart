import 'package:easy_localization/easy_localization.dart';
import 'package:email_validator/email_validator.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/constant/colors.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/util/show_snackbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:oktoast/oktoast.dart';
import 'package:tmo_institution/features/dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../../core/constant/images.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/services/media/media_service_interface.dart';
import '../../../../core/services/services_locator.dart' as di;
import '../../../../widgets/image_picker_action_sheet.dart';
import '../../../../widgets/input_form_button.dart';
import '../../../../widgets/input_password_text_form_field.dart';
import '../../../../widgets/input_text_form_field.dart';
import '../../../Email_verification/presentation/pages/email_verification_screen.dart';
import '../../../forgotPassword/presentation/pages/forget_password_screen.dart';
import '../../../signup/presentation/pages/signup_screen.dart';
import '../../../verifyOtp/presentation/pages/verify_otp_screen.dart';
import '../../domain/use_cases/sign_in_usecase.dart';
import '../bloc/signin_bloc.dart';

class SignInScreen extends StatefulWidget {
  static const String name = "SignIn";
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final MediaServiceInterface _mediaService = di.sl<MediaServiceInterface>();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    EasyLoading.dismiss();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignInBloc, SignInState>(
      listener: (context, state) {
        EasyLoading.dismiss();
        if (state is UserLoading) {
          EasyLoading.instance
            ..backgroundColor = Theme.of(context).dialogBackgroundColor
            ..progressColor =
                Theme.of(context).dialogTheme.contentTextStyle?.color
            ..indicatorColor =
                Theme.of(context).dialogTheme.contentTextStyle?.color
            ..textColor = Theme.of(context).dialogTheme.contentTextStyle?.color;
          EasyLoading.show(status: 'Loading...'.tr());

        }
        else if (state is UserLogged) {
          // EasyLoading.showSuccess(state.user.message);
          context.pushNamed(VerifyOtpScreen.name, queryParameters: {
            'email': emailController.text,
            'password': passwordController.text
          });

          emailController.text = "";
          passwordController.text = "";
          //context.go("/explore");

        } else if (state is UserLoggedFail) {
          print(state.failure.props.first.toString());
         if(state.failure.props.first.toString() == "Email is not verified"){
           context.goNamed(EmailVerificationScreen.name,
               queryParameters: {'email': emailController.text, 'isResend': 'true'});
         }
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());

            //EasyLoading.showError(state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBarNoInternet(context);

          }
        }
      },
      child: Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          body: SafeArea(
              child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Center(
                    child: SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: MediaQuery.of(context).size.height * 0.9,
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(
                                height: 50,
                              ),
                              Text(
                                "label_welcome_back".tr(),
                                style: Theme.of(context)
                                    .textTheme
                                    .displayLarge
                                    ?.copyWith(fontSize: 34),
                                textAlign: TextAlign.start,
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                "label_sign_in_to_continue".tr(),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(fontSize: 24),
                                textAlign: TextAlign.start,
                              ),
                              const SizedBox(
                                height: 30,
                              ),


                              InputTextFormField(
                                controller: emailController,
                                textInputAction: TextInputAction.next,
                                hint: 'lable_contact_email'.tr(),
                                validation: (value) =>
                                    EmailValidator.validate(value!)
                                        ? null
                                        : "valid_msg_email".tr(),
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              InputPasswordTextFormField(
                                controller: passwordController,
                                textInputAction: TextInputAction.go,
                                hint: 'label_profile_password'.tr(),
                                isSecureField: true,
                                validation: (String? val) {
                                  if (val == null || val.isEmpty) {
                                    return 'validation_message_this_field_cannot_be_empty'
                                        .tr();
                                  } else if (val.length < 8) {
                                    return 'valid_msg_password'.tr();
                                  }
                                  return null;
                                },
                                onFieldSubmitted: (_) {
                                  if (_formKey.currentState!.validate()) {
                                    context
                                        .read<SignInBloc>()
                                        .add(SignInUser(SignInParams(
                                          email: emailController.text,
                                          password: passwordController.text,
                                        )));
                                    FocusScope.of(context).unfocus();
                                  }
                                },
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: InkWell(
                                  onTap: () {
                                    context.goNamed(ForgotPasswordScreen.name);
                                  },
                                  child: Text(
                                    'label_forget_login_details'.tr(),
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: HexColor.fromHex("#69A8FF"),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 60,
                              ),
                              InputFormButton(
                                color: kLightPrimaryColor,
                                cornerRadius: 8.0,
                                onClick: () {
                                  if (_formKey.currentState!.validate()) {
                                    context
                                        .read<SignInBloc>()
                                        .add(SignInUser(SignInParams(
                                          email: emailController.text,
                                          password: passwordController.text,
                                        )));
                                  }

                                  // BlocProvider.of<BottomNavigationBloc>(context).add(AfterLoginEvent());
                                },
                                titleText: 'btn_login'.tr(),
                              ),
                              const SizedBox(
                                height: 50,
                              ),
                              Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'label_do_not_have_account_yet'.tr(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(fontSize: 18),
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    InkWell(
                                      onTap: () {
                                        context.goNamed(SignUpScreen.name);
                                      },
                                      child: Text(
                                        'label_create_account'.tr(),
                                        style: TextStyle(
                                          fontSize: 18,
                                          color: kLightPrimaryColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )))),
    );
  }
}
