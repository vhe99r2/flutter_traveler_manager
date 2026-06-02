import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/widgets/input_text_form_field_with_bottom.dart';
import '../bloc/profile_bloc.dart';
import 'change_password_screen.dart';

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
    passwordController.text = "••••••••"; // mask password for display

    //  context.read<ProfileBloc>().add(GetOrganizationDataEvent());

  }
  @override
  Widget build(BuildContext context) {
    emailController.text=widget.email;
    return BlocConsumer<ProfileBloc,ProfileState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          if(state is ChangePasswordProgress){
            EasyLoading.show(status: 'Loading...');
          }else if(state is ChangePasswordFailureState){

          }else{

          }

        },
        builder: (context, state) {
          if(state is GetProfileDataState){
            emailController.text=state.details.userInfo!.email!;
          }else if(state is ChangePasswordFailureState){

          }else{

          }

          return Scaffold(
            appBar: AppBar(
              title: Text(
                'label_email_password'.tr(),
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              centerTitle: true,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            body: SafeArea(
              child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 0),
                  child: Column(
                children: [
                  buildItem(
                    'label_profile_email'.tr(),
                    emailController,
                    isEditable: false,
                  ),
                  3.heightBox,
                  buildItem(
                    'label_profile_password'.tr(),
                    passwordController,
                    isEditable: false,
                    onTap: () {
                      context.pushNamed(ChangePasswordScreen.name);
                    },
                    suffixWidget: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        "label_change".tr(),
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(color: Colors.blue),
                      ),
                    ),
                  ),
                ],
              )
            ),
            )
          );
        },
    );
  }

  /// Reusable Apple-style input row
  Widget buildItem(
      String title,
      TextEditingController controller, {
        bool isEditable = true,
        VoidCallback? onTap,
        Widget? suffixWidget,
      }) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return GestureDetector(
      onTap: isEditable ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Container(
            color: isLightMode
                ? const Color(0xFFF0F0F0)
                : const Color(0xFF202020),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                SizedBox(
                  width: 90,
                  child: Text(
                    title,
                    style: TextStyle(
                      color: const Color(0xFF8E8E93),
                      fontSize: 15,
                      fontFamily: "SF Ui Text",
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    controller.text,
                    style: TextStyle(
                      fontSize: 15,
                      fontFamily: "SF Ui Text",
                      color: isLightMode ? Colors.black : Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (suffixWidget != null) suffixWidget,
              ],
            ),
          ),
          const Divider(height: 1, thickness: 0.5),
        ],
      ),
    );
  }
}