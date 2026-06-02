import 'dart:core';
import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:tmo_institution/core/constant/images.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/presentation/pages/collection_create_new_item.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/pages/organization_plan_detail_screen.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/CollectionItemData.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/bloc/collection_item_bloc.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/bloc/collection_item_state.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/pages/collection_view_screen.dart';
import 'package:tmo_institution/widgets/data_unavialble_widget.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/Debouncer.dart';
import '../../../../../core/util/date_utils.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../collection_view/presentation/pages/individual_collection_view_screen.dart';

class CollectionItemScreen extends StatefulWidget {
  const CollectionItemScreen({super.key});

  static const String name = "CollectionItem";

  @override
  State<CollectionItemScreen> createState() => _CollectionItemScreenState();
}

class _CollectionItemScreenState extends State<CollectionItemScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _startDateController = TextEditingController(text: "label_hint_start_date".tr());
  final TextEditingController _endDateController = TextEditingController(text: "label_hint_end_date".tr());
  bool isLoadingMore = false;
  bool isDeleteItem = false;
  final List<CollectionItemData> collectionItemList = <CollectionItemData>[];
  final _debouncer = Debouncer(milliseconds: 1000);
  DateTime? startDate, endDate;

  @override
  void dispose() {
    EasyLoading.dismiss();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    //Added delay for get data
    // Future.delayed(const Duration(microseconds: 200), () {
    print(context.read<CollectionItemBloc>().organizationSubcollection);
    context.read<CollectionItemBloc>().add(const CollectionListGetDataEvent());
    // });
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<CollectionItemBloc>().totalPage >
                context.read<CollectionItemBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }




  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionItemBloc, CollectionItemState>(
        builder: (context, state) {
      EasyLoading.dismiss();
      if (state is CollectionItemListLoading) {
        EasyLoading.show(status: 'Loading...'.tr());
        // if (collectionItemList.isEmpty) {
        //   EasyLoading.show(status: 'Loading...'.tr());
        // }
      } else if (state is CollectionItemListSuccess) {
        if ((collectionItemList.length + state.response.length) > 10) {
          isLoadingMore = false;
        }
        if (context.read<CollectionItemBloc>().currentPage == 1) {
          collectionItemList.clear();
        }
        final existingIds = collectionItemList.map((item) => item.id).toSet();

        // Add elements from state.response where the id is not in existingIds
        collectionItemList.addAll(state.response.where((element) {
          return !existingIds.contains(element.id);
        }));
      } else if (state is DeleteItemListSuccess) {
        isDeleteItem = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showSnackBar(context, "Deleted Successfully");
        });
        // Reset pages if needed
        context.read<CollectionItemBloc>().currentPage = 1;
        context.read<CollectionItemBloc>().totalPage = 1;

        // Refresh the collection list
        context.read<CollectionItemBloc>().add(const CollectionListGetDataEvent());
        // // Refresh subcollection list after item deletion
        // context.read<CollectionItemBloc>().totalPage = 1;
        // context.read<CollectionItemBloc>().currentPage = 1;
        // context
        //     .read<CollectionItemBloc>()
        //     .add(const SubCollectionListGetDataEvent());
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is CollectionItemListFail) {
        try {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
            //EasyLoading.showError(state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBarNoInternet(context);

          } else if (state.failure is CacheFailure) {
            print(" CacheFailure no token");
          }
        } catch (e) {
          print("Exception no token");
        }
      }else if(state is CheckAccessPlanSuccess){
        if(state.isActive){
          _goToCreateCollection();
        }else{
          upgradePlanPopUp();
        }
      }
    });
  }

  Widget mainUi(BuildContext context) {
    var isShowingLoading = context.read<CollectionItemBloc>().totalPage >
        context.read<CollectionItemBloc>().currentPage;
        if(collectionItemList.length<10){
          isShowingLoading=false;
        }

    return  SafeArea(
        child: Container(
          color: Theme.of(context).appBarTheme.backgroundColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              customHeader(context),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
                child: Text(
                    "${context.read<CollectionItemBloc>().organizationSubcollection?.subcollection ?? ""} ${"label_header_sub_collection".tr()}",
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600)),
              ),
              // Search bar
              searchBar(),

              if (collectionItemList.isNotEmpty) buildSortableRow(context),
              // List of Items
              (collectionItemList.isEmpty && !isLoadingMore)
                  ? const DataUnavialbleWidget()
                  : Expanded(
                      child: Container(
                        color: Theme.of(context).appBarTheme.backgroundColor,
                        child: ListView.separated(
                          controller: _scrollController,
                          itemCount: collectionItemList.length +
                              (isShowingLoading ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index < collectionItemList.length) {
                              var statusStr =
                                  "${collectionItemList[index].itemStatusType?.name ?? ""} "
                                      .trim();
                              return GestureDetector(
                                onTap: () {
                                  _deleteEditItemSheet(context, index);
                                  // context.pop(collectionItemList[index].toJson());
                                },
                                child: itemRow(
                                    collectionItemList[index].name!,
                                    (statusStr.isEmpty) ? "" : statusStr,
                                    (collectionItemList[index].collectionDate !=
                                            null)
                                        ? collectionItemList[index]
                                            .collectionDate!
                                            .substring(0, 10)
                                        : "",
                                     collectionItemList[index].isVideo==true? collectionItemList[index].videoThumbnail ?? "":  collectionItemList[index].imageLink ?? "",
                                    ((collectionItemList[index]
                                                    .itemStatusType
                                                    ?.statusType ??
                                                "") ==
                                            "OUT")
                                        ? HexColor.fromHex("#EA3A3D")
                                        : HexColor.fromHex("#1AD598"),
                                    context,collectionItemList[index].itemTypeId==2),
                              );
                            } else {
                              return const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }
                          },
                          separatorBuilder: (context, index) {
                            return const Divider(
                              height: 5,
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
              context.read<CollectionItemBloc>().totalPage = 1;
              context.read<CollectionItemBloc>().currentPage = 1;
              context.read<CollectionItemBloc>().search = value;
              context
                  .read<CollectionItemBloc>()
                  .add(const CollectionListGetDataEvent());
            });
          },
          decoration: InputDecoration(
            contentPadding: EdgeInsets.zero,
            hintText: 'label_search_by_item_and_Source'.tr(),
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      context.read<CollectionItemBloc>().totalPage = 1;
                      context.read<CollectionItemBloc>().currentPage = 1;
                      context.read<CollectionItemBloc>().search = "";
                      context
                          .read<CollectionItemBloc>()
                          .add(const CollectionListGetDataEvent());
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
    return Container(
        color: Theme.of(context).appBarTheme.backgroundColor, // Explicit background color
    height: 54,
    child:   SizedBox(
      child: Stack(
        children: [
          SizedBox(
            width: 80,
            child: TextButton(
                onPressed: () {
                  context.pop(isDeleteItem);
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
            child: Text(
              '', // Add your title here
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Positioned(
            right: 0,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextButton(
                  onPressed: () {
                    // context.pushNamed(CollectionViewScreen.name);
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
                TextButton(
                  onPressed: () async {
                      context
                          .read<CollectionItemBloc>()
                          .add(CheckAccessPlanEvent());
                    // context.goNamed(CollectionCreateNewItem.name);
                    // GoRouter.of(context).goNamed(CategoryListScreen.name);

                    // var data = await context.pushNamed(
                    //     CollectionCreateNewItem.name,
                    //     extra: context
                    //         .read<CollectionItemBloc>()
                    //         .organizationSubcollection);
                    // if (data != null) {
                    //   context
                    //       .read<CollectionItemBloc>()
                    //       .add(CollectionListGetDataEvent());
                    // }
                    // GoRouter.of(context).goNamed(SubCollectionScreen.name);
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero, // Remove padding
                    minimumSize: const Size(
                        0, 0), // Set the minimum size to match the icon size
                  ),
                  child: const SizedBox(
                    width: 30,
                    height: 30,
                    child: Icon(
                      Icons.add,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ));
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
            onPressed: () {
              Navigator.of(context).pop();
              context1.read<CollectionItemBloc>().add(CollectionDeleteDataEvent(
                  collectionItemList[index].id.toString()));
              // collectionItemList.removeAt(index);
              // context.pop(true); // Return true to indicate deletion
            },
            child: Text('delete'.tr()),
          ),
        ],
      ),
    );
  }
  editData(int index) async {

    if(collectionItemList[index].itemTypeId==2 ){

var data = await context.pushNamed(CollectionViewScreen.name,
        extra: collectionItemList[index]);
    if (data != null) {
      context.read<CollectionItemBloc>().totalPage = 1;
      context.read<CollectionItemBloc>().currentPage = 1;
      context.read<CollectionItemBloc>().search = "";
      context
          .read<CollectionItemBloc>()
          .add(const CollectionListGetDataEvent());
    }
    }else{

    var data = await context.pushNamed(IndividualCollectionViewScreen.name,
        extra: collectionItemList[index]);
    if (data != null) {
      context.read<CollectionItemBloc>().totalPage = 1;
      context.read<CollectionItemBloc>().currentPage = 1;
      context.read<CollectionItemBloc>().search = "";
      context
          .read<CollectionItemBloc>()
          .add(const CollectionListGetDataEvent());
    }
    }
    

    print("Edit clicked");
  }


  upgradePlanPopUp() {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('plan_limits_exceeded'.tr()),
        content: Text('message_for_plan_upgrade'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            onPressed: () {
              Navigator.of(context).pop();
              this.context.pushNamed(OrganizationPlanDetailScreen.name);
            },
            child: Text('txt_upgrade'.tr()),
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
                    context.read<CollectionItemBloc>().startDate = "";
                    context.read<CollectionItemBloc>().endData = "";
                    startDate = null;
                    endDate = null;
                    context
                        .read<CollectionItemBloc>()
                        .add(const CollectionListGetDataEvent());
                    _startDateController.text = "label_hint_start_date".tr();
                    _endDateController.text = "label_hint_end_date".tr();
                  } else {
                    context.read<CollectionItemBloc>().startDate = "";
                    context.read<CollectionItemBloc>().endData = "";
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
                    context.read<CollectionItemBloc>().startDate =
                        DateUtil.formatDateToISO(startDate!);
                    context.read<CollectionItemBloc>().endData =
                        DateUtil.formatDateToISO(endDate!);
                    context
                        .read<CollectionItemBloc>()
                        .add(const CollectionListGetDataEvent());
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

  void _goToCreateCollection()async{
    var data = await context.pushNamed(
        CollectionCreateNewItem.name,
        extra: context
            .read<CollectionItemBloc>()
            .organizationSubcollection);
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
    context.read<CollectionItemBloc>().currentPage += 1;
    context.read<CollectionItemBloc>().add(const CollectionListGetDataEvent());
  }
}

Widget buildSortableRow(BuildContext context) {
  var totalWidth = MediaQuery.sizeOf(context).width - 40;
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
      const SizedBox(width: 20),
      SizedBox(
        width: totalWidth * 0.50,
        child: InkWell(
            onTap: () {
              context.read<CollectionItemBloc>().totalPage = 1;
              context.read<CollectionItemBloc>().currentPage = 1;
              context.read<CollectionItemBloc>().sortOrder =
                  context.read<CollectionItemBloc>().sortBy != "name"
                      ? "asc"
                      : context.read<CollectionItemBloc>().sortOrder == "asc"
                          ? "desc"
                          : "asc";
              context.read<CollectionItemBloc>().sortBy = "name";
              context
                  .read<CollectionItemBloc>()
                  .add(const CollectionListGetDataEvent());
            },
            child: sortableItem(
              "txt_header_list_item".tr(),
            )),
      ),
      SizedBox(
        width: totalWidth * 0.50,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            InkWell(
                onTap: () {
                  context.read<CollectionItemBloc>().totalPage = 1;
                  context.read<CollectionItemBloc>().currentPage = 1;
                  context.read<CollectionItemBloc>().sortOrder = context
                              .read<CollectionItemBloc>()
                              .sortBy !=
                          "source"
                      ? "asc"
                      : context.read<CollectionItemBloc>().sortOrder == "asc"
                          ? "desc"
                          : "asc";
                  context.read<CollectionItemBloc>().sortBy = "source";
                  context
                      .read<CollectionItemBloc>()
                      .add(const CollectionListGetDataEvent());
                },
                child: sortableItem("txt_header_list_item_status".tr())),
            const SizedBox(width: 10),
            InkWell(
                onTap: () {
                  context.read<CollectionItemBloc>().totalPage = 1;
                  context.read<CollectionItemBloc>().currentPage = 1;
                  context.read<CollectionItemBloc>().sortOrder = context
                              .read<CollectionItemBloc>()
                              .sortBy !=
                          "collection_date"
                      ? "asc"
                      : context.read<CollectionItemBloc>().sortOrder == "asc"
                          ? "desc"
                          : "asc";
                  context.read<CollectionItemBloc>().sortBy = "collection_date";
                  context
                      .read<CollectionItemBloc>()
                      .add(const CollectionListGetDataEvent());
                },
                child: sortableItem("txt_header_list_date".tr())),
          ],
        ),
      ),
      const SizedBox(width: 10),
    ],
  );
}

// Widget for each row in the list
Widget itemRow(String itemName, String status, String date, String? imagePath,
    Color statusColor, context,bool isSetOfimage) {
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

              isSetOfimage==true?
          SizedBox(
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
                      imagePath ?? "",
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
                      imagePath ?? "",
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
          child: Center(child: status.isEmpty ? Container() : statusWidget()),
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
