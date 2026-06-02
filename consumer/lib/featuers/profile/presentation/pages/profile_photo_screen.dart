import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import 'package:tmo/core/extension/number_extension.dart';

import '../../../../core/constant/images.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../domian/use_case/consumer_profile_update_usecase.dart';
import '../bloc/profile_bloc.dart';


class ProfilePhotoScreen extends StatefulWidget {
  static const String name = "ProfilePhototScreen";
     final String userName;
     ProfilePhotoScreen(this.userName);
  
  @override
  _ProfilePhotoScreenState createState() => _ProfilePhotoScreenState();
}

class _ProfilePhotoScreenState extends State<ProfilePhotoScreen> {
  File? profileImage;
  File? bannerImage;
  String? profileImageUrl=null;
  String? bannerImageUrl=null;
  String? fisrtName;
  String? lastName;
  String? countryName;
  String? language;
  bool isAnyThingUpdate = false;


  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(GetOrganizationDataEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileBloc,ProfileState>(
        listener: (context, state) {

          if(state is ChangePasswordProgress){
            EasyLoading.show(status: 'Loading...');
          }else if(state is ProfileUpdateSuccessState){
            EasyLoading.dismiss();
            context.read<BottomNavigationBloc>().isUpdateProfileHomeRefresh = true;
            context.read<BottomNavigationBloc>().isUpdateProfileMeRefresh = true;
            showSnackBar(context, "msg_profile_update_success".tr());
            context.pop();
          }else if(state is ChangePasswordFailureState){
            EasyLoading.dismiss();
            if (state.failure is ExceptionFailure) {
              showSnackBar(context, state.failure.props.first.toString());
            } else if (state.failure is NetworkFailure) {
            showSnackBarNoInternet(context);
            }
          }else{
            EasyLoading.dismiss();
          }
        },
        builder: (context, state) {
          if(state is GetProfileDataState){
            profileImageUrl=state.details.userInfo?.consumerDetails?.profileImage;
            bannerImageUrl=state.details.userInfo?.consumerDetails?.bannerImage;
            fisrtName=state.details.userInfo?.consumerDetails?.firstName;
            lastName=state.details.userInfo?.consumerDetails?.lastName;
            countryName=state.details.userInfo?.consumerDetails?.countryName;
           // language=state.details.userInfo?.consumerDetails?.language.toString();
          }
          else if(state is ChangePasswordFailureState){

          }else{

          }


    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(''),
        actions: [ TextButton(
          onPressed: () {
              context.read<ProfileBloc>().add(UpdateProfileDetailEvent(
                  ProfileUpdateParams(
                    filesBanner: bannerImage,
                    filesProfile:profileImage,
                    firstName: fisrtName,
                    lastName: lastName,
                    userName: null,
                    countryName: countryName,
                    language: null,
                  )
              ));
            print("click-->");
          },
          child: Text( 'site_crt_btn_text_update'.tr(),
              style: TextStyle(
                  color: Colors.blue,
                  fontSize: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.fontSize)),
        )],

      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
               Text(
                'label_select_profile_photo_banner'.tr(),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 15),
                textAlign: TextAlign.center,
              ),
              20.heightBox,
              Text(
                widget.userName,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),

              16.heightBox,

              buildImageButton('label_profile_photo'.tr(), profileImageUrl,profileImage, () => _pickImage(ImageSource.gallery, true)),

              16.heightBox,

              buildImageButton('label_banner_photo'.tr(), bannerImageUrl,bannerImage, () => _pickImage(ImageSource.gallery, false)),

              16.heightBox,
             // buildEditButton(),
            ],
          ),
        ),
      ),
    );
        });
  }

  Widget buildImageButton(String text,String? url ,File? image, VoidCallback onTap) {

    print("url--->${url}");
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        child:  image != null
            ? Center(
          child: Container(
            width: 80,
            height: 80,
            child: Image.file(
              image,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
        )
            : url!=null && url.isNotEmpty?  Center(
          child: Container(
              width: 80,
              height: 80,
              child: Image.network(url,fit: BoxFit.cover,width: double.infinity,)
          ),
        )  :Center(
          child: SvgPicture.asset(kProfileUpdate),
        ),
      ),
    );
  }

  Widget buildEditButton() {
    return GestureDetector(
      onTap: (){

      },
      child: Container(
        height: 50,
        child: Center(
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
          profileImage = File(pickedFile.path);
        } else {
          bannerImage = File(pickedFile.path);
        }
      });
    }
  }

}
