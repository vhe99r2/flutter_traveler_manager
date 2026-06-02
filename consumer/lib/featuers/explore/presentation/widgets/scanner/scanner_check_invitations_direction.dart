import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/explore/presentation/widgets/scanner/scanner_Invite_travelers.dart';
import 'package:tmo/featuers/explore/presentation/widgets/site_item_custom_widget.dart';

import '../../../../direction/presentation/pages/directions_screen.dart';
import '../../../../qr_code_scanner/presentation/pages/qr_code_scanner_button.dart';
import '../../../../sitePreview/presentation/pages/site_preview_details.dart';
import '../../bloc/bottom_sheet/traveller_dialog_bloc.dart';


class ScannerCheckInvitationsDirection extends StatefulWidget {
  final TmoSiteNearByItems data;
  final List<Map<String, String>> otherData;
  final String userEmail;
  const ScannerCheckInvitationsDirection({
    super.key,
    required this.data,
    required this.otherData,
    required this.userEmail,
  });

  @override
  State<ScannerCheckInvitationsDirection> createState() => _ScannerCheckInvitationsDirectionState();
}

class _ScannerCheckInvitationsDirectionState extends State<ScannerCheckInvitationsDirection> {
  int adultItemCount = 1;
  int childrenItemCount = 1;
  int ticketId = 0;
  LatLng? _center;
  int remainingCount=0;

  @override
  void initState() {
    super.initState();
    // Initialize controllers

    context.read<TravellerDialogBloc>().add(FetchCurrentLocationDialogEvent());
  }
  @override
  Widget build(BuildContext context) {

    return BlocConsumer<TravellerDialogBloc, TravellerDialogState>(
        listener: (context, state)  {


      if(state is FetchCurrentLocationDialogState ){
        EasyLoading.dismiss();
        _center = LatLng(
            state.currentPosition.latitude, state.currentPosition.longitude);
      }else if (state is DataFetchDialogFail) {
        EasyLoading.dismiss();
      }

    },
        builder:(context, state){
          if(state is LoadingDialogState){
            EasyLoading.show(status: 'loading'.tr());
          }
      return SafeArea(
          child: Container(
      padding: EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Theme.of(context).bottomSheetTheme.backgroundColor, // Background color of the container
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).bottomSheetTheme.dragHandleColor,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              height: 6,
              width: 40,
              margin: const EdgeInsets.fromLTRB(0, 15, 0, 0),
            ),
          ),
          Row(
            children: [
              TextButton(
                  onPressed: () {
                    context.pop();
                  },
                  child: Text("btn_text_back".tr(),
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            fontWeight: FontWeight.w900,
                            color: Colors.blue.shade800,
                          ))),
            ],
          ),
          10.heightBox,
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
                  isDoc: false,
                  isQr: false,
                  albumlocation: widget.data.albumLocation??0,
                ),
              ],
            ),
          ),
          // 20.heightBox,
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 25, 20, 40),
            child: Column(
              children: [
                10.heightBox,
                TextButton(
                  onPressed: () {

                    print("other data--->${widget.otherData}");
                    showCustomModalBottomSheet(
                        context,
                        BlocProvider<TravellerDialogBloc>(
                          create: (context) => GetIt.instance.get(),
                          child: ScannerInviteTravelers(
                            data: widget.data,
                            otherData: widget.otherData,
                            userEmail: widget.userEmail,
                          ),
                        ));
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    minimumSize: const Size(double.infinity, 50), // Same size as before
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), // Set corner radius here
                    ),
                  ),
                  child:Stack(
                      children: [  Center(
                  child:Text(
                    'btn_check_group_invitations'.tr(),
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white),
                  )),
                     if(remainingCount>0) Positioned(
                          right: 10,
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(2, 4, 2, 1),
                            child: Text("$remainingCount",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),),

                        constraints: const BoxConstraints(
                          minWidth: 20,
                          minHeight: 20,
                        ),
                      decoration: BoxDecoration(color: Colors.red,shape: BoxShape.circle,),
                      ))
                      ])
                ),
                24.heightBox,
                widget.data.albumLocation!=2?TextButton(
                  onPressed: () {
                    if (widget.data.albumLocation==0) {
                      context.pop();
                    }
                    context.pushNamed(DirectionsScreen.name,
                        extra: widget.data,
                        pathParameters: {
                          "lat": (_center?.latitude).toString(),
                          "lng": (_center?.longitude).toString(),
                        });
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    minimumSize: const Size(double.infinity, 50), // Same size as before
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), // Set corner radius here
                    ),
                  ),
                  child: Text(
                    'btn_dir_this_time_site'.tr(),
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white),
                  ),
                ):Container(),
                widget.data.albumLocation!=2?24.heightBox:1.heightBox,
                TextButton(
                  onPressed: () {
                    context.pop();
                    if(widget.data.qrGeneration==0){
                      context.pushNamed(SitePreviewDetails.name,
                          queryParameters: {
                            'id': widget.data.tmoSiteId.toString(),
                             'ticketId': widget.otherData[4]['ticketId'] ?? "0",
                          });
                    }else{
                      context.pushNamed(QRCodeScannerButtonScreen.name,
                          extra: widget.data);
                    }

                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.green.shade500,
                    minimumSize: const Size(double.infinity, 50), // Same size as before
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), // Set corner radius here
                    ),
                  ),
                  child: Text(
                    'btn_begin_this_time_site'.tr(),
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ]
      ),
    ));
    });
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
