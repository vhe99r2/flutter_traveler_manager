import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:geocoding/geocoding.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteDataItems.dart';
import 'package:tmo_institution/features/sites/site_message/presentation/bloc/site_message_bloc.dart';
import 'package:tmo_institution/features/sites/site_message/presentation/bloc/site_message_event.dart';
import 'package:tmo_institution/features/sites/site_message/presentation/bloc/site_message_state.dart';
import 'package:tmo_institution/features/sites/site_review_item/presentation/pages/site_review_item_screen.dart';
import 'package:tmo_institution/widgets/site_create/site_create_bottom_dot_draft.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../../widgets/common_class.dart';
import '../../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../../explore/presentation/pages/explore_screen.dart';
import '../../../../organization/presentation/pages/organization_screen.dart';
import '../../../site_create/data/models/CreateSiteParams.dart';
import '../../../site_item/presentation/pages/site_item_screen.dart';

class SiteMessageViewScreen extends StatefulWidget {
  static const String name = "SiteMessageView";

  const SiteMessageViewScreen({super.key});

  @override
  _SiteMessageViewScreenState createState() => _SiteMessageViewScreenState();
}

class _SiteMessageViewScreenState extends State<SiteMessageViewScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isEditMode = false;
  bool isPausedMode = false;
  LatLng currentLatLng = LatLng(0, 0);
  final TextEditingController _thankYouMessage = TextEditingController();
  final TextEditingController _downloadableItemMessage = TextEditingController();

  @override
  void initState() {
    super.initState();
    _checkLocationPermission();
    context.read<SiteMessageBloc>().siteName = context.read<SiteMessageBloc>().paramsObj?.photoAlbumName ?? "";
    setEditData();
  }


  Future<void> _checkLocationPermission() async {
    if (await CommonClass.requestLocationPermission(context,
        showPopUp: false)) {
      fetchCurrentLocation();
    }
  }

  void fetchCurrentLocation() {
    print("Fetching current location...");
    context.read<SiteMessageBloc>().add(GetCurrentLocationItemEvent());
  }

  @override
  void dispose() {
    // context.read<SiteMessageViewBloc>().close(); // Dispose of the Bloc here
    EasyLoading.dismiss();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SiteMessageBloc, SiteMessageState>(
      builder: (context, state) {
        print("State--->>");
        EasyLoading.dismiss();
        if (state is SiteMessagePopupLoading) {
          // Show a loading indicator
          EasyLoading.show(status: 'Loading...'.tr());
        }
        return Scaffold(
          body: SafeArea(
            child: Form(
              key: _formKey,
              child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).appBarTheme.backgroundColor,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  ),
                  child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        customHeader(context),
                        const SizedBox(height: 15),
                        Center(
                          child: Text("please_customize_the_messages_that_will_appear_after_the_time_site_is_completed_you_may_also_use_our_default_messages".tr(),
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.normal),
                              textAlign: TextAlign.center),
                        ),
                        const SizedBox(height: 25),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                buildDescription(
                                    "thank_you_message".tr(),
                                    _thankYouMessage,
                                    140,
                                    "default_thank_you_message".tr()),
                                const SizedBox(height: 25),
                                buildDescription(
                                    "downloadable_item_message".tr(),
                                    _downloadableItemMessage,
                                    112,
                                    "default_download_message".tr()),
                              ],
                            ),
                          ),
                        ),
                        SiteCreateBottomDotDraft(
                            currentIndex: 4,
                            totalCount: 6,
                            isEdit: isEditMode,
                            onBack: () {
                              // Fill with default values if empty
                              String thankYouText = _thankYouMessage.text.trim().isEmpty
                                      ? "default_thank_you_message".tr()
                                      : _thankYouMessage.text;
                              String downloadableText = _downloadableItemMessage.text.trim().isEmpty
                                      ? "default_download_message".tr()
                                      : _downloadableItemMessage.text;

                              context.read<SiteMessageBloc>().paramsObj?.thankyouMessage = thankYouText;
                              context.read<SiteMessageBloc>().paramsObj?.downloadableMessage = downloadableText;
                              context.read<SiteMessageBloc>().paramsObj?.statusType = 3;
                              context.read<SiteMessageBloc>().paramsObj?.status = true;
                              context.read<SiteMessageBloc>().paramsObj?.isDraft = false;
                              if (isEditMode || (context.read<SiteMessageBloc>().paramsObj?.id ?? 0) != 0) {
                                isPausedMode = true;
                                context.read<SiteMessageBloc>().paramsObj?.statusType = 2;
                                context.read<SiteMessageBloc>().add(
                                    UpdateSiteMessageEvent(context.read<SiteMessageBloc>().paramsObj!));
                              } else {
                                isPausedMode = false;
                                context.read<SiteMessageBloc>().paramsObj?.isDraft = true;
                                context.read<SiteMessageBloc>().add(CreateSiteEvent(context.read<SiteMessageBloc>().paramsObj!));
                              }
                            },
                            onNext: () async {
                              isPausedMode = false;
                              if (_formKey.currentState!.validate()) {
                                // Fill with default values if empty
                                String thankYouText = _thankYouMessage.text.trim().isEmpty
                                        ? "default_thank_you_message".tr()
                                        : _thankYouMessage.text;
                                String downloadableText = _downloadableItemMessage.text.trim().isEmpty
                                        ? "default_download_message".tr()
                                        : _downloadableItemMessage.text;
print(context.read<SiteMessageBloc>().paramsObj?.toJson());
                                context.read<SiteMessageBloc>().paramsObj?.thankyouMessage = thankYouText;
                                context.read<SiteMessageBloc>().paramsObj?.downloadableMessage = downloadableText;
                                context.read<SiteMessageBloc>().paramsObj?.currentLatitude = currentLatLng.latitude;
                                context.read<SiteMessageBloc>().paramsObj?.currentLongitude = currentLatLng.longitude;
                                context.read<SiteMessageBloc>().paramsObj?.adultPrice = context.read<SiteMessageBloc>().paramsObj?.adultPrice ?? 0;
                                context.read<SiteMessageBloc>().paramsObj?.childPrice = context.read<SiteMessageBloc>().paramsObj?.childPrice ?? 0;
                                context.read<SiteMessageBloc>().paramsObj?.isFree = context.read<SiteMessageBloc>().paramsObj?.isFree;
                                context.read<SiteMessageBloc>().paramsObj?.statusType = 3;
                                context.read<SiteMessageBloc>().paramsObj?.status = true;
                                if ((context.read<SiteMessageBloc>().paramsObj!.albumLocation) == 0) {
                                  bool isTitleImageFound = false;
                                   for( CreateSiteOrganizationCollectionImages imageData in context.read<SiteMessageBloc>().paramsObj?.organizationCollectionImages ?? []) {
                                      if (imageData.isTitleImage?? false) {
                                        isTitleImageFound=true;
                                        context.read<SiteMessageBloc>().paramsObj?.albumLatitude = imageData.imageLatitude;
                                        context.read<SiteMessageBloc>().paramsObj?.albumLongitude = imageData.imageLongitude;
                                        break;
                                      }
                                    }
                                   if(!isTitleImageFound){
                                     context.read<SiteMessageBloc>().paramsObj?.albumLatitude = context.read<SiteMessageBloc>().paramsObj?.organizationCollectionImages?.first.imageLatitude;
                                     context.read<SiteMessageBloc>().paramsObj?.albumLongitude = context.read<SiteMessageBloc>().paramsObj?.organizationCollectionImages?.first.imageLongitude;
                                   }
                                }
                                context .read<SiteMessageBloc>() .paramsObj ?.isDraft = false;
                                if (isEditMode) {
                                  context.read<SiteMessageBloc>().add(
                                      UpdateSiteMessageEvent(context.read<SiteMessageBloc>().paramsObj!));
                                } else {
                                  context.read<SiteMessageBloc>().add(
                                      CreateSiteEvent(context.read<SiteMessageBloc>().paramsObj!));
                                }
                              }
                            }),
                      ])),
            ),
          ),
        );
      },
      listener: (context, state) async {
        if (state is SiteMessageUpdateDataSuccess) {
          if ((state.createdSiteDataItems?.photoAlbumName ?? "") == "") {
            showSnackBar(context, "fail_to_create_or_update_site".tr());
            return;
          }
          context.read<BottomNavigationBloc>().isPageCollectionAddEdit = false;
          if (isPausedMode) {
            backToSiteList();
            return;
          } else {
            print(state.createdSiteDataItems?.mainImage);
            context.read<SiteMessageBloc>().paramsObj?.id =
                state.createdSiteDataItems?.tmoSiteId;
            print( context.read<SiteMessageBloc>().paramsObj?.id);
            print("Data after update adult price   ${state.createdSiteDataItems?.adultPrice} ");
            print("Data after update child price   ${state.createdSiteDataItems?.childPrice} ");
            var data = await context.pushNamed(
              SiteReviewItemScreen.name,
              extra: state.createdSiteDataItems,
            );
            print(state.createdSiteDataItems?.toJson());
            if (data != null) {
             setDataAfterBack(state.createdSiteDataItems?.tmoSiteId);
            }
          }
        } else if (state is SiteMessagePopupFailure) {
          EasyLoading.dismiss();
          print("State--->> ${state.failure.props.first}");
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
            //EasyLoading.showError(state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context, "error_message_no_internet_available".tr());
          }
        } else if (state is SiteMessagePopupSuccess) {
          EasyLoading.dismiss();
          // Hide the loading indicator and show success message
          context.pop("Messaged");
        } else if (state is CreatedSiteDataSuccess) {
          context.read<BottomNavigationBloc>().isPageCollectionAddEdit = false;
          print(state.createdSiteDataItems.toString());
          context.read<SiteMessageBloc>().paramsObj?.id =
              state.createdSiteDataItems?.tmoSiteId;
          print("data ---->>>${context.read<SiteMessageBloc>().paramsObj?.id}");
          var data = await context.pushNamed(
            SiteReviewItemScreen.name,
            extra: state.createdSiteDataItems,
          );
          if (data != null) {
            setDataAfterBack((data as TmoSiteDataItems).tmoSiteId);
          }
        } else if (state is GetSiteCreateDetailDataSuccess) {
          EasyLoading.dismiss();
          context.read<SiteMessageBloc>().paramsObj = state.siteCreateDataItems;
          setEditData();
        }else if (state is GetCurrentLocationState) {
          EasyLoading.dismiss();
          print("Fetching current location...");
          currentLatLng = state.currentLatlng;
          context.read<SiteMessageBloc>().paramsObj?.currentLongitude = currentLatLng.longitude;
          context.read<SiteMessageBloc>().paramsObj?.currentLatitude = currentLatLng.latitude;
        }
      },
    );
  }

  void setDataAfterBack(int? tmoSiteId){
    // setState(() {
    //   context.read<SiteMessageBloc>().paramsObj?.id= tmoSiteId;
    //   setEditData();
    // });
   context.read<SiteMessageBloc>().add(GetSiteMessageDetailEvent(tmoSiteId!));
  }



  void backToSiteList() {
    Future.delayed(const Duration(milliseconds: 100), () {
      // context.replaceNamed(SiteItemScreen.name);
      var isOrganization = false;
      Navigator.of(context).popUntil((route) {
        // Check if the route's name matches the SiteItemScreen
        isOrganization = route.settings.name == OrganizationScreen.name;
        return route.settings.name == OrganizationScreen.name ||
            route.settings.name == ExploreScreen.name;
      });
      context.read<BottomNavigationBloc>().isTmoSiteAddAndEditRefresh = true;
      if (isOrganization) {
        context.pushNamed(SiteItemScreen.name);
      }
    });
  }

  Widget customHeader(BuildContext context) {
    final siteName = context.read<SiteMessageBloc>().siteName;
    final displayName =
    isEditMode ? "${"label_edit".tr()} $siteName" : siteName;

    return SizedBox(
      height: 68,
      child: Stack(
        alignment: Alignment.center,
        children: [

          /// Back Button (Left)
          Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              width: 90,
              child: TextButton(
                onPressed: () {
                  String thankYouText = _thankYouMessage.text.trim().isEmpty
                      ? "default_thank_you_message".tr()
                      : _thankYouMessage.text;

                  String downloadableText =
                  _downloadableItemMessage.text.trim().isEmpty
                      ? "default_download_message".tr()
                      : _downloadableItemMessage.text;

                  context.read<SiteMessageBloc>().paramsObj?.currentLongitude =
                      currentLatLng.latitude;
                  context.read<SiteMessageBloc>().paramsObj?.currentLatitude =
                      currentLatLng.longitude;
                  context.read<SiteMessageBloc>().paramsObj?.thankyouMessage =
                      thankYouText;
                  context.read<SiteMessageBloc>().paramsObj?.downloadableMessage =
                      downloadableText;

                  context.pop();
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.arrow_back_ios,
                      color: Colors.blue,
                      size: 18,
                    ),
                    Flexible(
                      child: Text(
                        'btn_text_back'.tr(),
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.blue,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          /// Center Title (Perfectly Centered)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 100),
            child: Text(
              displayName,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 2, // supports 2 lines as your height suggests
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget buildDescription(String title, TextEditingController controller, double desHeight, String hintText) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 17),
              ),
              const SizedBox(height: 5),
              SizedBox(
                // color: kLightInputTextBorderColor,
                height: desHeight,
                child: TextFormField(
                  maxLines: 5,
                  maxLength: 125,
                  controller: controller,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 17),
                  onChanged: (value) {},
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  decoration: InputDecoration(
                      contentPadding: const EdgeInsets.all(15),
                      hintText: hintText, // Show default message as hint
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      counterText: ""),
                  validator: (value) {
                    // Remove validation since we allow empty fields now
                    // The default values will be filled when creating/updating
                    return null;
                  },
                  onTapOutside: (PointerDownEvent event) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  setEditData() {
    SiteMessageBloc editBloc = context.read<SiteMessageBloc>();

    isEditMode = editBloc.paramsObj?.id != null;

    // Only fill text fields if there are existing non-empty values
    // Otherwise, leave them empty to show hint text
    if (editBloc.paramsObj?.thankyouMessage?.isNotEmpty == true &&
        editBloc.paramsObj!.thankyouMessage !=
            "default_thank_you_message".tr()) {
      _thankYouMessage.text = editBloc.paramsObj!.thankyouMessage!;
    }

    if (editBloc.paramsObj?.downloadableMessage?.isNotEmpty == true &&
        editBloc.paramsObj!.downloadableMessage != "default_download_message".tr()) {
      _downloadableItemMessage.text = editBloc.paramsObj!.downloadableMessage!;
    }
  }
}


// Widget customHeader() {
//   return SizedBox(
//     height: 54,
//     child: Row(
//       children: [
//         SizedBox(
//           width: 80,
//           child: TextButton(
//             onPressed: () {
//               // Fill with default values if empty before going back
//               String thankYouText = _thankYouMessage.text.trim().isEmpty
//                   ? "default_thank_you_message".tr()
//                   : _thankYouMessage.text;
//               String downloadableText =
//               _downloadableItemMessage.text.trim().isEmpty
//                   ? "default_download_message".tr()
//                   : _downloadableItemMessage.text;
//               context.read<SiteMessageBloc>().paramsObj?.currentLongitude = currentLatLng.latitude;
//               context.read<SiteMessageBloc>().paramsObj?.currentLatitude = currentLatLng.longitude;
//               context.read<SiteMessageBloc>().paramsObj?.thankyouMessage =
//                   thankYouText;
//               context
//                   .read<SiteMessageBloc>()
//                   .paramsObj
//                   ?.downloadableMessage = downloadableText;
//               context.pop();
//             },
//             child: Row(
//               children: [
//                 const Icon(
//                   Icons.arrow_back_ios,
//                   color: Colors.blue,
//                   size: 18,
//                 ),
//                 const SizedBox(width: 2),
//                 Text(
//                   'btn_text_back'.tr(),
//                   style: const TextStyle(
//                     color: Colors.blue,
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         Expanded(
//           child: Align(
//             alignment: Alignment.center,
//             child: Text(
//               isEditMode
//                   ? "${"label_edit".tr()} ${context.read<SiteMessageBloc>().siteName}"
//                   : context.read<SiteMessageBloc>().siteName,
//               overflow: TextOverflow.ellipsis,
//               maxLines: 1,
//               style: Theme.of(context)
//                   .textTheme
//                   .bodyMedium
//                   ?.copyWith(fontWeight: FontWeight.w600),
//             ),
//           ),
//         ),
//         // Mirror the width of the back button
//       ],
//     ),
//   );
//
// }
