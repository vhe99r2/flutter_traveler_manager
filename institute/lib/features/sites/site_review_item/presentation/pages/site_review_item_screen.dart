import 'dart:core';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tmo_institution/features/explore/presentation/pages/explore_screen.dart';
import 'package:tmo_institution/features/organization/presentation/pages/organization_screen.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteDataItems.dart';
import 'package:tmo_institution/features/sites/site_item/presentation/pages/site_item_screen.dart';
import 'package:tmo_institution/features/sites/site_item/presentation/widgets/grid_item_tmo_site.dart';
import 'package:tmo_institution/features/sites/site_review_item/presentation/bloc/site_review_item_bloc.dart';
import 'package:tmo_institution/features/sites/site_review_item/presentation/bloc/site_review_item_state.dart';
import 'package:tmo_institution/widgets/site_create/site_create_bottom_dot.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/extension/color_code_extension.dart';
import '../../../../../core/util/Debouncer.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../siteMapPreview/presentation/pages/site_map_preview_screen.dart';
import '../../data/models/site_publish_request.dart';

class SiteReviewItemScreen extends StatefulWidget {
  const SiteReviewItemScreen({super.key});

  static const String name = "SiteReviewItemScreen";

  @override
  State<SiteReviewItemScreen> createState() => _SiteReviewItemScreenState();
}

class _SiteReviewItemScreenState extends State<SiteReviewItemScreen> {
  final _debouncer = Debouncer(milliseconds: 1000);
  DateTime? startDate, endDate;
  var nextTitle = "review".tr();
  TmoSiteDataItems? dataItems;
  int priceForAdult = 1;
  int priceForChildren = 1;
  bool isParentSite=false;
  bool isFree = false;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    dataItems = context.read<SiteReviewItemBloc>().paramsObj;
    isFree = dataItems?.isFree ?? false;
    priceForAdult = dataItems?.adultPrice?.toInt() ?? (isFree ? 0 : 1);
    priceForChildren = dataItems?.childPrice?.toInt() ?? (isFree ? 0 : 1);
    print("ischild site ${dataItems?.isChildSite}");
    print("contentType site ${dataItems?.contentType}");

