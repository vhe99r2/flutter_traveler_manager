import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/constant/colors.dart';
import 'package:tmo/core/constant/images.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/featuers/profile/presentation/pages/personal_information_screen.dart';
import 'package:tmo/featuers/profile/presentation/pages/profile_photo_screen.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/tab_bar_section_header.dart';
import '../../../../widgets/tab_bar_section_tile.dart';
import '../../../../widgets/tab_bar_section_tile_delete.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../signin/presentation/pages/signin_screen.dart';
import '../bloc/profile_bloc.dart';
import 'email_password_screen.dart';

class ProfileScreen extends StatefulWidget {
  static const String name = "Profile";

  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  bool clearText = false;
  TextEditingController controller = TextEditingController();
  String name = "";
  String profileImageUrl = "";
  String bannerImageUrl = "";

  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(GetOrganizationDataEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileBloc, ProfileState>(
      listener: (context, state) {
        EasyLoading.dismiss();
        if (state is ChangePasswordProgress) {
          EasyLoading.show(status: "Loading...");
        } else if (state is GetProfileDataState) {
          name = "${state.details.userInfo?.consumerDetails?.firstName ?? ''} ${state.details.userInfo?.consumerDetails?.lastName ?? ''}";
          profileImageUrl = state.details.userInfo?.consumerDetails?.profileImage ?? "";
          bannerImageUrl = state.details.userInfo?.consumerDetails?.bannerImage ?? "";
        }else if(state is ProfileUpdateSuccessState){
          context.read<ProfileBloc>().add(GetOrganizationDataEvent());
          EasyLoading.showSuccess('profile_updated_successfully'.tr());
        } else if (state is ChangePasswordFailureState) {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBarNoInternet(context);
          }
        } else if (state is SignoutSuccessState) {
            BlocProvider.of<BottomNavigationBloc>(context)
                .add(CheckUserLogOutEvent());
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios, color: Colors.blue, size: 18),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            title: Text(
              'label_header_profile'.tr(), // Replace with your actual screen name
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            centerTitle: true,
          ),
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
5.heightBox,
                      // Profile options section
                      TabBarSectionTile(
                        notificationCount: 0,
                        text: "label_header_profile".tr(),
                        onTap: (value) {
                          context.pushNamed(ProfilePhotoScreen.name,
                              queryParameters: {
                                "userName": context.read<ProfileBloc>().userName
                              });
                        },
                      ),
                      const SizedBox(height: 3),

                      TabBarSectionTile(
                        notificationCount: 0,
                        text: "label_header_personal_information".tr(),
                        onTap: (value) {
                          context.pushNamed(PersonalInformationScreen.name);
                        },
                      ),
                      const SizedBox(height: 3),

                      TabBarSectionTile(
                        notificationCount: 0,
                        text: "label_email_password".tr(),
                        onTap: (value) {
                          context.pushNamed(EmailPasswordScreen.name,
                              queryParameters: {
                                "email": context.read<ProfileBloc>().email
                              });
                        },
                      ),
                      const SizedBox(height: 3),

                      TabBarSectionTile(
                        notificationCount: 0,
                        text: "label_sign_out".tr(),
                        onTap: (value) {
                          _signOut();
                        },
                      ),

                      const SizedBox(height: 3),

                      TabBarSectionTileDelete(
                        text: "delete_account".tr(),
                        onTap: (value) {
                          _deleteAccount();
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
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
    final shouldSignOut = await showLogoutConfirmationDialog(context);
    if (shouldSignOut == true) {
      context.read<BottomNavigationBloc>().isUpdateProfileHomeRefresh = true;
      context.read<BottomNavigationBloc>().isUpdateProfileMeRefresh = true;
     context.read<ProfileBloc>().add(SignoutEvent());
    }
  }

  Future<void> _deleteAccount() async {
    final shouldSignOut = await showDeleteConfirmationDialog(context);
    if (shouldSignOut == true) {
     context.read<ProfileBloc>().add(DeleteAccountEvent());
    }
  }

}