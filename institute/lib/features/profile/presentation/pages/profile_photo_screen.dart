import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import 'package:tmo_institution/core/extension/number_extension.dart';

import '../../../../core/constant/images.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../domian/use_case/institute_profile_update_usecase.dart';
import '../bloc/profile_bloc.dart';

class ProfilePhotoScreen extends StatefulWidget {
  static const String name = "ProfilePhototScreen";

  const ProfilePhotoScreen({super.key});

  @override
  _ProfilePhotoScreenState createState() => _ProfilePhotoScreenState();
}

class _ProfilePhotoScreenState extends State<ProfilePhotoScreen> {
  File? profileImage;
  File? bannerImage;
  String? profileImageUrl;
  String? bannerImageUrl;
  bool isAnyThingUpdate = false;
  //String username = 'Zahir123';

  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(GetOrganizationDataEvent());
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, Object? result) async {
          if (didPop) {
            return;
          }
          if (isAnyThingUpdate) {
            await EditBackPopUp(context, () {
              context.read<BottomNavigationBloc>().isPageCollectionAddEdit =
                  false;
              context.pop();
            });
          } else {
            context.pop();
            context.read<BottomNavigationBloc>().isPageCollectionAddEdit =
                false;
          }
        },
        child:
            BlocConsumer<ProfileBloc, ProfileState>(listener: (context, state) {
          if (state is ChangePasswordProgress) {
            EasyLoading.show(status: "Loading...".tr());
          } else if (state is ChangePasswordFailureState) {
            EasyLoading.dismiss();
            try{
              if (state.failure is ExceptionFailure) {
                showSnackBar(context, state.failure.props.single.toString());
              } else if (state.failure is NetworkFailure) {
                showSnackBarNoInternet(context);
              } else {
                showSnackBar(context, state.failure.props.single.toString());
              }
            } catch (e) {
              print("error--->$e");
            }
            print("data-->${state.failure.props.single}");
          } else if (state is UpdateCuratorProfileDetailSuccess) {
            EasyLoading.dismiss();
            context.read<BottomNavigationBloc>().isPageCollectionAddEdit =
                false;
            context.read<BottomNavigationBloc>().isUpdateProfileHomeRefresh =
                true;
            context.read<BottomNavigationBloc>().isUpdateProfileMeRefresh =
                true;
            showSnackBar(context, "msg_profile_update_success".tr());
            context.pop();
          } else {}
        }, builder: (context, state) {
          if (state is GetProfileDataState) {
            profileImageUrl = state.details.organisationDetail?.profileImage;
            bannerImageUrl = state.details.organisationDetail?.bannerImage;
          }

          return Scaffold(
            appBar: AppBar(
              elevation: 0.0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios),
                onPressed: () {
                  if (isAnyThingUpdate) {
                    EditBackPopUp(context, () {
                      context
                          .read<BottomNavigationBloc>()
                          .isPageCollectionAddEdit = false;
                      context.pop();
                    });
                  } else {
                    context.pop();
                    context
                        .read<BottomNavigationBloc>()
                        .isPageCollectionAddEdit = false;
                  }
                },
              ),
              title: Text('label_header_my_photo'.tr(),
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(fontWeight: FontWeight.w700)),
              actions: [
                TextButton(
                  onPressed: () {
                    if (profileImage != null || bannerImage != null) {
                      context
                          .read<ProfileBloc>()
                          .add(UpdateCuratorProfile(ProfileUpdateParams(
                            filesProfile: profileImage,
                            filesBanner: bannerImage,
                            firstName: null,
                            lastName: null,
                            website: null,
                            industry: null,
                            companyName: null,
                            companySize: null,
                            organizationCollectionSize: null,
                            primaryUseOfApp: null,
                            roleOfAdmin: null,
                          )));
                    }
                  },
                  child: Text('site_crt_btn_text_update'.tr(),
                      style: TextStyle(
                          color: Colors.blue,
                          fontSize: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.fontSize)),
                )
              ],
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'label_select_profile_photo_banner'.tr(),
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(fontSize: 15),
                      textAlign: TextAlign.center,
                    ),
                    20.heightBox,
                    Text(
                      "",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),

                    16.heightBox,

                    buildImageButton(
                        'label_profile_photo'.tr(),
                        profileImageUrl,
                        profileImage,
                        () => _pickImage(ImageSource.gallery, true)),

                    16.heightBox,

                    buildImageButton(
                        'label_banner_photo'.tr(),
                        bannerImageUrl,
                        bannerImage,
                        () => _pickImage(ImageSource.gallery, false)),

                    16.heightBox,
                    // buildEditButton(),
                  ],
                ),
              ),
            ),
          );
        }));
  }

  Widget buildImageButton(
      String text, String? url, File? image, VoidCallback onTap) {
    print("url--->$url");
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 60,
        child: image != null
            ? Center(
                child: SizedBox(
                  width: 80,
                  height: 80,
                  child: Image.file(
                    image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              )
            : url != null
                ? Center(
                    child: SizedBox(
                        width: 80,
                        height: 80,
                        child: Image.network(
                          url,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        )),
                  )
                : Center(
                    child: SvgPicture.asset(kProfileUpdate),
                  ),
      ),
    );
  }

  Widget buildEditButton() {
    return GestureDetector(
      onTap: () {},
      child: SizedBox(
        height: 50,
        child: const Center(
          child: Icon(Icons.edit, color: Colors.grey),
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source, bool isProfile) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        if (isProfile) {
          profileImageUrl = null;
          profileImage = File(pickedFile.path);
          isAnyThingUpdate = true;
        } else {
          bannerImageUrl = null;
          bannerImage = File(pickedFile.path);
          isAnyThingUpdate = true;
        }
      });
      context.read<BottomNavigationBloc>().isPageCollectionAddEdit = true;
    }
  }
}