    print(dataItems?.toJson());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SiteReviewItemBloc, SiteReviewItemState>(
        builder: (context, state) {
      EasyLoading.dismiss();
      if (state is SiteReviewItemListLoading) {
        EasyLoading.show(status: 'Loading...'.tr());
        // if (SiteReviewItemList.isEmpty) {
        //   EasyLoading.show(status: 'Loading...'.tr());
        // }
      } else if (state is SiteReviewItemListSuccess) {}
      return mainUi(context);
    }, listener: (context, state) {
      if (state is UpdateStatusItemSuccess) {
        EasyLoading.dismiss();
        showSnackBar(context, "status_updated_successfully".tr());
        backToSiteList();
      } else if (state is SiteReviewItemListFail) {
        try {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
            //EasyLoading.showError(state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context, "error_message_no_internet_available".tr());

          } else if (state.failure is CacheFailure) {
            print(" CacheFailure no token");
          }
        } catch (e) {
          print("Exception no token");
        }
      }
    });
  }

  void backToSiteList() {
    Future.delayed(const Duration(milliseconds: 100), () {
      // context.replaceNamed(SiteItemScreen.name);
      var isOrganization = false;
      Navigator.of(context).popUntil((route) {
        // Check if the route's name matches the SiteItemScreen
        isOrganization = route.settings.name == OrganizationScreen.name;
        return route.settings.name == OrganizationScreen.name || route.settings.name == ExploreScreen.name;
      });
      context.read<BottomNavigationBloc>().isTmoSiteAddAndEditRefresh = true;
      if (isOrganization) {
        context.pushNamed(SiteItemScreen.name);
      }
    });
  }

  Widget mainUi(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            customHeader(context),
            Center(
              child: Text("please_review_your_album_before_publishing".tr(),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 13),
                  textAlign: TextAlign.center),
            ),
            Container(
                color: Theme.of(context).appBarTheme.backgroundColor,
                padding: const EdgeInsets.only(top: 20),
                child: GridItemTmoSite(
                  siteItemList: context.read<SiteReviewItemBloc>().paramsObj,
                  onClick: (TmoSiteDataItems? data) {
                    nextTitle = "site_crt_btn_text_publish".tr();
                    context.read<SiteReviewItemBloc>().paramsObj?.statusType="Reviewed";
                    context.pushNamed(SiteMapPreviewsScreen.name, extra: data);
                  },
                )),

            SizedBox(
              height: 40,
            ),
            Center(
              child: Text(
                "Please set your site pricing",
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(fontWeight: FontWeight.w500,fontSize: 14),
              ),
            ),
            SizedBox(height: 20),

            // Add Free/Paid toggle here
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Free", style: TextStyle(fontSize: 16)),
                  SizedBox(width: 10),
                  CupertinoSwitch(
                    value: !isFree,
                    onChanged: (value) {
                      setState(() {
                        isFree = !value;
                        if (isFree) {
                          // When switching to free, set both prices to 0
                          priceForAdult = 0;
                          priceForChildren = 0;
                        } else {
                          // When switching to paid, set minimum prices
                          priceForAdult = 1;  // Minimum adult price when not free
                          priceForChildren = 1;
                        }
                      });
                    },
                  ),
                  SizedBox(width: 10),
                  Text("Paid", style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
            SizedBox(height: 20),

            // Only show price selection if not free
            if (!isFree) ...[
              Container(
                color: Theme.of(context).appBarTheme.backgroundColor == Colors.white
                    ? HexColor.fromHex("#F0F0F0")
                    : HexColor.fromHex("#202020"),
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "adults".tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Center(
                            child: Text(
                              "$priceForAdult USD",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Theme.of(context).brightness == Brightness.dark
                                    ? Colors.white
                                    : Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        if (priceForAdult > (isFree ? 0 : 1)) {  // Minimum is 1 when not free
                                          priceForAdult--;
                                          if (priceForChildren > priceForAdult) {
                                            priceForChildren = priceForAdult;
                                          }

                                        }
                                      });
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                      child: Icon(
                                        Icons.remove,
                                        color: Theme.of(context).brightness == Brightness.dark
                                            ? Colors.black
                                            : null,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    color: Colors.grey.shade400,
                                    height: 20,
                                    width: 2,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        if (priceForAdult < 10) {  // Maximum limit
                                          priceForAdult++;
                                        }
                                      });
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                      child: Icon(
                                        Icons.add,
                                        color: Theme.of(context).brightness == Brightness.dark
                                            ? Colors.black
                                            : null,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "children".tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Center(
                            child: Text(
                              "$priceForChildren USD",
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Align(
                              alignment: Alignment.centerRight,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Theme.of(context).brightness == Brightness.dark
                                      ? Colors.white
                                      : Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          if (priceForChildren > (isFree ? 0 : 1)) {
                                            priceForChildren--;
                                          }
                                        });
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                        child: Icon(
                                          Icons.remove,
                                          color: Theme.of(context).brightness == Brightness.dark
                                              ? Colors.black
                                              : null,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      color: Colors.grey.shade400,
                                      height: 20,
                                      width: 2,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          if (priceForChildren >= 0 && priceForChildren < priceForAdult) { // Increased max limit
                                            priceForChildren++;
                                          }
                                        });
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                        child: Icon(
                                          Icons.add,
                                          color: Theme.of(context).brightness == Brightness.dark
                                              ? Colors.black
                                              : null,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
            ],
            const Spacer(),
            SiteBottomDot(
                currentIndex: 5,
                totalCount: 6,
                onBack: () {
                  context.pop(context.read<SiteReviewItemBloc>().paramsObj);
                },
                onNext: () {
                  if (nextTitle == "review".tr()) {
                    reviewSitePopUp();
                    nextTitle = "site_crt_btn_text_publish".tr();
                    context.read<SiteReviewItemBloc>().paramsObj?.statusType="Reviewed";
                    setState(() {});
                    return;
                  }
                  final request = SitePublishRequest(
                    statusType: 1,
                    adultPrice: isFree ? 0 : priceForAdult,
                    childPrice: isFree ? 0 : priceForChildren,
                    isFree: isFree,
                  );
                  context.read<SiteReviewItemBloc>().add(
                      SitUpdateStatusDataEvent(context.read<SiteReviewItemBloc>().paramsObj!.tmoSiteId.toString(), request));
                },
                nextTitle: "site_crt_btn_text_publish".tr()),
          ],
        ),
      ),
    );
  }

  Widget customHeader(BuildContext context) {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          SizedBox(
            width: 80,
            child: TextButton(
                onPressed: () {
                  backToSiteList();
                  //context.pop(context.read<SiteReviewItemBloc>().paramsObj);
                },
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    const Positioned(
                      left: 0,
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: Colors.blue,
                        size: 18, // Adjust size as per your requirement
                      ),
                    ),
                    Positioned(
                      left: 14, // Offset text a bit to overlap with the icon
                      child: Text(
                        'analytics_array_label_sites'.tr(),
                        style: const TextStyle(
                          color: Colors.blue,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                )),
          ),
          Center(
            child: Text("review_site".tr(),
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  void _deleteEditItemSheet(BuildContext context1, int index) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text('selected_item_options'.tr()), // Title of the action sheet
        actions: <CupertinoActionSheetAction>[
          CupertinoActionSheetAction(
            onPressed: () {
              // Handle edit action
              Navigator.pop(context);
              editData(index);
            },
            child: Text('edit'.tr()),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              // Handle delete action
              Navigator.pop(context);
              deletePopUp(index, context1);
              print("Delete clicked");
            },
            isDestructiveAction: true, // Makes the button red
            child: Text('delete'.tr()),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () {
            // Handle cancel action
            Navigator.pop(context);
            print("Cancel clicked");
          },
          child: Text('cancel'.tr()),
        ),
      ),
    );
  }

  editData(int index) async {
    // var data = await context.pushNamed(SiteViewScreen.name,
    //     extra: SiteReviewItemList[index]);
    // if (data != null) {
    //   context.read<SiteReviewItemBloc>().totalPage = 1;
    //   context.read<SiteReviewItemBloc>().currentPage = 1;
    //   context.read<SiteReviewItemBloc>().search = "";
    //   context.read<SiteReviewItemBloc>().add(SiteListGetDataEvent());
    // }

    print("Edit clicked");
  }

  deletePopUp(int index, BuildContext context1) {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('delete_item_heading'.tr()),
        content: Text('delete_item_description'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {},
            child: Text('delete'.tr()),
          ),
        ],
      ),
    );
  }


  reviewSitePopUp() {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('dialog_review_site_title'.tr()),
        content: Text('dialog_review_site_description'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('text_ok'.tr()),
            onPressed: (){
              Navigator.of(context).pop();
              goToSiteReview();
            }
          )
        ],
      ),
    );
  }

  goToSiteReview(){
    context.pushNamed(SiteMapPreviewsScreen.name,
        extra: context.read<SiteReviewItemBloc>().paramsObj);
  }
}

Widget buildSortableRow(BuildContext context) {
  Widget sortableItem(String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ),
        const Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.arrow_drop_up_rounded,
              size: 30,
              color: Colors.grey,
            ),
            Positioned(
              top: 8,
              child: Icon(
                Icons.arrow_drop_down_rounded,
                size: 30,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ],
    );
  }

  //TODO change here for sorting
  return Row(
    children: [
      SizedBox(
        width: MediaQuery.sizeOf(context).width * 0.45,
        child: Center(
          child: InkWell(onTap: () {}, child: sortableItem("Site")),
        ),
      ),
      SizedBox(
        width: MediaQuery.sizeOf(context).width * 0.55,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            InkWell(onTap: () {}, child: sortableItem("Status")),
            InkWell(onTap: () {}, child: sortableItem("Date")),
          ],
        ),
      ),
    ],
  );
}
