import 'package:easy_localization/easy_localization.dart';
import 'package:email_validator/email_validator.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/constant/colors.dart';
import 'package:tmo/core/util/show_snackbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:oktoast/oktoast.dart';
import 'package:tmo/featuers/forgotPassword/presentation/pages/forget_password_screen.dart';
import 'package:tmo/featuers/signin/presentation/bloc/signin_bloc.dart';
import 'package:tmo/featuers/signup/presentation/pages/signup_screen.dart';
import 'package:tmo/featuers/verifyOtp/presentation/pages/verify_otp_screen.dart';
import '../../../../core/constant/images.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/services/media/media_service_interface.dart';
import '../../../../core/services/services_locator.dart' as di;
import '../../../../core/services/sharedPreference.dart';
import '../../../../core/util/validation_password_email.dart';
import '../../../../widgets/image_picker_action_sheet.dart';
import '../../../../widgets/input_form_button.dart';
import '../../../../widgets/input_password_text_form_field.dart';
import '../../../../widgets/input_text_form_field.dart';
import '../../domain/use_cases/sign_in_usecase.dart';
class SignInScreen extends StatefulWidget {
  static const String name="SignIn";
  const SignInScreen({Key? key}) : super(key: key);

  @override
  State<SignInScreen> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final MediaServiceInterface _mediaService = di.sl<MediaServiceInterface>();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignInBloc, SignInState>(
      listener: (context, state) {
        EasyLoading.dismiss();
        if (state is UserLoading) {
          EasyLoading.show(status: 'Loading...');
        } else if (state is UserLogged) {
          UserPreferences.saveUserEmail(emailController.text);

          //  EasyLoading.showSuccess(state.user.message);

          context.goNamed(VerifyOtpScreen.name,queryParameters: {'email':emailController.text,'password':passwordController.text, 'isFRomSignUpPage': 'false'});
          
          emailController.clear();
          passwordController.clear();
          // Navigator.of(context).pushNamedAndRemoveUntil(
          //   AppRouter.home,
          //   ModalRoute.withName(''),
          // );
        } else if (state is UserLoggedFail) {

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
        resizeToAvoidBottomInset: false,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Center(
    child: SingleChildScrollView(
    child: ConstrainedBox(
    constraints: BoxConstraints(
    minHeight: MediaQuery.of(context).size.height,
    ),
    child:Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(
            height: 20,
          ),
          Text(
            "label_welcome_back".tr(),
            style:Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 20),
            textAlign: TextAlign.start,
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            "label_sign_in_to_continue".tr(),
            style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 28),
            textAlign: TextAlign.center,
          ),

          const SizedBox(
            height: 70,
          ),
          AutofillGroup(
            child: Column(
              children: [
                InputTextFormField(
                  controller: emailController,
                  textInputAction: TextInputAction.next,
                  hint: 'label_profile_email'.tr(),
                  validation: (value) => EmailValidator.validate(value!) ? null : "valid_msg_email".tr(),
                  autofillHints: const [AutofillHints.email],
                ),
                const SizedBox(
                  height: 12,
                ),
                InputPasswordTextFormField(
                  controller: passwordController,
                  textInputAction: TextInputAction.go,
                  hint: 'hint_password'.tr(),
                  isSecureField: true,
                  validation: validatePassword,
                  autofillHints: const [AutofillHints.password],
                  onFieldSubmitted: (_) {
                    if (_formKey.currentState!.validate()) {
                      context.read<SignInBloc>().add(SignInUser(SignInParams(
                            email: emailController.text,
                            password: passwordController.text,
                          )));
                    }
                  },
                ),
              ],
            ),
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
              child:  Text(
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
                context.read<SignInBloc>().add(SignInUser(SignInParams(
                  email: emailController.text,
                  password: passwordController.text,
                )
                )
                );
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
                  style:Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 18),
                ),

                const SizedBox(width: 5,),
                InkWell(
                  onTap: () {
                    context.goNamed(SignUpScreen.name);
                  },
                  child:  Text(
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
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    EasyLoading.dismiss();
    super.dispose();
  }
}
