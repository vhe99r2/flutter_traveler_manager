import 'dart:core';
import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/constant/images.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/Activity/data/models/ActivityDataItems.dart';
import 'package:tmo_institution/features/Activity/presentation/bloc/activity_bloc.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/bloc/collection_item_bloc.dart';
import 'package:tmo_institution/widgets/data_unavialble_widget.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/Debouncer.dart';
import '../../../../../core/util/date_utils.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../collection/collection_movement_history/presentation/pages/collection_movement_history_screen.dart';
import 'activity_history_detail_screen.dart';

class ActivityHistoryScreen extends StatefulWidget {
  const ActivityHistoryScreen({super.key});

  static const String name = "ActivityScreen";

  @override
  State<ActivityHistoryScreen> createState() => _ActivityHistoryScreenState();
}

class _ActivityHistoryScreenState extends State<ActivityHistoryScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _startDateController =
      TextEditingController(text: "label_hint_start_date".tr());
  final TextEditingController _endDateController =
      TextEditingController(text: "label_hint_end_date".tr());
  bool isLoadingMore = false;
  final List<ActivityDataItems> collectionMovementHistoryList =
      <ActivityDataItems>[];
  final _debouncer = Debouncer(milliseconds: 1000);
  DateTime? startDate, endDate;

  @override
  void dispose() {
    _scrollController.dispose();
    EasyLoading.dismiss();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context.read<ActivityBloc>().add(ActivityHistoryGetDataEvent());

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<ActivityBloc>().totalPage >
                context.read<ActivityBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ActivityBloc, ActivityState>(builder: (context, state) {
      EasyLoading.dismiss();
      if (state is ActivityHistoryLoading && collectionMovementHistoryList.isEmpty) {
        // EasyLoading.show(status: 'Loading...'.tr());
        return _buildSkeletonView(context);
      } else if (state is ActivityHistorySuccess) {
        if ((collectionMovementHistoryList.length + state.response.length) >
            10) {
          isLoadingMore = false;
        }
        if (context.read<ActivityBloc>().currentPage == 1) {
          collectionMovementHistoryList.clear();
        }
        collectionMovementHistoryList.addAll(state.response);
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is ActivityHistoryFail) {
        try {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
            //EasyLoading.showError(state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context, "error_message_no_internet_available".tr());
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
    var isShowingLoading = context.read<ActivityBloc>().totalPage >
        context.read<ActivityBloc>().currentPage;

    final groupedData = groupByDate(collectionMovementHistoryList);
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            customHeader(context),
            // Search bar
            searchBar(),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
              child: Text("",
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

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(title,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600)),
                              ),
                              ...items.map((item) {
                                return buildActivityTile(
                                    imagePath: (item.thumbnail != null && item.thumbnail!.isNotEmpty)
                                        ? item.thumbnail
                                        : item.imageLink,
                                    // imagePath: item.imageLink ?? "",
                                    thumbnail: item.thumbnail,
                                    itemName: item.name ?? "",
                                    isSetOfImage: item.itemTypeId==2,
                                    message: item.updatedFields ?? "",
                                    onTap: () {
                                      print(
                                          "Collection Id---${item.collectionId}");
                                      context.pushNamed(
                                          ActivityHistoryDetailScreen.name,
                                          extra: [
                                            // item.imageLink,
                                            (item.thumbnail != null && item.thumbnail!.isNotEmpty)
                                                ? item.thumbnail
                                                : item.imageLink,
                                            item.collectionId,
                                            item.childCollectionId
                                          ]);
                                    },
                                    onLongPress: () {});
                              }),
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
                      const Icon(Icons.image_not_supported, size: 20),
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
                      const Icon(Icons.image_not_supported, size: 20),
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

  Padding searchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
      child: SizedBox(
        height: 40,
        child: TextField(
          controller: _searchController,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 18),
          onChanged: (value) {
            _debouncer.run(() {
              context.read<ActivityBloc>().totalPage = 1;
              context.read<ActivityBloc>().currentPage = 1;
              context.read<ActivityBloc>().search = value;
              context.read<ActivityBloc>().add(ActivityListGetDataEvent());
            });
          },
          decoration: InputDecoration(
            contentPadding: EdgeInsets.zero,
            hintText: 'hint_txt_search'.tr(),
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      context.read<ActivityBloc>().totalPage = 1;
                      context.read<ActivityBloc>().currentPage = 1;
                      context.read<ActivityBloc>().search = "";
                      context
                          .read<ActivityBloc>()
                          .add(ActivityListGetDataEvent());
                    },
                  )
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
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
                        'btn_text_back'.tr(),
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
            child: Text("txt_activity".tr(),
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
          ),
          Positioned(
            right: 8,
            child: TextButton(
              onPressed: () {
                _showFilterPopup(context);
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero, // Remove padding
                minimumSize: const Size(
                    0, 0), // Set the minimum size to match the icon size
              ),
              child: SizedBox(
                width: 20,
                height: 20,
                child: Image.asset(
                  kFilterIcon,
                  color: Colors.blue,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterPopup(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(8, 12, 8, 10),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {
                  if (endDate != null && startDate != null) {
                    context.read<ActivityBloc>().startDate = "";
                    context.read<ActivityBloc>().endData = "";
                    startDate = null;
                    endDate = null;
                    context
                        .read<ActivityBloc>()
                        .add(ActivityListGetDataEvent());
                    _startDateController.text = "label_hint_start_date".tr();
                    _endDateController.text = "label_hint_end_date".tr();
                  } else {
                    context.read<ActivityBloc>().startDate = "";
                    context.read<ActivityBloc>().endData = "";
                    startDate = null;
                    endDate = null;
                    _startDateController.text = "label_hint_start_date".tr();
                    _endDateController.text = "label_hint_end_date".tr();
                  }
                  Navigator.pop(context);
                },
                child: const Row(
                  children: [
                    Icon(Icons.close, color: Colors.grey),
                  ],
                ),
              ),
              Text("label_filter".tr()),
              TextButton(
                onPressed: () {
                  if (startDate != null &&
                      endDate != null &&
                      endDate!.isBefore(startDate!)) {
                    showSnackBar(
                        context,
                        "validation_message_end_date_greater_than_start_date"
                            .tr());
                  } else if (startDate != null && endDate != null) {
                    context.read<ActivityBloc>().startDate =
                        DateUtil.formatDateToISO(startDate!);
                    context.read<ActivityBloc>().endData =
                        DateUtil.formatDateToISO(endDate!);
                    context.read<ActivityBloc>().currentPage = 1;
                    context
                        .read<ActivityBloc>()
                        .add(ActivityListGetDataEvent());
                    Navigator.pop(context);
                    print("Filter: $startDate to $endDate");
                  } else {
                    print("Select both dates");
                    showSnackBar(context,
                        "validation_message_select_start_end_dates".tr());
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Text(
                    "label_apply".tr(),
                    style: const TextStyle(color: Colors.blue),
                  ),
                ),
              ),
            ],
          ),
          buildDateField(
              controller: _startDateController,
              initialDate: startDate,
              onDateSelected: (pickedDate) {
                startDate = pickedDate;
                _startDateController.text =
                    "${"date_start".tr()}: ${formatDate(startDate)}";
              }),
          const Divider(height: 1),
          buildDateField(
              controller: _endDateController,
              initialDate: endDate,
              onDateSelected: (pickedDate) {
                endDate = pickedDate;
                _endDateController.text =
                    "${"date_end".tr()}: ${formatDate(endDate)}";
              }),
        ]),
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
    context.read<ActivityBloc>().currentPage += 1;
    context.read<ActivityBloc>().add(ActivityHistoryGetDataEvent());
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

Map<String, List<ActivityDataItems>> groupByDate(List<ActivityDataItems> data) {
  final now = DateTime.now();
  final groupedData = <String, List<ActivityDataItems>>{};

  // Group data by date without sorting
  for (var item in data) {
    final updatedAt = DateTime.parse(item.createdAt ?? "");
    String title;
    if (now.difference(updatedAt).inDays == 0) {
      title = "txt_label_today".tr();
    } else if (now.difference(updatedAt).inDays == 1) {
      title = "txt_label_yesterday".tr();
    } else {
      title =
          "${updatedAt.year}-${updatedAt.month.toString().padLeft(2, '0')}-${updatedAt.day.toString().padLeft(2, '0')}";
    }
    groupedData.putIfAbsent(title, () => []).add(item);
  }

  // Return the grouped data without sorting
  return groupedData;
}
// Map<String, List<ActivityDataItems>> groupByDate(List<ActivityDataItems> data) {
//   final now = DateTime.now();
//   final groupedData = <String, List<ActivityDataItems>>{};
//
//   for (var item in data) {
//     final updatedAt = DateTime.parse(item.createdAt ?? "");
//     String title;
//     if (now.difference(updatedAt).inDays == 0) {
//       title = "txt_label_today".tr();
//     } else if (now.difference(updatedAt).inDays == 1) {
//       title = "txt_label_yesterday".tr();
//     } else {
//       title =
//           "${updatedAt.year}-${updatedAt.month.toString().padLeft(2, '0')}-${updatedAt.day.toString().padLeft(2, '0')}";
//     }
//     groupedData.putIfAbsent(title, () => []).add(item);
//   }
//
//   // Sort the grouped data in descending order of key priority
//   final sortedKeys = groupedData.keys.toList()
//     ..sort((a, b) {
//       final keyPriority = {
//         "Today": 0,
//         "Yesterday": 1,
//       };
//
//       // Assign priority for known keys or parse the date for custom keys
//       final aPriority =
//           keyPriority[a] ?? DateTime.parse(a).millisecondsSinceEpoch;
//       final bPriority =
//           keyPriority[b] ?? DateTime.parse(b).millisecondsSinceEpoch;
//       return aPriority.compareTo(bPriority);
//     });
//   // Return a sorted map based on the ordered keys
//   return {
//     for (var key in sortedKeys) key: groupedData[key]!,
//   };
// }
