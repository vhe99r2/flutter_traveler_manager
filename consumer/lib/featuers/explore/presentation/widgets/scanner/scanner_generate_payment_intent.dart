import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get_it/get_it.dart';

import 'package:go_router/go_router.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/explore/domain/use_cases/generate_payment_intent_use_case.dart';
import 'package:tmo/featuers/explore/presentation/bloc/bottom_sheet/traveller_dialog_bloc.dart';
import 'package:tmo/featuers/explore/presentation/widgets/scanner/scanner_Invite_travelers.dart';
import 'package:tmo/featuers/explore/presentation/widgets/scanner/scanner_payment_type_select.dart';
import 'package:tmo/featuers/explore/presentation/widgets/site_item_custom_widget.dart';

import '../../../data/models/payment_models/GeneratePaymentData.dart';

class ScannerGeneratePaymentIntent extends StatefulWidget {
  final TmoSiteNearByItems data;
  final List<Map<String, String>> otherData;
  final String? userEmail;

  const ScannerGeneratePaymentIntent({
    super.key,
    required this.data,
    required this.otherData,
    this.userEmail,
  });

  @override
  State<ScannerGeneratePaymentIntent> createState() => _ScannerGeneratePaymentIntentState();
}


class _ScannerGeneratePaymentIntentState extends State<ScannerGeneratePaymentIntent> {
  String _timeSelection = 'label_stander_sixty'.tr();
  bool _isStandard = true;
  String  payAmount="\$0 USD";
  int adultNumberOfFields = 0;
  int childrenNumberOfFields = 0;
  int languageId = 1;
  GeneratePaymentData? generatePaymentData=null;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    adultNumberOfFields =
        int.tryParse(widget.otherData[0]['adult'] ?? '0') ?? 0;
    childrenNumberOfFields =
        int.tryParse(widget.otherData[1]['children'] ?? '0') ?? 0;
    languageId= int.tryParse(widget.otherData[2]['language'] ?? '0') ?? 0;
    context.read<TravellerDialogBloc>().add(GeneratePaymentIntentEvent(GeneratePaymentIntentParams(
      tmoSiteId: widget.data.tmoSiteId ?? 0,
      experienceType: (widget.otherData.last["experienceType"].toString()), adults: adultNumberOfFields,
      childrens: childrenNumberOfFields,languageId: languageId
    )));

  }

  @override
  Widget build(BuildContext context) {
    print("Scanner generate payment ------------->>>>>>>>>>>>>");
    print(widget.userEmail);
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return BlocConsumer<TravellerDialogBloc, TravellerDialogState>(
      listener: (context, state) async {
        EasyLoading.dismiss();
        if (state is LoadingDialogState) {
          if (!EasyLoading.isShow) EasyLoading.show(status: 'Loading...');
        } else if (state is GeneratePaymentIntentState) {
      //    qrURl = state.inviteTmoQrParams?.data ?? "";
          if(state.generatePaymentIntentResponse?.data?.type?.toLocale()=="standard"){
            _isStandard=true;
          }else{
            _isStandard=false;
          }
          payAmount=" \$${state.generatePaymentIntentResponse?.data?.amount} USD";
          generatePaymentData=state.generatePaymentIntentResponse?.data;
          print("TicketId   ${generatePaymentData?.ticketId}");
        }else if(state is GetInAppPurchaseProductsSucessState){
          EasyLoading.dismiss();
        } else if (state is VerifyPaymentStatusSuccessState) {
          EasyLoading.dismiss();
          widget.otherData.add({"ticketId": generatePaymentData?.ticketId?.toString()??""});
          showPaymentSuccessDialog();
        }else if (state is DataFetchDialogFail) {
          EasyLoading.dismiss();
        }
      },
      builder: (context, state) {
    return SafeArea(
        child:Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Theme.of(context).bottomSheetTheme.backgroundColor, // Background color of the c ontainer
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
                borderRadius: const BorderRadius.all(Radius.circular(10)),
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
              const Spacer(),
              TextButton(
                  onPressed: () {
                    //
                    // widget.otherData.add({"client_secret": generatePaymentData?.clientSecret??""});
                    // showCustomModalBottomSheet(
                    //     context,
                    //     BlocProvider<TravellerDialogBloc>(
                    //       create: (context) => GetIt.instance.get(),
                    //       child: ScannerPaymentTypeSelect(
                    //         data: widget.data,
                    //         otherData: widget.otherData,
                    //         userEmail: widget.userEmail,
                    //       ),
                    //     ));

                   String? productId;
                   if(Platform.isAndroid){
                     productId=generatePaymentData?.clientSecret!=null?generatePaymentData?.clientSecret!.toLowerCase():"";
                   }else{
                     productId=generatePaymentData?.clientSecret??"";
                   }
                   print("productId  $productId");
                  context.read<TravellerDialogBloc>().add(GetInAppPurchaseProductsEvent({productId!},widget.data.tmoSiteId??0));

                  },
                  child: Text("site_crt_btn_text_next".tr(),
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            fontWeight: FontWeight.w900,
                            color: Colors.blue.shade800,
                          )))
            ],
          ),
          Container(
              margin: const EdgeInsets.fromLTRB(20, 10, 20, 25),
              child: Text(payAmount,
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              )),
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
                   albumlocation:  widget.data.albumLocation??0
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 50),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8,horizontal: 4),
                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,children: [SizedBox(
                        width: MediaQuery.of(context).size.width*0.3,
                        child: Text("${generatePaymentData?.adults??""} ${"label_adults".tr()}",textAlign: TextAlign.start,style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 14,
                            color: Theme.of(context).appBarTheme.backgroundColor ==
                                Colors.black
                                ? Colors.white
                                : Colors.black)),
                      ),Text("\$${generatePaymentData?.amountPerAdult??0} each", textAlign: TextAlign.center,style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 16,
                          color: Colors.grey,
                          fontWeight: FontWeight.normal)),Text("\$${generatePaymentData?.totalAdultsAmount??0}",textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 14,
                          color: Theme.of(context).appBarTheme.backgroundColor ==
                              Colors.black
                              ? Colors.white
                              : Colors.black))],),
                    ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(4,8,4,8),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,crossAxisAlignment: CrossAxisAlignment.center,children: [SizedBox(
                    width: MediaQuery.of(context).size.width*0.3,
                    child: Text("${generatePaymentData?.childrens??""} ${"label_child".tr()}",textAlign: TextAlign.start, style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 14,
                        color: Theme.of(context).appBarTheme.backgroundColor == Colors.black ? Colors.white : Colors.black)),
                  ),Text("\$${generatePaymentData?.amountPerChild??0} each ", textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.normal)),Text("\$${generatePaymentData?.totalChildAmount??0}",style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 14,
                      color: Theme.of(context).appBarTheme.backgroundColor == Colors.black ? Colors.white : Colors.black))],),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8,horizontal: 2),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,children: [Text("Tax", maxLines: 1,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 14,
                        color: Theme.of(context).appBarTheme.backgroundColor == Colors.black ? Colors.white : Colors.black),)],),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8,horizontal: 2),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,children: [Text("Total", maxLines: 1,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontSize: 14,
                        color: Theme.of(context).appBarTheme.backgroundColor == Colors.black ? Colors.white : Colors.black),), Text("\$${generatePaymentData?.amount??0} USD", maxLines: 1,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontSize: 14,
                        color: Theme.of(context).appBarTheme.backgroundColor == Colors.black ? Colors.white : Colors.black),)],),
                )
              ],
            ),
          ),
        ],
      ),
    ));
      }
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
            const SizedBox(width: 30),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 17),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showPaymentSuccessDialog() {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('payment_successful'.tr()),
        content: Text('your_transaction_was_completed_successfully'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('OK'.tr(),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontSize: 16,
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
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
          ),
        ],
      ),
    );
  }
}
