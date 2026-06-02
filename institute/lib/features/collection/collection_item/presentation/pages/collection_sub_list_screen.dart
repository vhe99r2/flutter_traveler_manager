import 'dart:core';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/constant/images.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/presentation/pages/collection_create_new_item.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/CollectionItemData.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/bloc/collection_item_bloc.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/bloc/collection_item_state.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/pages/collection_item_screen.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/SubCollectionListDataItems.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/create_subcollection_usecase.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/update_subcollection_usecase.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/presentation/pages/new_sub_collection_pop_up.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/pages/collection_view_screen.dart';
import 'package:tmo_institution/widgets/data_unavialble_widget.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/Debouncer.dart';
import '../../../../../core/util/show_snackbar.dart';

class CollectionSubListScreen extends StatefulWidget {
  const CollectionSubListScreen({super.key});

  static const String name = "CollectionFolderList";

  @override
  State<CollectionSubListScreen> createState() =>
      _CollectionSubListScreenState();
}

class _CollectionSubListScreenState extends State<CollectionSubListScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  bool isLoadingMore = false;
  final List<SubCollectionListDataItems> subCollectionItemList = [];
  final _debouncer = Debouncer(milliseconds: 1000);

  @override
  void dispose() {
    EasyLoading.dismiss(); // Ensure loader stops if user exits while loading
    _scrollController.dispose();
    super.dispose();
  }

  void hitApi() {
    context
        .read<CollectionItemBloc>()
        .add(const SubCollectionListGetDataEvent());
  }

  @override
  void initState() {
    super.initState();

    context
        .read<CollectionItemBloc>()
        .add(const SubCollectionListGetDataEvent());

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
      if (state is CollectionItemListLoading && subCollectionItemList.isEmpty) {
        // EasyLoading.show(status: 'Loading...'.tr());
        return _buildSkeletonView(context);
        // if (subCollectionItemList.isEmpty) {
        //   EasyLoading.show(status: 'Loading...'.tr());
        // }
      } else if (state is DeleteItemListSuccess) {
        //  showSnackBar(context, " Deleted Successfully");
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is UpdateSubCollectionSuccess) {
        var updateIndex = subCollectionItemList
            .indexWhere((obj) => ((obj.id ?? 0) == state.updateId));
        subCollectionItemList[updateIndex]
            .setSubcollection(state.createdData.subcollection ?? "");
        showSnackBar(context, "msg_sub_collection_update".tr());
      } else if (state is DeleteSubCollectionSuccess) {
        var deleteIndex = subCollectionItemList
            .indexWhere((obj) => ((obj.id ?? 0) == state.deleteId));
        subCollectionItemList.removeAt(deleteIndex);
        showSnackBar(context, "msg_sub_collection_delete".tr());
      } else if (state is CreateSubCollectionSuccess) {
        context.read<CollectionItemBloc>().currentPage = 1;
        context
            .read<CollectionItemBloc>()
            .add(const SubCollectionListGetDataEvent());
        showSnackBar(context, "collection_created_successfully".tr());
      } else if (state is SubCollectionListSuccess) {
        if ((subCollectionItemList.length + (state.response?.length ?? 0)) >
            10) {
          isLoadingMore = false;
        }
        if (context.read<CollectionItemBloc>().currentPage == 1) {
          subCollectionItemList.clear();
        }
        final existingIds =
            subCollectionItemList.map((item) => item.id).toSet();

        // Add elements from state.response where the id is not in existingIds
        subCollectionItemList.addAll(state.response!.where((element) {
          return !existingIds.contains(element.id);
        }));
      } else if (state is CollectionItemListFail) {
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
      }
    });
  }

  Widget _buildSkeletonView(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 10, right: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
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
                  ],
                ),
                Skeletonizer(
                    child: Container(
                  height: 30,
                  width: 20,
                  color: Colors.white,
                )),
              ],
            ),
          ),
          20.heightBox,
          Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Skeletonizer(
                    child: Text(
                  "Collections",
                  style: TextStyle(fontSize: 20),
                )),
              ),
              const SizedBox(height: 20),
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
              const SizedBox(height: 20),
              Skeletonizer(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 15,
                  itemBuilder: (context, index) => Column(
                    children: [
                      Container(
                        height: 55,
                        width: double.infinity,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 5),
                    ],
                  ),
                ),
              )
            ],
          ),
        ],
      )),
    );
  }

  Widget mainUi(BuildContext context) {
    var isShowingLoading = context.read<CollectionItemBloc>().totalPage >
        context.read<CollectionItemBloc>().currentPage;
    if (subCollectionItemList.length < 10) {
      isShowingLoading = false;
    }
    return SafeArea(
      child: Container(
        color: Theme.of(context).appBarTheme.backgroundColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            customHeader(context),
            // Search bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
              child: Text("label_header_collection".tr(),
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w600)),
            ),

            searchBar(),
            if (subCollectionItemList.isNotEmpty) buildSortableRow(context),

            // List of Items
            (subCollectionItemList.isEmpty && !isLoadingMore)
                ? const DataUnavialbleWidget()
                : Expanded(
                    child: Container(
                      color: Theme.of(context).appBarTheme.backgroundColor,
                      child: ListView.separated(
                        controller: _scrollController,
                        itemCount: subCollectionItemList.length +
                            (isShowingLoading ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index < subCollectionItemList.length) {
                            var totalCount =
                                "${subCollectionItemList[index].organizationCollectionCount ?? ""} "
                                    .trim();
                            return GestureDetector(
                              onLongPress: () async {
                                _deleteEditItemSheet(context, index);
                              },
                              onTap: () async {
                                final result = await context.pushNamed(
                                    CollectionItemScreen.name,
                                    extra: subCollectionItemList[index]);
                                print("Above Result ----->>>>>>>");
                                if (result == true) {
                                  print("Under Result ----->>>>>>>");
                                  hitApi();
                                }

                                // context.pop(subCollectionItemList[index].toJson());
                              },
                              // onTap: () async {
                              //   final result = await context.pushNamed(CollectionItemScreen.name,
                              //       extra: subCollectionItemList[index]);
                              //   // context.pop(subCollectionItemList[index].toJson());
                              //   if (result == true) {
                              //     // Refresh the subcollection list if an item was deleted
                              //     context.read<CollectionItemBloc>().totalPage = 1;
                              //     context.read<CollectionItemBloc>().currentPage = 1;
                              //     context
                              //         .read<CollectionItemBloc>()
                              //         .add(const SubCollectionListGetDataEvent());
                              //   }
                              //
                              // },
                              child: itemRow(
                                  subCollectionItemList[index].subcollection!,
                                  totalCount,
                                  (subCollectionItemList[index].createdAt !=
                                          null)
                                      ? subCollectionItemList[index]
                                          .createdAt!
                                          .substring(0, 10)
                                      : "",
                                  context),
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
                  .add(const SubCollectionListGetDataEvent());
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
                          .add(const SubCollectionListGetDataEvent());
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
      color: Theme.of(context)
          .appBarTheme
          .backgroundColor, // Explicit background color
      height: 54,
      child: Stack(
        children: [
          // Back button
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
                      size: 18,
                    ),
                  ),
                  Positioned(
                    left: 14,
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
              ),
            ),
          ),
          // Title in center (optional)
          Center(
            child: Text(
              '', // Add your title here
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          // Right actions
          Positioned(
            right: 0,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextButton(
                  onPressed: () async {
                    _showNewSubcollectionPopup(context);
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 0),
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
    );
  }

  void _showNewSubcollectionPopup(BuildContext context1,
      {String name = "", int index = 0}) {
    print(context1.read<CollectionItemBloc>().organizationSubcollection);

    final TextEditingController nameController =
        TextEditingController(text: name);
    var isUpdate = (name != "");

    showCupertinoDialog(
      context: context1,
      builder: (context) => CupertinoAlertDialog(
        title: Text(
            isUpdate ? 'update_subcollection'.tr() : 'new_subcollection'.tr()),
        content: Column(
          children: [
            Text('please_provide_a_name_for_this_subcollection'.tr()),
            SizedBox(height: 10),
            CupertinoTextField(
              controller: nameController,
              maxLength: 50,
              placeholder: 'subcollection_name'.tr(),
              placeholderStyle: TextStyle(
                color: CupertinoColors.systemGrey,
              ),
              style: TextStyle(
                color: CupertinoColors.label.resolveFrom(context),
              ),
              decoration: BoxDecoration(
                color: CupertinoColors.systemGrey6.resolveFrom(context),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.all(12),
            ),
          ],
        ),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            child:
                Text(isUpdate ? 'site_crt_btn_text_update'.tr() : 'add'.tr()),
            onPressed: () {
              // Handle the submission of the form
              final name = nameController.text;

              if (name.isNotEmpty) {
                Navigator.of(context).pop();
                if (isUpdate) {
                  context1.read<CollectionItemBloc>().add(
                      UpdateSubCollectionEvent(
                          UpdateSubCollectionParams(
                              subCollection:
                                  UpdateCollectionSubCollectionParams(
                                      subCollection: nameController.text),
                              updateId: (subCollectionItemList[index].id ?? 0)
                                  .toInt()),
                          (subCollectionItemList[index].id ?? 0).toInt()));
                } else {
                  context1.read<CollectionItemBloc>().add(
                      CreateSubCollectionListEvent(CreateSubCollectionParams(
                          subCollection: nameController.text)));
                }
              } else {
                // Show an error message if fields are empty
                showSnackBar(
                    context, 'Please fill Subcollection name field.'.tr());
              }
            },
          ),
        ],
      ),
    );
  }

  void _deleteEditItemSheet(BuildContext context1, int index) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text('selected_item_options'.tr()),
        // Title of the action sheet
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
    _showNewSubcollectionPopup(context,
        name: (subCollectionItemList[index].subcollection ?? ""), index: index);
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
            onPressed: () {
              // context1.read<CollectionItemBloc>().add(CollectionDeleteDataEvent(
              //     subCollectionItemList[index].id.toString()));
              context1.read<CollectionItemBloc>().add(DeleteSubCollectionEvent(
                  subCollectionItemList[index],
                  subCollectionItemList[index].id?.toInt() ?? 0));
              Navigator.of(context).pop();
            },
            child: Text('delete'.tr()),
          ),
        ],
      ),
    );
  }
  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });
    // Dispatch the event to load more categories
    context.read<CollectionItemBloc>().currentPage += 1;
    context
        .read<CollectionItemBloc>()
        .add(const SubCollectionListGetDataEvent());
  }
}

