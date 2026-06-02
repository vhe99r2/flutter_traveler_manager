import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/util/Debouncer.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/CollectionMoveThisItemDataItems.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/bloc/collection_move_this_item_bloc.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/bloc/collection_move_this_item_event.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/bloc/collection_move_this_item_state.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/pages/collection_move_this_item_being_moved.dart';
import 'package:tmo_institution/widgets/collection/collection_common_list_item.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';

class CollectionMoveThisItemScreen extends StatefulWidget {
  static const String name = "CollectionMoveThisItem";

  const CollectionMoveThisItemScreen({super.key});

  @override
  State<CollectionMoveThisItemScreen> createState() =>
      _CollectionMoveThisItemViewScreenState();
}

class _CollectionMoveThisItemViewScreenState
    extends State<CollectionMoveThisItemScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final List<CollectionMoveThisItemDataItems> collectionMoveThisItemList =
      <CollectionMoveThisItemDataItems>[
     CollectionMoveThisItemDataItems(name: "label_into_the_organization_from_another_entity".tr()),
        CollectionMoveThisItemDataItems(name: "label_outside_org".tr()),
    CollectionMoveThisItemDataItems(name: "label_within_org".tr()),
  ];
  final _debouncer = Debouncer(milliseconds: 1000);
  String selectedStr = "";

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    // context
    //     .read<CollectionMoveThisItemBloc>()
    //     .add(CollectionMoveThisItemGetDataEvent());
    if (context.read<CollectionMoveThisItemBloc>().selectedInOut?.statusType ==
        "IN") {
      selectedStr = collectionMoveThisItemList[2].name ?? "";
    } else if (context
            .read<CollectionMoveThisItemBloc>()
            .selectedInOut
            ?.statusType ==
        "OUT") {
      selectedStr = collectionMoveThisItemList[1].name ?? "";
    }else if(context
        .read<CollectionMoveThisItemBloc>()
        .selectedInOut
        ?.statusType ==
        "INTO"){
      selectedStr = collectionMoveThisItemList[0].name ?? "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionMoveThisItemBloc,
        CollectionMoveThisItemState>(builder: (context, state) {
      EasyLoading.dismiss();
      if (state is CollectionMoveThisItemLoading) {
        if (collectionMoveThisItemList.isEmpty) {
          EasyLoading.show(status: 'Loading...'.tr());
        }
      } else if (state is CollectionMoveThisItemSuccess) {
        // if ((collectionMoveThisItemList.length + state.response.length) > 10) {
        //   isLoadingMore = false;
        // }
        // if (context.read<CollectionMoveThisItemBloc>().currentPage == 1) {
        //   collectionMoveThisItemList.clear();
        // }
        // collectionMoveThisItemList.addAll(state.response);
      } else if (state is DeleteCollectionMoveThisItemSuccess) {
        int index = collectionMoveThisItemList
            .indexWhere((item) => item.id?.toInt() == state.deleteId);
        if (index > -1) {
          collectionMoveThisItemList.removeAt(index);
        }
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is CreateCollectionMoveThisItemSuccess) {
        // if (_searchController.text.isNotEmpty) {
        //   if (state.createdData.name?.contains(_searchController.text) ??
        //       false) {
        //     collectionMoveThisItemList.add(state.createdData);
        //   }
        // } else {
        //   collectionMoveThisItemList.add(state.createdData);
        // }
        // EasyLoading.dismiss();

        Future.delayed(const Duration(milliseconds: 500)).then((_) {});
      } else if (state is UpadteCollectionMoveThisItemSuccess) {
        int? findIndex = collectionMoveThisItemList
            .indexWhere((obj) => obj.id == state.updateId);
        if (findIndex != -1) {
          collectionMoveThisItemList[findIndex] = state.updatedData;
        }
      } else if (state is CollectionMoveThisItemFail) {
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

  Widget mainUi(BuildContext context) {
    return SafeArea(
      child: Container(
          color: Theme.of(context).appBarTheme.backgroundColor,
          child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customHeader(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
                  child: Text("label_item_end_up".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                // (collectionMoveThisItemList.isEmpty && !isLoadingMore)
                //     ? const DataUnavialbleWidget()
                //     :

                Expanded(
                  child: Container(
                    color: Theme.of(context).appBarTheme.backgroundColor,
                    child: ListView.separated(
                      controller: _scrollController,
                      itemCount: collectionMoveThisItemList.length,
                      itemBuilder: (context1, index) {
                        if (index < collectionMoveThisItemList.length) {
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CollectionCommonListItem(
                                itemId: collectionMoveThisItemList[index]
                                    .id
                                    ?.toInt(),
                                itemName:
                                    collectionMoveThisItemList[index].name,
                                index: index,
                                onTap: () {
                                  selectedStr =
                                      collectionMoveThisItemList[index].name ??
                                          "";
                                  setState(() {});
                                  context
                                      .read<BottomNavigationBloc>()
                                      .isPageCollectionAddEdit = true;
                                  // context.pop(collectionMoveThisItemList[index]
                                  //     .toJson());
                                },
                                onLongPress: () {},
                                isSelected: (selectedStr ==
                                    collectionMoveThisItemList[index]
                                        .name), // Check if the item is selected
                              )
                            ],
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
                          height: 2,
                          color: Colors.transparent,
                        );
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          context.pop();
                        },
                        child: Text(
                          'cancel'.tr(),
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                      TextButton(
                        onPressed: () async {
                          // var data = await context.pushNamed(
                          //     CollectionMoveThisItemBeingMovedScreen.name);


                          if (selectedStr == "") {
                            showSnackBar(context,
                                'validation_msg_select_any_option'.tr());
                            return;
                          }

                          var isInOUT =
                          (selectedStr == "Within the Organization")
                              ? "IN"
                              :  selectedStr == "Outside of the Organization"?  "OUT":"INTO";

                          if (context
                                  .read<CollectionMoveThisItemBloc>()
                                  .selectedInOut ==
                              null) {
                            context
                                    .read<CollectionMoveThisItemBloc>()
                                    .selectedInOut =
                                CollectionMoveThisItemDataItems(
                                    statusType: isInOUT);
                          } else {
                            context
                                .read<CollectionMoveThisItemBloc>()
                                .selectedInOut
                                ?.setStatusType = isInOUT;
                          }

                          var data = await context.pushNamed(
                              CollectionMoveThisItemBeingMovedScreen.name,
                              extra: [
                                context
                                    .read<CollectionMoveThisItemBloc>()
                                    .selectedInOut,
                                context
                                    .read<CollectionMoveThisItemBloc>()
                                    .selectedSource
                              ]);
                        },
                        child: Text(
                          'site_crt_btn_text_next'.tr(),
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                ),
              ])),
    );
  }

  Widget customHeader() {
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
                    Positioned(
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
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero, // Remove padding
                            minimumSize: const Size(
                                0, 0), // Set the minimum size to match the icon size
                          ),
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: Icon(
                              Icons.add,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                )),
          ),

        ],
      ),
    );
  }

  void editData(int index) async {
    print("Edit clicked");
  }

  void deleteData(int index) {
    context.read<CollectionMoveThisItemBloc>().add(
        DeleteCollectionMoveThisItemEvent(
            collectionMoveThisItemList[index].id?.toInt() ?? 0));
    // collectionOwnerList.removeAt(index);
  }
}
