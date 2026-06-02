import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/core/util/show_snackbar.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/explore/presentation/widgets/scanner/scanner_generate_payment_intent.dart';
import 'package:tmo/featuers/explore/presentation/widgets/scanner/scanner_which_experience.dart';
import 'package:tmo/featuers/explore/presentation/widgets/scanner/site_share_travelers.dart';
import 'package:tmo/featuers/explore/presentation/widgets/site_item_custom_widget.dart';

import '../../../../../core/constant/images.dart';
import '../../../../signup/data/models/Language/lang_model.dart';
import '../../../../sitePreview/presentation/pages/site_preview_details.dart';
import '../../../../sitePreview/presentation/pages/site_single_page_preview_details.dart';
import '../../../domain/use_cases/get_available_purchase_option_use_case.dart';
import '../../bloc/bottom_sheet/traveller_dialog_bloc.dart';

class ScannerHowManyTravelers extends StatefulWidget {
  final TmoSiteNearByItems data;
  final String? userEmail;

  const ScannerHowManyTravelers({
    super.key,
    required this.data,
    this.userEmail,
  });

  @override
  State<ScannerHowManyTravelers> createState() =>
      _ScannerHowManyTravelersState();
}

class _ScannerHowManyTravelersState extends State<ScannerHowManyTravelers> {
  int adultItemCount = 1;
  int childrenItemCount = 0;
  LanguageDataItems? selectedLanguage;
  List<LanguageDataItems> languages = [];
  List<String> lengthContent=['label_stander_sixty'.tr(), 'label_quick'.tr()];
  bool _isStandard = true;
  bool isAvaiableStandard=false;
  bool isAvaiableQuick=false;
  bool isShareShow=true;
  String selectedLength='label_stander_sixty'.tr();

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
        listener: (context, state) async {
          EasyLoading.dismiss();
          if (state is LoadingDialogState) {
            if (!EasyLoading.isShow) EasyLoading.show(status: 'Loading...');
          } else if (state is GetAvailablePurchaseOptionsState) {
            isAvaiableStandard = state.generatePaymentIntentResponse!.data
                ?.isStandardAvailable ?? false;
            isAvaiableQuick =
                state.generatePaymentIntentResponse!.data?.isShortAvailable ??
                    false;
            languages = state.generatePaymentIntentResponse?.data?.items ?? [];
          } else if (state is DataFetchDialogFail) {
            showSnackBar(context, "Error Fetching Options.");
          }
        },

