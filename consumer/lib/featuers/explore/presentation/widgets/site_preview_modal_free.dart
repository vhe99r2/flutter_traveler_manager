import 'dart:convert';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/featuers/explore/presentation/widgets/scanner/site_share_travelers.dart';
import 'package:tmo/featuers/explore/presentation/widgets/site_item_custom_widget.dart';
import 'package:tmo/featuers/explore/presentation/widgets/site_preview_modal.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/pages/qr_code_scanner_button.dart';

import '../../../../core/constant/images.dart';
import '../../../../core/services/notification_click_service.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../direction/presentation/pages/directions_outdoor_screen.dart';
import '../../../direction/presentation/pages/directions_screen.dart';
import '../../../outdoorSitePreview/presentation/pages/outdoor_site_preview_details.dart';
import '../../../signup/data/models/Language/lang_model.dart';
import '../../../sitePreview/presentation/pages/site_preview_details.dart';
import '../../../sitePreview/presentation/pages/site_single_page_preview_details.dart';
import '../../data/models/language_option/language_options_data.dart';
import '../../data/models/near_by_location_response.dart';
import '../../data/models/tmo_site_near_by_items.dart';
import '../../domain/use_cases/get_available_purchase_option_use_case.dart';
import '../../domain/use_cases/get_language_option_use_case.dart';
import '../bloc/bottom_sheet/traveller_dialog_bloc.dart';

class SitePreviewModalFree extends StatefulWidget {
  final TmoSiteNearByItems data;
  final LatLng? latlng;
  final int? ticketId;

  const SitePreviewModalFree({super.key, required this.data, this.latlng,this.ticketId});

  @override
  State<SitePreviewModalFree> createState() => _SitePreviewModalState();
}

class _SitePreviewModalState extends State<SitePreviewModalFree> {

  final NotificationClickService notificationClickService=GetIt.instance.get<NotificationClickService>();
  LanguageDataItems? selectedLanguage;
  List<LanguageDataItems> languages = [];
  String _timeSelection = 'label_stander_sixty'.tr();
  bool _isStandard = true;
  List<String> lengthContent=['label_stander_sixty'.tr(), 'label_quick'.tr()];

