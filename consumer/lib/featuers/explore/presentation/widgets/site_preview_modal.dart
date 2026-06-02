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
import 'package:tmo/featuers/explore/presentation/widgets/site_item_custom_widget.dart';
import 'package:tmo/featuers/qr_code_scanner/presentation/pages/qr_code_scanner_button.dart';

import '../../../../core/constant/images.dart';
import '../../../../core/services/notification_click_service.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../direction/presentation/pages/directions_outdoor_screen.dart';
import '../../../direction/presentation/pages/directions_screen.dart';
import '../../../outdoorSitePreview/presentation/pages/outdoor_site_preview_details.dart';
import '../../../sitePreview/presentation/pages/site_preview_details.dart';
import '../../data/models/language_option/language_options_data.dart';
import '../../data/models/near_by_location_response.dart';
import '../../data/models/tmo_site_near_by_items.dart';
import '../bloc/bottom_sheet/traveller_dialog_bloc.dart';

class SitePreviewModal extends StatefulWidget {
  final TmoSiteNearByItems data;
  final LatLng? latlng;
  final int? ticketId;
  final int? freeSiteId;

  const SitePreviewModal({super.key, required this.data, this.latlng,this.ticketId, this.freeSiteId});

  @override
  State<SitePreviewModal> createState() => _SitePreviewModalState();
}

class _SitePreviewModalState extends State<SitePreviewModal> {

  final NotificationClickService notificationClickService=GetIt.instance.get<NotificationClickService>();
  LanguageOptionsData? selectedLanguage;
  List<LanguageOptionsData> languages = [];

  @override
  Widget build(BuildContext context) {
    return SafeArea(child:
     Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: Theme.of(context).bottomSheetTheme.backgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          8.heightBox,
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: TextButton(
                  onPressed: () {
                    context.pop();

                    // Navigator.of(context).pop();
                    // widget.onClosePress();
                  },
                  child: Text("dialog_btn_cancel".tr(),
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontWeight: FontWeight.w900,
                        color: Colors.blue.shade800,
                      ))),
            ),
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
                  isQr: widget.data.qrGeneration!=0,
                  show3dImage: false,
                  isImmersive: widget.data.isImmersiveSite != 0,
                  albumlocation: widget.data.albumLocation??0,
                ),

                20.heightBox,
                if (widget.data.albumLocation != 2 && (notificationClickService.isLogin!=null && (notificationClickService.isLogin==true)))
                TextButton(
                  onPressed: () {
                    if (widget.data.albumLocation==0) {
                      context.pop();
                    }
                    final updatedData = widget.data.copyWith(
                      tmoSiteId: widget.freeSiteId ?? widget.data.tmoSiteId,
                    );



                    context.pushNamed(DirectionsScreen.name,
                        extra: updatedData,
                        pathParameters: {
                          "lat": (widget.latlng?.latitude).toString(),
                          "lng": (widget.latlng?.longitude).toString(),
                        });
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.green.shade500,
                    minimumSize: const Size(double.infinity, 50), // Same size as before
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), // Set corner radius here
                    ),
                  ),
                  child: Text(
                    'btn_dir_this_time_site'.tr(),
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white),
                  ),
                ),
                8.heightBox,
                TextButton(
                  onPressed: () {
                    context.pop();
                    final updatedData = widget.data.copyWith(
                      tmoSiteId: widget.freeSiteId ?? widget.data.tmoSiteId,
                    );
                    if(widget.data.qrGeneration==0){
                       if(widget.ticketId!=null && widget.ticketId!>0){
                         context.pushNamed(SitePreviewDetails.name,
                             queryParameters: {
                               'id': updatedData.tmoSiteId.toString(),
                               'ticketId':'${widget.ticketId??0}',
                             });
                       }else{
                         context.pushNamed(SitePreviewDetails.name,
                             queryParameters: {
                               'id': updatedData.tmoSiteId.toString(),
                               'ticketId':'${widget.data.paymentId??0}',
                             });
                       }

                    } else{
                      context.pushNamed(QRCodeScannerButtonScreen.name, extra: widget.data);
                    }
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.blue,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'btn_begin_this_time_site'.tr(),
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white),
                  ),
                ),
                28.heightBox,
              ],
            ),
          ),
        ],
      ),
    )
    );
  }
}