        builder: (context, state) {
          return SafeArea(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: Theme
                      .of(context)
                      .bottomSheetTheme
                      .backgroundColor,
                  borderRadius: BorderRadius.circular(12),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                            onPressed: () {
                              context.pop();
                            },
                            child: Text("Cancel",
                                style: Theme
                                    .of(context)
                                    .textTheme
                                    .bodySmall!
                                    .copyWith(
                                  fontWeight: FontWeight.w900,
                                  color: Colors.blue.shade800,
                                ))),
                        // TextButton(
                        //     onPressed: () {
                        //
                        //
                        //       //
                        //       // if (adultItemCount > 0 || childrenItemCount > 0) {
                        //       //   if (selectedLanguage != null) {
                        //       //     showCustomModalBottomSheet(
                        //       //         context,
                        //       //         BlocProvider<TravellerDialogBloc>(
                        //       //           create: (context) => GetIt.instance.get(),
                        //       //           child: ScannerGeneratePaymentIntent(
                        //       //             data: widget.data,
                        //       //             otherData: [
                        //       //               {"adult": adultItemCount.toString()},
                        //       //               {"children": childrenItemCount.toString()},
                        //       //               {"language": (selectedLanguage?.id ?? 1).toString()},
                        //       //               {"experienceType": _isStandard ? "Standard" : "Quick"},
                        //       //             ],
                        //       //             userEmail: widget.userEmail,
                        //       //           ),
                        //       //         ));
                        //       //   } else {
                        //       //     showSnackBar(context, "Please select a language");
                        //       //   }
                        //       // } else {
                        //       //   showSnackBar(context, "Please select at least one traveler");
                        //       // }
                        //
                        //
                        //     },
                        //     child: Text("Share".tr(),
                        //         style: Theme
                        //             .of(context)
                        //             .textTheme
                        //             .bodySmall!
                        //             .copyWith(
                        //           fontWeight: FontWeight.w900,
                        //           color: Colors.blue.shade800,
                        //         )))
                      ],
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            const SizedBox(height: 10),

                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SiteItemCustomWidget(
                                    imageLink: widget.data.imageLink!,
                                    siteName: "${widget.data.photoAlbumName}",
                                    siteLocation: "${widget.data.createdByOrg}",
                                    distance:widget.data.albumLocation!=2?widget.data.distance??"":"",
                                    isAudio: widget.data.audioLink != null,
                                    isDoc: false,
                                    isQr: false,
                                    showDistance: false,
                                    albumlocation: widget.data.albumLocation!,
                                    showPreview: true,
                                    onPreviewClick: () {
                                      // Preview logic
                                      previewSite();
                                    },
                                    onShareClick: (){
                                      shareSite();
                                    },
                                  ),
                                ],
                              ),
                            ),
                            30.heightBox,

                            Text(
                              "How many travelers?",
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 20),

                            buildIncrementDecrement("label_adults".tr(), adultItemCount,
                                    (changeCount) {
                                  setState(() {
                                    adultItemCount = changeCount;
                                  });
                                }),
                            buildIncrementDecrement(
                                "label_child".tr(), childrenItemCount,
                                    (changeCount) {
                                  setState(() {
                                    childrenItemCount = changeCount;
                                  });
                                }),
                            15.heightBox,
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 16),
                              child: DropdownButtonFormField2<LanguageDataItems>(
                                isExpanded: true,
                                autovalidateMode: AutovalidateMode.onUserInteraction,
                                decoration: InputDecoration(
                                  filled: true,
                                  contentPadding: const EdgeInsets.only(left: 12, right: 12),
                                  hintText: "hint_language".tr(),
                                  hintStyle: Theme.of(context).inputDecorationTheme.hintStyle,
                                ),
                                value: selectedLanguage,
                                items: languages.map(
                                      (language) => DropdownMenuItem<LanguageDataItems>(
                                    value: language,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 12),
                                      child: Text(
                                        language.name ?? "",
                                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 18,
                                        ),
                                      ),
                                    ),
                                  ),
                                ).toList(),
                                selectedItemBuilder: (context) {
                                  return languages.map(
                                        (language) => Padding(
                                      padding: const EdgeInsets.only(left: 1),
                                      child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          language.name ?? "",
                                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 18,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ).toList();
                                },
                                onChanged: (value) {
                                  setState(() => selectedLanguage = value);
                                },
                                buttonStyleData: const ButtonStyleData(
                                  padding: EdgeInsets.zero,
                                ),
                                iconStyleData: IconStyleData(
                                  icon: SvgPicture.asset(
                                    kDropdownIcome,
                                    color: Theme.of(context).iconTheme.color,
                                  ),
                                  iconSize: 18,
                                ),
                                menuItemStyleData: const MenuItemStyleData(
                                  padding: EdgeInsets.zero,
                                ),
                              ),
                            ),
                            15.heightBox,
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                              child: DropdownButtonFormField2<String>(
                                isExpanded: true,
                                autovalidateMode: AutovalidateMode.onUserInteraction,
                                decoration: InputDecoration(
                                    contentPadding: const EdgeInsets.only(left: 12, right: 12),
                                    filled: true,
                                    hintText: "length_hint".tr(),
                                    hintStyle: Theme
                                        .of(context)
                                        .inputDecorationTheme
                                        .hintStyle),
                                value: selectedLength,
                                items: lengthContent.map((language) =>
                                    DropdownMenuItem<String>(
                                      value: language,
                                      child:  Padding(
                                        padding: const EdgeInsets.only(left: 12),
                                        child: Text(
                                          language ?? "",
                                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 18,
                                          ),
                                        ),
                                      ),
                                    )).toList(),
                                selectedItemBuilder: (context) {
                                  return lengthContent.map(
                                        (language) => Padding(
                                      padding: const EdgeInsets.only(left: 1),
                                      child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          language ?? "",
                                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 18,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ).toList();
                                },
                                onChanged: (String? value) {
                                  selectedLength= value??'label_stander_sixty'.tr();
                                  _isStandard=value!.contains('label_stander_sixty'.tr());
                                },
                                onSaved: (String? value) {
                                  if (value != null) {}
                                },
                                buttonStyleData: const ButtonStyleData(
                                  padding: EdgeInsets.zero,
                                ),
                                iconStyleData: IconStyleData(
                                  icon: SvgPicture.asset(
                                    kDropdownIcome,
                                    color: Theme.of(context).iconTheme.color,
                                  ),
                                  iconSize: 18,
                                ),
                                menuItemStyleData: const MenuItemStyleData(
                                  padding: EdgeInsets.zero,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    15.heightBox,
                  if(isShareShow)  Padding(
                      padding: const EdgeInsets.only(right: 16, bottom: 16),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            if (adultItemCount > 0 || childrenItemCount > 0) {
                              if (selectedLanguage != null) {
                                showCustomModalBottomSheet(
                                    context,
                                    BlocProvider<TravellerDialogBloc>(
                                      create: (context) => GetIt.instance.get(),
                                      child: ScannerGeneratePaymentIntent(
                                        data: widget.data,
                                        otherData: [
                                          {"adult": adultItemCount.toString()},
                                          {"children": childrenItemCount.toString()},
                                          {"language": (selectedLanguage?.id ?? 1).toString()},
                                          {"experienceType": _isStandard ? "Standard" : "Quick"},
                                        ],
                                        userEmail: widget.userEmail,
                                      ),
                                    ));
                              } else {
                                showSnackBar(context, "Please select a language");
                              }
                            } else {
                              showSnackBar(context, "Please select at least one traveler");
                            }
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

  Widget buildIncrementDecrement(
      String title, int itemCount, Function(int) onRefresh) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(fontSize: 15),
            ),
          ),
          Text(itemCount.toString()),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: isLightMode
                  ? CupertinoColors.lightBackgroundGray
                  : CupertinoColors.darkBackgroundGray,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: () {
                    if (title == "label_adults".tr()) {
                      if (itemCount > 1) itemCount--;
                    } else {
                      if (itemCount > 0) itemCount--;
                    }
                    onRefresh(itemCount);
                  },
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(12, 9, 12, 9),
                    child: const Icon(Icons.remove, size: 16),
                  ),
                ),
                Container(
                  color: CupertinoColors.systemGrey4,
                  height: 20,
                  width: 1,
                ),
                InkWell(
                  onTap: () {
                    itemCount++;
                    onRefresh(itemCount);
                  },
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(12, 9, 12, 9),
                    child: const Icon(Icons.add, size: 16),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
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
}
