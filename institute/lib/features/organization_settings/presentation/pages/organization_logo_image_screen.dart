import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/features/organization_settings/presentation/bloc/organization_setting_bloc.dart';
import 'package:tmo_institution/features/organization_settings/presentation/pages/crop_image_screen.dart';
import 'package:tmo_institution/widgets/collection/Image_picker_helper.dart';

import '../../../../core/constant/images.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../domain/use_cases/institute_home_banner_logo_upload_usecase.dart';

class OrganizationLogoImageScreen extends StatefulWidget {
  static const String name = "LogoScreenImage";

  const OrganizationLogoImageScreen({super.key});

  @override
  _OrganizationLogoScreenState createState() => _OrganizationLogoScreenState();
}

class _OrganizationLogoScreenState extends State<OrganizationLogoImageScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isEditMode = false;
  final TextEditingController _emailBodyText = TextEditingController();
  String? profileImageUrl = null;
  @override
  void initState() {
    super.initState();
    context.read<OrganizationSettingsBloc>().add(GetOrganizationDataEvent());
  }

  @override
  void dispose() {
    // context.read<SiteMessageViewBloc>().close(); // Dispose of the Bloc here
    EasyLoading.dismiss();
    super.dispose();
   // context.read<OrganizationSettingsBloc>().add(GetOrganizationDataEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationSettingsBloc, OrganizationSettingsState>(
      builder: (context, state) {
        print("State--->>");
        //EasyLoading.dismiss();
        // Show a loading indicator
        // EasyLoading.show(status: 'Loading...'.tr());
        if (state is OrganizationSettingLoading) {
          EasyLoading.show(status: 'Loading...'.tr());
        }else if (state is GetProfileDataState) {
          profileImageUrl = state.details.organisationDetail?.logoImage;
        }
        return Scaffold(
          body: SafeArea(
            child: Form(
              key: _formKey,
              child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).appBarTheme.backgroundColor,
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(12)),
                  ),
                  child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        customHeader(),
                        const SizedBox(height: 45),
                        buildImageButton(
                            context,
                            'label_profile_photo'.tr(),
                            profileImageUrl,
                            context
                                .read<OrganizationSettingsBloc>()
                                .bannerImage, () {
                          if (context
                                  .read<OrganizationSettingsBloc>()
                                  .bannerImage ==
                              null) {
                            setImage();
                          }
                        }),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(15, 0, 15, 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [

                              profileImageUrl!=null? TextButton(
                                onPressed: () {
                                  deletePopUp();
                                },
                                child: Text(
                                  'remove'.tr(),
                                  style: TextStyle(color: Colors.red),
                                ),
                              ):Container(),

                              // TextButton(
                              //   onPressed: () {
                              //     setImage();
                              //   },
                              //   child: Text(
                              //     (context
                              //                 .read<OrganizationSettingsBloc>()
                              //                 .bannerImage ==
                              //             null)
                              //         ? "label_home_add_image".tr()
                              //         : 'label_home_replace_image'.tr(),
                              //     style: const TextStyle(color: Colors.blue),
                              //   ),
                              // ),
                              TextButton(
                                onPressed: () {
                                  if(context
                                      .read<OrganizationSettingsBloc>()
                                      .bannerImage!=null){
                                    context.read<OrganizationSettingsBloc>().add(UploadHomeBannerLogoImage(HomeBannerImageLogoParams(filesLogo:context
                                        .read<OrganizationSettingsBloc>()
                                        .bannerImage,filesHomeBanner: null)));
                                  }
                                },
                                child: Text(
                                  'btn_save'.tr(),
                                  style: TextStyle(color: Colors.blue),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ])),
            ),
          ),
        );
      },
      listener: (context, state) async {
        EasyLoading.dismiss();
        if (state is UploadHomeBannerImageSuccess) {
          EasyLoading.dismiss();
         showSnackBar(context, "Image uploaded sucessfully");
          context.read<BottomNavigationBloc>().isUpdateProfileHomeRefresh =
              true;
              
          context.pop();
        }else if (state is DeleteHomeImageDataState) {
          EasyLoading.dismiss();
          showSnackBar(context, "Image removed sucessfully");
          context.read<BottomNavigationBloc>().isUpdateProfileHomeRefresh=true;
          context.pop();
        }
        else if (state is OrganizationSettingFail) {
          EasyLoading.dismiss();
          try {
            if (state.failure is ExceptionFailure) {
              showSnackBar(context, state.failure.props.first.toString());
              //EasyLoading.showError(state.failure.props.first.toString());
            } else if (state.failure is NetworkFailure) {
              showSnackBarNoInternet(context);
            } else if (state.failure is CacheFailure) {
              print(" CacheFailure no token");
            }else if(state.failure is AuthenticationFailure){
              showSnackBar(context, state.failure.props.first.toString());
              context.pop();
            }
          } catch (e) {
            print("Exception no token");
          }
        }
      },
    );
  }

  void  removeImage() {
    context.read<OrganizationSettingsBloc>().add(DeleteLogoImageEvent());
  }

  deletePopUp( ) {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('remove'.tr()),
        content: Text('remove_item_description'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              removeImage();
              Navigator.of(context).pop();
            },
            child: Text('remove'.tr()),
          ),
        ],
      ),
    );
  }

  setImage() {
    ImagePickerHelper().showActionSheet(context,
        onImagesSelected: (images) async {
      var cropImage = await context.pushNamed(CropImageScreen.name,
          extra: {"imageFile": images.first, "aspectRatio": 1.0});

      if (cropImage != null && cropImage is File) {
        context.read<OrganizationSettingsBloc>().bannerImage = cropImage;
        setState(() {});
      }
    });
  }

  Widget customHeader() {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          SizedBox(
            width: 80,
            child: TextButton(
                onPressed: () {
                  context.pop();
                },
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    const Positioned(
                      left: 0,
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: Colors.blue,
                        size: 18, // Adjust size as per your requirement
                      ),
                    ),
                    Positioned(
                      left: 14, // Offset text a bit to overlap with the icon
                      child: Text(
                        'btn_text_back'.tr(),
                        style: const TextStyle(
                          color: Colors.blue,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                )),
          ),
          Center(
            child: Text("label_logo_screen_image".tr()),
          ),
        ],
      ),
    );
  }
}

Widget buildImageButton(
    context, String text, String? url, File? image, VoidCallback onTap) {
  final bool isLightMode = Theme.of(context).brightness == Brightness.light;
  return GestureDetector(
    onTap: onTap,
    child: image != null
        ? Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Center(
              child: Image.file(
                image,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
        )
        : url != null
            ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Center(
                child: SizedBox(
                  child: Image.network(
                    url,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) {
                        return child;
                      }
                      return Skeletonizer(
                        enabled: true,
                          child: Container(
                            color: Colors.white,
                            height: 300,
                            width: 300,
                          ));
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[200],
                        child: const Center(
                          child: Icon(
                            Icons.broken_image_outlined,
                            size: 40,
                            color: Colors.grey,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            )
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        color: isLightMode ? Colors.black : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color:
                                isLightMode ? Colors.white60 : Colors.black26,
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          'label_home_add_image'.tr(),

                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
  );
}
