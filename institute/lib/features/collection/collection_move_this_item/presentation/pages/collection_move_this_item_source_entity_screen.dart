import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/bloc/collection_move_this_item_bloc.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/bloc/collection_move_this_item_event.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/bloc/collection_move_this_item_state.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/data/models/SourceDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/SourceEntityDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/presentation/pages/new_source_entity_organization_pop_up.dart';
import 'package:tmo_institution/widgets/collection/collection_common_list_item.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/util/Debouncer.dart';
import '../../../../../../core/util/show_snackbar.dart';
import '../../../../../../widgets/data_unavialble_widget.dart';
import '../../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../collection_location/data/models/CollectionLocationItems.dart';
import 'new_entity_organization_pop_up.dart';

class CollectionMoveThisItemSourceEntityScreen extends StatefulWidget {
  static const String name = "collectionMoveThisItemSourceEntityScreen";
  const CollectionMoveThisItemSourceEntityScreen({super.key});

  @override
  State<CollectionMoveThisItemSourceEntityScreen> createState() =>
      _collectionMoveThisItemSourceEntityScreenState();
}

class _collectionMoveThisItemSourceEntityScreenState
    extends State<CollectionMoveThisItemSourceEntityScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  int deletedIndex = -1;
  final List<CollectionLocationItems> collectionLocationList =
      <CollectionLocationItems>[];
  final _debouncer = Debouncer(milliseconds: 1000);
  CollectionLocationItems? selectedSource;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    selectedSource = context.read<CollectionMoveThisItemBloc>().selectedLocationItem;
    context
        .read<CollectionMoveThisItemBloc>()
        .add(CollectionMoveThisLocationDataEvent());
    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<CollectionMoveThisItemBloc>().totalPage >
                context.read<CollectionMoveThisItemBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionMoveThisItemBloc,
        CollectionMoveThisItemState>(builder: (context, state) {
      EasyLoading.dismiss();
      if (state is CollectionMoveThisItemLoading) {
        if (collectionLocationList.isEmpty) {
          isLoadingMore = true;
          EasyLoading.show(status: 'Loading...'.tr());
        }
      } else if (state is CollectionMoveThisLocationListSuccess) {
        isLoadingMore = false;
        if (context.read<CollectionMoveThisItemBloc>().currentPage == 1) {
          collectionLocationList.clear();
        }
        collectionLocationList.addAll(state.response);
      }

      return mainUi(context);
    }, listener: (context, state) {
      if (state is CollectionMoveThisItemFail) {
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
    var isShowingLoading =
        context.read<CollectionMoveThisItemBloc>().totalPage >
            context.read<CollectionMoveThisItemBloc>().currentPage;
    return SafeArea(
      child: Container(
          color: Theme.of(context).appBarTheme.backgroundColor,
          child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customHeader(),
                searchBar(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
                  child: Text("label_item_being_move_to".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                (collectionLocationList.isEmpty && !isLoadingMore)
                    ? const DataUnavialbleWidget()
                    : Expanded(
                        child: ListView.separated(
                          controller: _scrollController,
                          itemCount: collectionLocationList.length +
                              (isShowingLoading ? 1 : 0),
                          itemBuilder: (context1, index) {
                            if (index < collectionLocationList.length) {
                              return CollectionCommonListItem(
                                itemId:
                                    collectionLocationList[index].id?.toInt(),
                                itemName: collectionLocationList[index].locationName,
                                index: index,
                                onTap: () {
                                  context
                                          .read<CollectionMoveThisItemBloc>()
                                          .selectedLocationItem =collectionLocationList[index];

                                  context
                                      .read<BottomNavigationBloc>()
                                      .isPageCollectionAddEdit = true;
                                  setState(() {
                                  });
                                  // context.pop(
                                  //     collectionLocationList[index].toJson());
                                },
                                onLongPress: () {


                                },
                                isSelected: (context
                                        .read<CollectionMoveThisItemBloc>()
                                        .selectedLocationItem
                                        ?.id ==
                                    collectionLocationList[index]
                                        .id), // Check if the item is selected
                              );
                            } else {
                              return isLoadingMore
                                  ? const Center(
                                      child: Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: CircularProgressIndicator(),
                                      ),
                                    )
                                  : null;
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
                          'btn_text_back'.tr(),
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                      TextButton(
                        onPressed: () async {
                          if (context
                                  .read<CollectionMoveThisItemBloc>()
                                  .selectedLocationItem ==
                              null) {
                            showSnackBar(context,
                                'validation_msg_select_any_option'.tr());
                            return;
                          }
                          context.pop();
                          context.pop();
                          context.pop([
                            context
                                .read<CollectionMoveThisItemBloc>()
                                .selectedInOut,
                            context
                                .read<CollectionMoveThisItemBloc>()
                                .selectedLocationItem
                          ]);
                          // print(context
                          //         .read<CollectionMoveThisItemBloc>()
                          //         .selectedSource
                          //         ?.name ??
                          //     "");
                        },
                        child: Text(
                          'btn_collection_popup_finish'.tr(),
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                )
              ])),
    );
  }

  Padding searchBar() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 5, 16, 16),
      child: SizedBox(
        height: 40,
        child: TextField(
          controller: _searchController,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 18),
          onChanged: (value) {
            _debouncer.run(() {
              context.read<CollectionMoveThisItemBloc>().totalPage = 1;
              context.read<CollectionMoveThisItemBloc>().currentPage = 1;
              context.read<CollectionMoveThisItemBloc>().search = value;
              context
                  .read<CollectionMoveThisItemBloc>()
                  .add(GetcollectionMoveThisItemSourceEntityListDataEvent());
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
                      context.read<CollectionMoveThisItemBloc>().totalPage = 1;
                      context.read<CollectionMoveThisItemBloc>().currentPage =
                          1;
                      context.read<CollectionMoveThisItemBloc>().search = "";
                      context.read<CollectionMoveThisItemBloc>().add(
                          GetcollectionMoveThisItemSourceEntityListDataEvent());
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
                  ],
                )),
          ),
          collectionLocationList.length==0?Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton(
                onPressed: () {
                  showcollectionMoveThisItemSourceEntityViewItemPopup(context);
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
            ),
          ):Container(),
        ],
      ),
    );
  }

  void showcollectionMoveThisItemSourceEntityViewItemPopup(BuildContext context,
      {SourceEntityDataItems? editObj}) {
    final collectionViewPopupBloc =
        BlocProvider.of<CollectionMoveThisItemBloc>(context);
    var result = showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return BlocProvider.value(
          value: collectionViewPopupBloc,
          child: NewEntityViewPopUp(editObj: editObj),
        );
      },
    );
    _searchController.clear();
    context.read<CollectionMoveThisItemBloc>().currentPage = 1;
    context.read<CollectionMoveThisItemBloc>().search = "";
    context
        .read<CollectionMoveThisItemBloc>()
        .add(GetcollectionMoveThisItemSourceEntityListDataEvent());
  }

  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });
    // Dispatch the event to load more categories
    context.read<CollectionMoveThisItemBloc>().currentPage += 1;
    context
        .read<CollectionMoveThisItemBloc>()
        .add(GetcollectionMoveThisItemSourceEntityListDataEvent());
  }
}
