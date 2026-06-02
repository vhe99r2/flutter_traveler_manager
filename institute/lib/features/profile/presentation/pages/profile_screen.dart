import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/constant/colors.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tmo_institution/features/profile/presentation/pages/email_password_screen.dart';
import 'package:tmo_institution/features/profile/presentation/pages/personal_information_screen.dart';
import 'package:tmo_institution/features/profile/presentation/pages/profile_photo_screen.dart';

import '../../../../core/constant/images.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/tab_bar_section_tile.dart';
import '../../../../widgets/tab_bar_section_tile_delete.dart';
import '../../../../widgets/text_with_bottom_and_suffix.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../signin/presentation/pages/signin_screen.dart';

class ProfileScreen extends StatefulWidget {
  static const String name = "Profile";

  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  bool clearText = false;

  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(GetOrganizationDataEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          if (state is ChangePasswordProgress) {
            EasyLoading.show(status: "Loading...".tr());
          } else if (state is GetProfileDataState) {

          }else if (state is ChangePasswordFailureState) {
            if (state.failure is ExceptionFailure) {
              showSnackBar(context, state.failure.props.first.toString());
            } else if (state.failure is NetworkFailure) {
              showSnackBarNoInternet(context);
            }
          }else if (state is SignoutSuccessState) {
            _afterSignOut();
          }
        },
        child: Scaffold(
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
                'label_profile'.tr(), // Replace with your actual screen name
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              centerTitle: true,
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Column(
                  children: [
                    10.heightBox,
                    TabBarSectionTile(
                      text: "label_header_personal_information".tr(),
                      onTap: (value) async {
                        context.pushNamed(PersonalInformationScreen.name);
                      },
                    ),
                    5.heightBox,
                    TabBarSectionTile(
                      text: "label_header_my_photo".tr(),
                      onTap: (value) async {
                        context.pushNamed(ProfilePhotoScreen.name);
                      },
                    ),
                    5.heightBox,
                    TabBarSectionTile(
                      text: "email_and_password".tr(),
                      onTap: (value) async {
                        context.pushNamed(EmailPasswordScreen.name,
                            queryParameters: {
                              "email": context.read<ProfileBloc>().email
                            });
                      },
                    ),


                    5.heightBox,

                    TabBarSectionTileDelete(
                      text: "delete_account".tr(),
                      onTap: (value) {
                        _deleteAccount();
                      },
                    ),
                    5.heightBox,
                    TabBarSectionTile(
                      text: "label_sign_out".tr(),
                      onTap: (value) async {
                        _signOut();
                      },
                    ),
                  ],
                ),
              ),
            )));
  }
  Future<bool?> showLogoutConfirmationDialog(BuildContext context) {
    return showCupertinoDialog<bool>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text('label_sign_out'.tr()),
        content: Text('are_you_sure_you_want_to_sign_out'.tr()),
        actions: [
          CupertinoDialogAction(
            textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Colors.blue,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            child: Text('dialog_btn_cancel'.tr()),
            onPressed: () => Navigator.of(ctx).pop(false),
          ),
          CupertinoDialogAction(
            textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Colors.red,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            child: Text('dialog_btn_confirm'.tr()),
            onPressed: () => Navigator.of(ctx).pop(true),
          ),
        ],
      ),
    );
  }

  Future<bool?> showDeleteConfirmationDialog(BuildContext context) {
    return showCupertinoDialog<bool>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text('delete_account'.tr()),
        content: Text('are_you_sure_you_want_to_delete_your_account'.tr()),
        actions: [
          CupertinoDialogAction(
            textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Colors.blue,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            child: Text('dialog_btn_cancel'.tr()),
            onPressed: () => Navigator.of(ctx).pop(false),
          ),
          CupertinoDialogAction(
            textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Colors.red,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            child: Text('delete'.tr()),
            onPressed: () => Navigator.of(ctx).pop(true),
          ),
        ],
      ),
    );
  }


  Future<void> _signOut() async {
    // GoRouter.of(context).replaceNamed(SignInScreen.name);
    //   BlocProvider.of<BottomNavigationBloc>(context)
    //       .add(CheckUserLogOutEvent());
    // }
    final shouldSignOut = await showLogoutConfirmationDialog(context);
    if (shouldSignOut == true) {
      context.read<ProfileBloc>().add(SignoutEvent());
    }
  }

  Future<void> _afterSignOut() async {
      BlocProvider.of<BottomNavigationBloc>(context)
          .add(CheckUserLogOutEvent());
  }
  Future<void> _deleteAccount() async {
    final shouldSignOut = await showDeleteConfirmationDialog(context);
    if (shouldSignOut == true) {
        context.read<ProfileBloc>().add(DeleteAccountEvent());
    }
  }
}