Widget buildSortableRow(BuildContext context) {
  var totalWidth = MediaQuery.sizeOf(context).width - 30;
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
        // const Stack(
        //   alignment: Alignment.center,
        //   children: [
        //     Icon(
        //       Icons.arrow_drop_up_rounded,
        //       size: 30,
        //       color: Colors.grey,
        //     ),
        //     Positioned(
        //       top: 8,
        //       child: Icon(
        //         Icons.arrow_drop_down_rounded,
        //         size: 30,
        //         color: Colors.grey,
        //       ),
        //     ),
        //   ],
        // ),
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
              // context
              //     .read<CollectionItemBloc>()
              //     .add(const CollectionListGetDataEvent());
            },
            child: sortableItem(
              "Subcollection".tr(),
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
                  // context
                  //     .read<CollectionItemBloc>()
                  //     .add(const CollectionListGetDataEvent());
                },
                child: sortableItem("items".tr())),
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
                  // context
                  //     .read<CollectionItemBloc>()
                  //     .add(const CollectionListGetDataEvent());
                },
                child: sortableItem("txt_header_list_date".tr())),
          ],
        ),
      ),
    ],
  );
}

// Widget for each row in the list
Widget itemRow(String itemName, String totalCount, String date, context) {
  final bool isLightMode = Theme.of(context).brightness == Brightness.light;
  Widget statusWidget() {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Text(
          totalCount,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: Theme.of(context)
              .textTheme
              .titleSmall
              ?.copyWith(fontSize: 13, fontWeight: FontWeight.bold),
        ));
  }

  var totalWidth = MediaQuery.sizeOf(context).width - 30;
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
        const SizedBox(width: 20),
        // Item 1: Image and Name
        SizedBox(
          width: totalWidth * 0.50,
          child: Row(
            children: [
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
          width: totalWidth * 0.25,
          child:
              Center(child: totalCount.isEmpty ? Container() : statusWidget()),
        ),
        // Item 3: Date
        SizedBox(
          width: totalWidth * 0.25,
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
        const SizedBox(width: 10),
      ],
    ),
  );
}