  @override
  void initState() {
    super.initState();
    context.read<TravellerDialogBloc>().add(GetAvailablePurchaseOptionEvent(GetAvailablePurchaseOptionParams(
      tmoSiteId: widget.data.tmoSiteId ?? 0,
      adults: 0,
      childrens: 0,
    )));
  }


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TravellerDialogBloc, TravellerDialogState>(
      listener: (context, state) {
        EasyLoading.dismiss();
        if(state is LoadingDialogState){
          if (!EasyLoading.isShow) EasyLoading.show(status: 'Loading...');
        }else if (state is GetLanguageOptionsState) {
          print("Site Item data --->${state.languageOptionsResponse?.data?.id} ");
          context.pop();
          showModalBottomSheet(
            context: context,
            elevation: 4.0,
            useRootNavigator: true,
            isDismissible: false,
            enableDrag: false,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18)),
            ),
            builder: (context) => SitePreviewModal(data: widget.data, latlng:widget.latlng, ticketId: widget.ticketId,freeSiteId: state.languageOptionsResponse?.data?.id??0,),
          );
          //context.pop();

        }else if(state is GetAvailablePurchaseOptionsState){
          languages = state.generatePaymentIntentResponse?.data?.items ?? [];
          selectedLanguage=languages.first;
        } else if (state is DataFetchDialogFail) {
          showSnackBar(context, "Error Fetching Options.");
        }
        },
      builder: (context, state) {

     return SafeArea(child:
     Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Theme.of(context).bottomSheetTheme.backgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Container(
              decoration: BoxDecoration(
                color: Theme
                    .of(context)
                    .bottomSheetTheme
                    .dragHandleColor,
                borderRadius: const BorderRadius.all(
                    Radius.circular(10)),
              ),
              height: 6,
              width: 40,
              margin: const EdgeInsets.fromLTRB(0, 15, 0, 0),
            ),
          ),
          8.heightBox,
          Row(
            children: [
              TextButton(
                  onPressed: () {
                    context.pop();
                  },
                  child: Text("btn_text_back".tr(),
                      style: Theme
                          .of(context)
                          .textTheme
                          .bodySmall!
                          .copyWith(
                        fontWeight: FontWeight.w900,
                        color: Colors.blue.shade800,
                      ))),

            ],
          ),
          12.heightBox,
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SiteItemCustomWidget(
                  imageLink: widget.data.imageLink!,
                  siteName: "${widget.data.photoAlbumName}",
                  siteLocation: "${widget.data.createdByOrg}",
                  distance: widget.data.distance ?? "",
                  isAudio: widget.data.audioLink != null,
                  isDoc: true,
                  showPreview: true,
                  isQr: widget.data.qrGeneration!=0,
                  show3dImage: false,
                  isImmersive: widget.data.isImmersiveSite != 0,
                  albumlocation: widget.data.albumLocation!,
                  onPreviewClick: (){
                    previewSite();
                  },

                  onShareClick: (){
                    shareSite();
                  },
                ),
                65.heightBox,
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                  child:  DropdownButtonFormField2<LanguageDataItems>(
                    isExpanded: true,
                    // value: languagesList.contains(language) ? language : "English",
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    decoration: InputDecoration(
                        filled: true,
                        hintText: "hint_language".tr(),
                        hintStyle: Theme
                            .of(context)
                            .inputDecorationTheme
                            .hintStyle),
                    value: selectedLanguage,
                    items: languages.map((language) =>
                        DropdownMenuItem<LanguageDataItems>(
                          value: language,
                          child: Text(
                            language.name ?? "",
                            style: Theme
                                .of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 18),
                          ),
                        )).toList(),
                    onChanged: (LanguageDataItems? value) {
                      // languageController.text = value!;
                      // language = value;
                      setState(() {
                        selectedLanguage = value;
                      });
                    },
                    // onSaved: (value) {
                    //   languageController.text = value!;
                    //   language = value;
                    // },
                    onSaved: (LanguageDataItems? value) {
                      if (value != null) {

                      }
                    },
                    buttonStyleData: const ButtonStyleData(
                      padding: EdgeInsets.only(right: 8),
                    ),
                    iconStyleData: IconStyleData(
                      icon: SvgPicture.asset(kDropdownIcome,
                          color: Theme
                              .of(context)
                              .iconTheme
                              .color,
                          semanticsLabel: 'dropdown'),
                      iconSize: 18,
                    ),
                    dropdownStyleData: DropdownStyleData(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    menuItemStyleData: const MenuItemStyleData(
                      padding: EdgeInsets.symmetric(horizontal: 6),
                    ),
                  ) ,
                ),

                25.heightBox,


                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                  child:  DropdownButtonFormField2<String>(
                    isExpanded: true,
                    // value: languagesList.contains(language) ? language : "English",
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    decoration: InputDecoration(
                        filled: true,
                        hintText: "length_hint".tr(),
                        hintStyle: Theme
                            .of(context)
                            .inputDecorationTheme
                            .hintStyle),
                    value: _timeSelection,
                    items: lengthContent.map((language) =>
                        DropdownMenuItem<String>(
                          value: language,
                          child: Text(
                            language ?? "",
                            style: Theme
                                .of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 18),
                          ),
                        )).toList(),
                    onChanged: (String? value) {
                      // languageController.text = value!;
                      // language = value;
                      _timeSelection= value??'label_stander_sixty'.tr();
                      _isStandard=value!.contains('label_stander_sixty'.tr());

                    },
                    // onSaved: (value) {
                    //   languageController.text = value!;
                    //   language = value;
                    // },
                    onSaved: (String? value) {
                      if (value != null) {

                      }
                    },
                    buttonStyleData: const ButtonStyleData(
                      padding: EdgeInsets.only(right: 8),
                    ),
                    iconStyleData: IconStyleData(
                      icon: SvgPicture.asset(kDropdownIcome,
                          color: Theme
                              .of(context)
                              .iconTheme
                              .color,
                          semanticsLabel: 'dropdown'),
                      iconSize: 18,
                    ),
                    dropdownStyleData: DropdownStyleData(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    menuItemStyleData: const MenuItemStyleData(
                      padding: EdgeInsets.symmetric(horizontal: 6),
                    ),
                  ) ,
                ),

                15.heightBox,
                Padding(
                  padding: const EdgeInsets.only(right: 16, bottom: 16),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        if(selectedLanguage==null){
                          showSnackBar(context, "Please select language");
                          return;
                        }
                        context.read<TravellerDialogBloc>().add(GetLanguageOptionEvent(GetLanguageOptionParams(
                          tmoSiteId: widget.data.tmoSiteId ?? 0,
                          languageId: selectedLanguage?.id ?? 0,
                          contentType: _isStandard ? "Standard" : "SHORTENED",
                        )));
                      },
                      child: Text(
                        "site_crt_btn_text_next".tr(),
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          fontWeight: FontWeight.w900,
                          color: Colors.blue.shade800,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    )
    );

      }
      );
  }


  void previewSite() {
    context.pushNamed(SiteSinglePagePreviewDetails.name,
        queryParameters: {
          'id': widget.data.tmoSiteId.toString(),
        });

  }

  void shareSite() {
    showCustomModalBottomSheet(
        context,
        BlocProvider<TravellerDialogBloc>(
          create: (context) =>
              GetIt.instance.get(),
          child: SiteShareTravelers(
            data: widget.data,
          ),
        ));

  }
  // Helper method for RadioListTile
  Widget _buildRadioListTile(
      String title, String groupValue, ValueChanged<String?>? onChanged) {
    return GestureDetector(
      onTap: () {
        onChanged?.call(title);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Radio<String>(
              visualDensity: const VisualDensity(
                  horizontal: VisualDensity.minimumDensity,
                  vertical: VisualDensity.minimumDensity),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              value: title,
              groupValue: groupValue,
              onChanged: onChanged,
              activeColor: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 16).color, // Allow changing directly
            ),
            SizedBox(width: 10),
           Text(
                title,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 17),
              ),
          ],
        ),
      ),
    );
  }

  void showCustomModalBottomSheet(BuildContext context, Widget child) {
    showGeneralDialog(
      context: context,
      barrierLabel: "label_barrier".tr(),
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Material(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
              ),
            ),
            child: child,
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return SlideTransition(
          position: Tween(
            begin: const Offset(1, 0), // Start from right
            end: Offset.zero,
          ).animate(anim1),
          child: child,
        );
      },
    );
  }
}
