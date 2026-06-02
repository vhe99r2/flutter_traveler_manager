import 'dart:core';
import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/featuers/notification_list/data/model/notification_list_data.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/Debouncer.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/services/sharedPreference.dart';
import '../../../../core/util/date_utils.dart';
import '../../../../widgets/data_unavialble_widget.dart';
import '../../../explore/data/models/ticket_invite_response.dart';
import '../../../explore/domain/use_cases/check_payment_status_usecase.dart';
import '../../../explore/presentation/bloc/bottom_sheet/traveller_dialog_bloc.dart';
import '../../../explore/presentation/widgets/scanner/scanner_check_invitations_direction.dart';
import '../../../explore/presentation/widgets/scanner/scanner_how_many_travelers.dart';
import '../../../explore/presentation/widgets/site_preview_modal.dart';
import '../../../explore/presentation/widgets/site_preview_modal_free.dart';
import '../bloc/notification_list_bloc.dart';
import '../widget/notification_list_item.dart';


class NotificationListScreen extends StatefulWidget {
  const NotificationListScreen({super.key});

  static const String name = "NotificationListScreen";

  @override
  State<NotificationListScreen> createState() => _ActivityHistoryScreenState();
}

class _ActivityHistoryScreenState extends State<NotificationListScreen> {
  final ScrollController _scrollController = ScrollController();
  bool isLoadingMore = false;
  final List<NotificationListData> collectionMovementHistoryList =
      <NotificationListData>[];
  final _debouncer = Debouncer(milliseconds: 1000);
  DateTime? startDate, endDate;
  String? userEmail;
  LatLng? _center= null;
  bool locationPermission = false;
  bool isClickForLocationSetting = false;
  @override
  void dispose() {
    _scrollController.dispose();
    EasyLoading.dismiss();
    super.dispose();
  }


