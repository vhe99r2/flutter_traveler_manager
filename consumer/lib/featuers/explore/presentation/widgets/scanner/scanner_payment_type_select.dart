import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
//import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';

import 'package:go_router/go_router.dart';
import 'package:tmo/core/constant/images.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/core/util/StripePaymentHandle.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/explore/presentation/bloc/bottom_sheet/traveller_dialog_bloc.dart';
import 'package:tmo/featuers/explore/presentation/bloc/explore_bloc.dart';
import 'package:tmo/featuers/explore/presentation/widgets/scanner/scanner_Invite_travelers.dart';
import 'package:tmo/featuers/explore/presentation/widgets/scanner/scanner_generate_payment_intent.dart';
import 'package:tmo/featuers/explore/presentation/widgets/site_item_custom_widget.dart';

import '../../../../../core/extension/color_code_extension.dart';
import '../../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';

class ScannerPaymentTypeSelect extends StatefulWidget {
  final TmoSiteNearByItems data;
  final List<Map<String, String>> otherData;
  final String? userEmail;

  const ScannerPaymentTypeSelect({
    super.key,
    required this.data,
    required this.otherData,
    this.userEmail,
  });

  @override
  State<ScannerPaymentTypeSelect> createState() =>
      _ScannerWhichExperienceState();
}

class _ScannerWhichExperienceState extends State<ScannerPaymentTypeSelect> {
  String _timeSelection = 'label_stander_sixty'.tr();
  bool _isStandard = true;

  @override
  Widget build(BuildContext context) {
    print("payment type ------------->>>>>>>>>>>>>");
    print(widget.userEmail);
    return SafeArea(
        child:Container(
      padding: EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Theme.of(context)
            .bottomSheetTheme
            .backgroundColor, // Background color of the container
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
                    // showPaymentSuccessDialog();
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
              child: Text(
                "select_payment_type".tr(),
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              )),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                30.heightBox,
                ListTile(
                  minVerticalPadding: 20,
                  title: Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Text(
                      "credit_card".tr(),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  leading: SvgPicture.asset(
                    kCardIcon,
                    width: 24,
                    height: 24,
                  ),
                  trailing: Icon(
                    size: 18,
                    Icons.arrow_forward_ios,
                    color: Theme.of(context).iconTheme.color,
                  ),
                  onTap: () async {
                    // Call the provided onTap function
                    print("ticketId ${widget.otherData[4]['ticketId']}");
                    print(
                        "client_secret ${widget.otherData.last['client_secret']}");
                    // StripePaymentHandle().stripeMakePayment(widget.otherData.last['client_secret'].toString());
                    try {
                      // await Stripe.instance
                      //     .initPaymentSheet(
                      //   paymentSheetParameters: SetupPaymentSheetParameters(
                      //     allowsDelayedPaymentMethods: true,
                      //     paymentIntentClientSecret:
                      //         widget.otherData.last['client_secret'],
                      //     style: ThemeMode.light,
                      //     merchantDisplayName: 'Ravi',
                      //   ),
                      // )
                      //     .then((value) {
                      //   print(value.toString());
                      // });
                      //
                      // await Stripe.instance.presentPaymentSheet();
                      //Fluttertoast.showToast(msg: 'Payment succesfully completed');
                      print("Payment successfully completed");
                      showPaymentSuccessDialog();
                      //  updateRefresh(widget.data.tmoSiteId);
                    } catch (e) {
                      print("Error: $e");
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Error: $e")),
                      );
                    }
                  },
                  tileColor: Theme.of(context).appBarTheme.backgroundColor ==
                          Colors.white
                      ? HexColor.fromHex("#F0F0F0")
                      : HexColor.fromHex("#202020"),
                ),
                ListTile(
                  minVerticalPadding: 20,
                  enabled: false,
                  title: Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Text(
                      "apple_pay".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: HexColor.fromHex("#A0A0A0")),
                    ),
                  ),
                  leading: SvgPicture.asset(
                    kAppleIcon,
                    width: 24,
                    height: 24,
                  ),
                  trailing: Icon(
                    size: 18,
                    Icons.arrow_forward_ios,
                    color: HexColor.fromHex("#A0A0A0"),
                  ),
                  onTap: () {
                    // Call the provided onTap function
                  },
                  tileColor: Theme.of(context).appBarTheme.backgroundColor ==
                          Colors.white
                      ? HexColor.fromHex("#F0F0F0")
                      : HexColor.fromHex("#A0A0A0"),
                ),
                ListTile(
                  minVerticalPadding: 20,
                  enabled: false,
                  title: Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Text(
                      "code_or_gift".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: HexColor.fromHex("#A0A0A0")),
                    ),
                  ),
                  leading: SvgPicture.asset(
                    kGiftIcon,
                    width: 24,
                    height: 24,
                  ),
                  trailing: Icon(
                    size: 18,
                    Icons.arrow_forward_ios,
                    color: HexColor.fromHex("#A0A0A0"),
                  ),
                  onTap: () {
                    // Call the provided onTap function
                  },
                  tileColor: Theme.of(context).appBarTheme.backgroundColor ==
                          Colors.white
                      ? HexColor.fromHex("#F0F0F0")
                      : HexColor.fromHex("#A0A0A0"),
                ),
                20.heightBox
              ],
            ),
          ),
        ],
      ),
    )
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
              activeColor: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(fontSize: 16)
                  .color, // Allow changing directly
            ),
            const SizedBox(width: 30),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(fontSize: 17),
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
              updateRefresh(widget.data.tmoSiteId);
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

  void updateRefresh(int? siteId) {
    // context.read<ExploreBloc>().add(UpdatePaymentStatusEvent(siteId!));
    //  BlocProvider.of<ExploreBloc>(context)
    //      .add(UpdatePaymentStatusEvent(siteId!));
    //  final exploreBloc = BlocProvider.of<ExploreBloc>(context, listen: false);
    //  exploreBloc.add(UpdatePaymentStatusEvent(siteId!));
    GetIt.instance.get<ExploreBloc>().add(UpdatePaymentStatusEvent(siteId!));
  }
}
