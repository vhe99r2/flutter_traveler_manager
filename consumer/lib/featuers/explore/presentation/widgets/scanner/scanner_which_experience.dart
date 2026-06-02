import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get_it/get_it.dart';

import 'package:go_router/go_router.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/core/util/show_snackbar.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_available_purchase_option_use_case.dart';
import 'package:tmo/featuers/explore/presentation/bloc/bottom_sheet/traveller_dialog_bloc.dart';
import 'package:tmo/featuers/explore/presentation/bloc/explore_bloc.dart' hide LoadingState, DataFetchFail;
import 'package:tmo/featuers/explore/presentation/widgets/scanner/scanner_Invite_travelers.dart';
import 'package:tmo/featuers/explore/presentation/widgets/scanner/scanner_generate_payment_intent.dart';
import 'package:tmo/featuers/explore/presentation/widgets/site_item_custom_widget.dart';

class ScannerWhichExperience extends StatefulWidget {
  final TmoSiteNearByItems data;
  final List<Map<String, String>> otherData;
  final String? userEmail;

  const ScannerWhichExperience({
    super.key,
    required this.data,
    required this.otherData,
    this.userEmail,
  });

  @override
  State<ScannerWhichExperience> createState() => _ScannerWhichExperienceState();
}

class _ScannerWhichExperienceState extends State<ScannerWhichExperience> {
  String _timeSelection = 'label_stander_sixty'.tr();
  bool _isStandard = true;
  bool isAvaiableStandard=false;
  bool isAvaiableQuick=false;
  int adultNumberOfFields = 0;
  int childrenNumberOfFields = 0;



  @override
  void initState() {
    super.initState();
    adultNumberOfFields = int.tryParse(widget.otherData[0]['adult'] ?? '0') ?? 0;
    childrenNumberOfFields = int.tryParse(widget.otherData[1]['children'] ?? '0') ?? 0;
    context.read<TravellerDialogBloc>().add(GetAvailablePurchaseOptionEvent(GetAvailablePurchaseOptionParams(
      tmoSiteId: widget.data.tmoSiteId ?? 0,
      adults: adultNumberOfFields,
      childrens: childrenNumberOfFields,
    )));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setInitialSelection();
    });
  }

  void _setInitialSelection() {
    if (isAvaiableStandard) {
      _timeSelection = 'label_stander_sixty'.tr();
      _isStandard = true;
    } else if (isAvaiableQuick) {
      _timeSelection = 'label_quick'.tr();
      _isStandard = false;
    }
  }


  @override
  Widget build(BuildContext context) {
    print("which experience ------------->>>>>>>>>>>>>");
    print(widget.userEmail);
    return BlocConsumer<TravellerDialogBloc, TravellerDialogState>(
        listener: (context, state) async {
          EasyLoading.dismiss();
          if (state is LoadingDialogState) {
            if (!EasyLoading.isShow) EasyLoading.show(status: 'Loading...');
          }else if(state is GetAvailablePurchaseOptionsState){
            isAvaiableStandard=state.generatePaymentIntentResponse!.data?.isStandardAvailable??false;
            isAvaiableQuick=state.generatePaymentIntentResponse!.data?.isShortAvailable??false;

            if (mounted) {
              setState(() {
                _setInitialSelection();
              });
            }

          }else if (state is DataFetchDialogFail) {
              showSnackBar(context, "Error Fetching Options.");
          }
        },
        builder: (context, state){
      return SafeArea(
          child:Container(
            padding: EdgeInsets.fromLTRB(4.0,0,5,8),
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
                    Spacer(),
                    TextButton(
                        onPressed: () {
                          widget.otherData.add(
                              {"experienceType": _isStandard ? "Standard" : "Quick"});
                          showCustomModalBottomSheet(
                              context,
                              BlocProvider<TravellerDialogBloc>(
                                create: (context) => GetIt.instance.get(),
                                child: ScannerGeneratePaymentIntent(
                                  data: widget.data,
                                  otherData: widget.otherData,
                                  userEmail: widget.userEmail,
                                ),
                              ));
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
                      "label_which_experience".tr(),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 24, fontWeight: FontWeight.bold),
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
                        albumlocation: widget.data.albumLocation??0,
                      ),
                    ],
                  ),
                ),
                10.heightBox,
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                  child: Column(
                    children: [
                      if (isAvaiableStandard)
                      _buildRadioListTile(
                        'label_stander_sixty'.tr(),
                        _timeSelection,
                            (value) {
                          setState(() {
                            _isStandard = true;
                            _timeSelection = value!;
                          });
                        },
                      ),
                      if (isAvaiableStandard && isAvaiableQuick)
                      35.heightBox,
                      if (isAvaiableQuick)
                      _buildRadioListTile(
                        'label_quick'.tr(),
                        _timeSelection,
                            (value) {
                          setState(() {
                            _isStandard = false;
                            _timeSelection = value!;
                          });
                        },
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
            SizedBox(width: 10),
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
}