  _getUserLocation() async {
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Re-verify after a short delay to prevent transient UI flash
      await Future.delayed(const Duration(milliseconds: 300));
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (mounted) {
          setState(() {
            locationPermission = false;
          });
        }
        isClickForLocationSetting = true;context.read<NotificationListBloc>().add(NotificationGetDefaultLocation());
        return;
      }
    }
    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) {
        setState(() {
          locationPermission = false;
        });
        return;
      }
    }
    locationPermission = true;
    context.read<NotificationListBloc>().add(NotificationFetchCurrentLocationEvent());

  }

  @override
  void initState() {
    super.initState();
    _loadUserEmail();
    _getUserLocation();
    context.read<NotificationListBloc>().add(GetNotificationListEvent());
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<NotificationListBloc>().totalPage >
                context.read<NotificationListBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  void _loadUserEmail() async {
    userEmail = await UserPreferences.getUserEmail();
    setState(() {}); // Trigger rebuild if needed
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NotificationListBloc, NotificationListState>(builder: (context, state) {
      EasyLoading.dismiss();
      if (state is NotificationListLoading ) {
        if(collectionMovementHistoryList.isNotEmpty){
          EasyLoading.show(status: 'Loading...'.tr());
        }else{
          return _buildSkeletonView(context);
        }


      } else if (state is GetNitificationListSuccess) {
        if ((collectionMovementHistoryList.length + state.response.length) >
            10) {
          isLoadingMore = false;
        }
        if (context.read<NotificationListBloc>().currentPage == 1) {
          collectionMovementHistoryList.clear();
        }
        collectionMovementHistoryList.addAll(state.response);
      }
      return mainUi(context);
    }, listener: (context, state) {
      if(state is NotificationSitePreviewByDeeplinkState){
          EasyLoading.dismiss();
          print("Site Item data --->${state.site.photoAlbumName} ");
            context.read<NotificationListBloc>().add(
                CheckPaymentStatusOfSiteListEvent(
                    CheckPaymentStatusParams(
                        siteId: state.site.tmoSiteId ?? 0),
                    state.site));

        }   else if (state is NotificationFreeSiteState) {
        EasyLoading.dismiss();
        // Directly show preview for free sites
        showModalBottomSheet(
            context: context,
            elevation: 4.0,
            useRootNavigator: true,
            enableDrag: false,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
              ),
            ),
            builder: (context) => BlocProvider<TravellerDialogBloc>(
                create: (context) => GetIt.instance.get<TravellerDialogBloc>(),
                child: FractionallySizedBox(
                  heightFactor: 0.68, // ✅ 90% of the screen height
                  child: SitePreviewModalFree(data: state.item, latlng: _center),
                )
            )
        );
      }else if(state is NotificationCheckPaymentStatusState){
           EasyLoading.dismiss();
          final item = state.item;
          final sitePaymentStatus = item.paymentStatus == 1;
          bool isPaid = state.response.data?.paymentStatus == 'success';
          final TicketInviteData? paymentData = state.response.data;
          if (isPaid) {
              showCustomModalBottomSheet(
                context,
                BlocProvider<TravellerDialogBloc>(
                  create: (context) => GetIt.instance.get(),
                  child: ScannerCheckInvitationsDirection(
                    data: item,
                    otherData: [
                      {"adult": paymentData?.adults.toString() ?? "0"},
                      {"children": paymentData?.childrens.toString() ?? "0"},
                      {"experienceType": paymentData?.type ?? ""},
                      {"language": paymentData?.siteLanguage.toString() ?? "1"},
                      {"ticketId": paymentData?.id.toString() ?? ""}
                    ],
                    userEmail: userEmail ?? "",
                  ),
                ),
              );
          } else {
            if (sitePaymentStatus) {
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
                builder: (context) =>
                    SitePreviewModal(data: item, latlng: _center),
              );
            } else {
              showModalBottomSheet(
                context: context,
                elevation: 4.0,
                useRootNavigator: true,
                isDismissible: false,
                enableDrag: false,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(18),
                      topRight: Radius.circular(18)),
                ),
                  builder: (context) => BlocProvider<TravellerDialogBloc>(
                    create: (context) => GetIt.instance.get<TravellerDialogBloc>(),
                    child: FractionallySizedBox(
                  heightFactor: 0.7, // ✅ 90% of the screen height
                  child: ScannerHowManyTravelers(
                    data: item,
                    userEmail: userEmail,
                  ),
                )
                  ),
              );
            }
          }

        }else if (state is NotificationGetDefaultLocationSuccessState) {
         EasyLoading.dismiss();
         if(state.response.latitude!=null&&state.response.latitude!=null){
           setState(() {
             _center=LatLng(state.response.latitude?.toDouble()??0.0, state.response.longitude?.toDouble()??0.0);
           });
         }
       } else if (state is NoticationFetchCurrentLocationState) {
         EasyLoading.dismiss();
         setState(() {
           _center = LatLng(state.currentPosition.latitude, state.currentPosition.longitude);
         });
       } else if (state is GetNitificationListFail) {
        EasyLoading.dismiss();
        try {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
            //EasyLoading.showError(state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context, "error_message_no_internet_available".tr());
            // showToast('No Internet Available', duration: Duration(seconds: 3),position: ToastPosition.bottom);
            // EasyLoading.showError("No Internet Available, Please check your internet connection");
          }else if(state.failure is AuthenticationFailure){
            showSnackBar(context, state.failure.props.first.toString());
            context.pop();
          } else if (state.failure is CacheFailure) {
            print(" CacheFailure no token");
          }
        } catch (e) {
          print("Exception no token");
        }
      }
    });
  }

  Widget _buildSkeletonView(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 10, right: 10),
            child: Row(
              children: [
                Skeletonizer(
                    child: Container(
                  height: 30,
                  width: 20,
                  color: Colors.white,
                )),
                5.widthBox,
                Skeletonizer(
                    child: Text(
                  "Back",
                  style: TextStyle(fontSize: 18),
                )),
                Expanded(
                    child: Center(
                  child: Skeletonizer(
                      child: Text(
                    "Dashboard",
                    style: TextStyle(fontSize: 18),
                  )),
                )),
                Expanded(
                    child: Align(
                  alignment: Alignment.centerRight,
                  child: Skeletonizer(
                      child: Container(
                    height: 30,
                    width: 20,
                    color: Colors.white,
                  )),
                )),
              ],
            ),
          ),
          const SizedBox(height: 25),
          Padding(
            padding: EdgeInsets.only(left: 10, right: 10),
            child: Center(
              child: Skeletonizer(
                  child: Container(
                height: 40,
                width: MediaQuery.of(context).size.width * 0.9,
                color: Colors.white,
              )),
            ),
          ),
          const SizedBox(height: 80),
          Column(
              children: List.generate(
                  10,
                  (index) => Skeletonizer(
                        child: Column(
                          children: [
                            Container(
                              height: 55,
                              width: double.infinity,
                              color: Colors.white,
                            ),
                            const SizedBox(height: 5),
                          ],
                        ),
                      )))
        ],
      )),
    );
  }

  Widget mainUi(BuildContext context) {
    var isShowingLoading = context.read<NotificationListBloc>().totalPage;
        context.read<NotificationListBloc>().currentPage;

    final groupedData = groupByDate(collectionMovementHistoryList);
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            customHeader(context),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
              child: Text("txt_notifications".tr(),
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600)),
            ),

            // List of Items
            (collectionMovementHistoryList.isEmpty && !isLoadingMore)
                ? const DataUnavialbleWidget()
                : Expanded(
                    child: Container(
                      color: Theme.of(context).appBarTheme.backgroundColor,
                      child: ListView.separated(
                        controller: _scrollController,
                        itemCount: groupedData.keys.length,
                        itemBuilder: (context1, index) {
                          final title = groupedData.keys.elementAt(index);
                          final items = groupedData[title]!;
                           int randomIndex =-1;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.fromLTRB(16, 12.0, 16.0, 12.0),
                                child: Text(title,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600)),
                              ),
                              ...items.map((item) {
                          randomIndex++;
                          return NotificationListItem(itemId: item.siteId?.toInt(), name: item.sharedBy?.name,shareByUserImage: item.sharedBy?.image, siteName: item.siteName, siteImage: item.siteImage,message: item.description, isOrganization: item.sharedBy?.isOrganization??false, index: randomIndex, onTap: () { 
                            if(item.siteId!=null){
                              context.read<NotificationListBloc>().add(NotificationSiteDeeplinkEvent(siteId: "${item.siteId}"));
                            }

                           }, onLongPress: () {  },);
                          })
                            ],
                          );
                        },
                        separatorBuilder: (context, index) {
                          return const Divider(
                            height: 2,
                            color: Colors.transparent,
                          );
                        },
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  Widget buildActivityTile(
      {required String itemName,
      required String? imagePath,
        required String? thumbnail,
        required bool? isSetOfImage,
      required String message,
      required Function() onTap,
      required Function() onLongPress}) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    final String? displayImage = thumbnail?.isNotEmpty == true ? thumbnail : imagePath;

    return GestureDetector(
        onTap: () {
          onTap(); // Passing the item data when tapped
        },
        onLongPress: () {
          onLongPress(); // Action for long press
        },
        child: Container(
          color: isLightMode
              ? HexColor.fromHex("#F0F0F0")
              : HexColor.fromHex("#202020"),
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
          margin: const EdgeInsets.fromLTRB(0, 5, 0, 5),
          child: Row(
            children: [
              // Item 1: Image and Name
             isSetOfImage==true?SizedBox(
          width: 60,
            height: 50,
            child: Stack(
              children: [
                // Back image
                Positioned(
                  top: 6,
                  left: 6,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: Colors.grey.shade400, width: 1),
                    ),
                    child: Image.network(
                      displayImage ?? "",
                      height: 40,
                      width: 40,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                      const Icon(Icons.image_not_supported, size: 40),
                    ),
                  ),
                ),

                // Front image
                Positioned(
                  top: 0,
                  left: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: Colors.grey.shade600, width: 1),
                      color: Colors.white,
                    ),
                    child: Image.network(
                      displayImage ?? "",
                      height: 40,
                      width: 40,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                      const Icon(Icons.image_not_supported, size: 40),
                    ),
                  ),
                ),
              ],
            ),
          )
                : Image.network(
                displayImage ?? "",
                height: 40,
                width: 40,
                errorBuilder: (BuildContext context, Object exception,
                    StackTrace? stackTrace) {
                  return const Icon(Icons.image_not_supported, size: 40);
                },
              ),
              const SizedBox(width: 10), // Space between image and text
              Expanded(
                child: Text(itemName,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(fontSize: 16)),
              ),
              const SizedBox(width: 10),
              // SizedBox(
              //   width: MediaQuery.sizeOf(context).width * 0.35,
              //   child: Row(
              //     children: [
              //
              //     ],
              //   ),
              // ),

              // Item 3: Date
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.5,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Text(
                      message,
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontSize: 14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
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
                  context.pop();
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
                        'Home'.tr(),
                        style: const TextStyle(
                          color: Colors.blue,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                )),
          ),
          Center(
            child: Text("",
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
          ),

        ],
      ),
    );
  }



  Widget buildDateField({
    required TextEditingController controller,
    required DateTime? initialDate,
    required Function(DateTime) onDateSelected,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
      child: TextField(
        readOnly: true,
        controller: controller,
        onTap: () {
          _selectDate(context, initialDate, onDateSelected);
        },
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
        decoration: const InputDecoration(
          suffixIcon: Icon(
            Icons.calendar_today,
            size: 21,
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 15),
          isDense: true,
          fillColor: Colors.transparent,
          filled: true,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
        ),
      ),
    );
  }

  String formatDate(DateTime? date) {
    if (date == null) return "txt_select_date".tr(); // Handle null case
    return DateFormat("dd MMM yyyy")
        .format(date); // Customize the format as needed
  }

  Future<void> _selectDate(BuildContext context, DateTime? selectedDate,
      Function(DateTime) onDateSelected) async {
    var picked = await DateUtil.showCustomDatePicker(context,
        initialDateStr:
            (selectedDate == null) ? null : selectedDate.toString());
    if (picked != null) onDateSelected(picked);
  }

  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });
    // Dispatch the event to load more categories
    context.read<NotificationListBloc>().currentPage += 1;
  //  context.read<NotificationListBloc>().add(ActivityHistoryGetDataEvent());
  }
}

// Widget for each row in the list
Widget itemRow(String itemName, String status, String date, String? imagePath,
    Color statusColor, context) {
  final bool isLightMode = Theme.of(context).brightness == Brightness.light;
  Widget statusWidget() {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: statusColor.withOpacity(0.4),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          status,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: Theme.of(context)
              .textTheme
              .titleSmall
              ?.copyWith(fontSize: 13, fontWeight: FontWeight.bold),
        ));
  }

  return Container(
    margin: const EdgeInsets.fromLTRB(0, 1, 0, 1),
    padding: const EdgeInsets.symmetric(vertical: 12),
    decoration: BoxDecoration(
      color: isLightMode
          ? HexColor.fromHex("#F0F0F0")
          : HexColor.fromHex("#202020"),
    ),
    child: Row(
      children: [
        const SizedBox(width: 16),
        // Item 1: Image and Name
        SizedBox(
          width: MediaQuery.sizeOf(context).width * 0.45,
          child: Row(
            children: [
              Image.network(
                imagePath ?? "",
                height: 40,
                width: 40,
                errorBuilder: (BuildContext context, Object exception,
                    StackTrace? stackTrace) {
                  return const Text('😢');
                },
              ),
              const SizedBox(width: 10), // Space between image and text
              Expanded(
                child: Text(itemName,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(fontSize: 17)),
              ),
            ],
          ),
        ),
        // Item 2: Status
        SizedBox(
          width: MediaQuery.sizeOf(context).width * 0.25,
          child: Center(child: statusWidget()),
        ),
        // Item 3: Date
        SizedBox(
          width: MediaQuery.sizeOf(context).width * 0.25,
          child: Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Text(
                date,
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontSize: 13),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

void showCustomModalBottomSheet(BuildContext context, Widget child) async {
  await showGeneralDialog(
    context: context,
    barrierLabel: "label_barrier".tr(),
    barrierDismissible: false,
    useRootNavigator: true,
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



Map<String, List<NotificationListData>> groupByDate(List<NotificationListData> data) {
  final now = DateTime.now();
  final groupedData = <String, List<NotificationListData>>{};

  // Group data by date without sorting
  for (var item in data) {
    final updatedAt = DateTime.parse(item.createdAt ?? "");
    String title;
    if (now.day == updatedAt.day) {
      title = "Today".tr();
    } else if (now.day - updatedAt.day == 1) {
      title = "Yesterday".tr();
    } else {
      title =
          "${updatedAt.year}-${updatedAt.month.toString().padLeft(2, '0')}-${updatedAt.day.toString().padLeft(2, '0')}";
    }
    groupedData.putIfAbsent(title, () => []).add(item);
  }

  // Return the grouped data without sorting
  return groupedData;
}

