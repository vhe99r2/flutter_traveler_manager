import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/util/Debouncer.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionDataItems.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/presentation/bloc/collection_acquisition_bloc.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/presentation/bloc/collection_acquisition_event.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/presentation/bloc/collection_acquisition_state.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/presentation/pages/new_collection_acquisition_pop_up.dart';
import 'package:tmo_institution/widgets/collection/collection_common_action.dart';
import 'package:tmo_institution/widgets/collection/collection_common_list_item.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../../widgets/data_unavialble_widget.dart';

class CollectionAcquisitionScreen extends StatefulWidget {
  static const String name = "CollectionAcquisition";

  const CollectionAcquisitionScreen({super.key});

  @override
  State<CollectionAcquisitionScreen> createState() =>
      _CollectionAcquisitionViewScreenState();
}

class _CollectionAcquisitionViewScreenState
    extends State<CollectionAcquisitionScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final List<CollectionAcquisitionDataItems> collectionAcquisitionList =
      <CollectionAcquisitionDataItems>[];
  final _debouncer = Debouncer(milliseconds: 1000);

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context
        .read<CollectionAcquisitionBloc>()
        .add(CollectionAcquisitionGetDataEvent());

    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<CollectionAcquisitionBloc>().totalPage >
                context.read<CollectionAcquisitionBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionAcquisitionBloc, CollectionAcquisitionState>(
        builder: (context, state) {
          EasyLoading.dismiss();
          if (state is CollectionAcquisitionLoading) {
            if (collectionAcquisitionList.isEmpty) {
              EasyLoading.show(status: 'Loading...'.tr());
            }
          } else if (state is CollectionAcquisitionSuccess) {
            if ((collectionAcquisitionList.length + state.response.length) > 10) {
              isLoadingMore = false;
            }
            if (context.read<CollectionAcquisitionBloc>().currentPage == 1) {
              collectionAcquisitionList.clear();
            }
            collectionAcquisitionList.addAll(state.response);
          } else if (state is DeleteCollectionAcquisitionSuccess) {
            int index = collectionAcquisitionList
                .indexWhere((item) => item.id?.toInt() == state.deleteId);
            if (index > -1) {
              collectionAcquisitionList.removeAt(index);
            }
          }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is CreateCollectionAcquisitionSuccess) {
        // if (_searchController.text.isNotEmpty) {
        //   if (state.createdData.name?.contains(_searchController.text) ??
        //       false) {
        //     collectionAcquisitionList.add(state.createdData);
        //   }
        // } else {
        //   collectionAcquisitionList.add(state.createdData);
        // }
        // EasyLoading.dismiss();

        Future.delayed(const Duration(milliseconds: 500)).then((_) {
          showSnackBar(context, "message_success_acquisition_created".tr());
        });
      } else if (state is UpadteCollectionAcquisitionSuccess) {
        int? findIndex = collectionAcquisitionList
            .indexWhere((obj) => obj.id == state.updateId);
        if (findIndex != -1) {
          collectionAcquisitionList[findIndex] = state.updatedData;
          if (context.read<CollectionAcquisitionBloc>().selectedItem?.id ==
              collectionAcquisitionList[findIndex].id) {
            context.read<CollectionAcquisitionBloc>().selectedItem =
                state.updatedData;
          }
        }
      } else if (state is CollectionAcquisitionFail) {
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

  Widget mainUi(BuildContext context) {
    var isShowingLoading = context.read<CollectionAcquisitionBloc>().totalPage >
        context.read<CollectionAcquisitionBloc>().currentPage;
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
                  child: Text("label_header_acquisition".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                (collectionAcquisitionList.isEmpty && !isLoadingMore)
                    ? const DataUnavialbleWidget()
                    : Expanded(
                        child: Container(
                          color: Theme.of(context).appBarTheme.backgroundColor,
                          child: ListView.separated(
                            controller: _scrollController,
                            itemCount: collectionAcquisitionList.length +
                                (isShowingLoading ? 1 : 0),
                            itemBuilder: (context1, index) {
                              if (index < collectionAcquisitionList.length) {
                                print(
                                    "Id test-->${context.read<CollectionAcquisitionBloc>().selectedItem?.id == collectionAcquisitionList[index].id}   ${context.read<CollectionAcquisitionBloc>().selectedItem?.id} ${collectionAcquisitionList[index].id} ");

                                return CollectionCommonListItem(
                                  itemId: collectionAcquisitionList[index]
                                      .id
                                      ?.toInt(),
                                  itemName:
                                      collectionAcquisitionList[index].name,
                                  index: index,
                                  onTap: () {
                                    context.pop(collectionAcquisitionList[index]
                                        .toJson());
                                  },
                                  onLongPress: () {
                                    CollectionCommonAction.showActionSheet(
                                        context,
                                        context1,
                                        index,
                                        context
                                                .read<
                                                    CollectionAcquisitionBloc>()
                                                .selectedItem
                                                ?.id ==
                                            collectionAcquisitionList[index].id,
                                        editData,
                                        deleteData);
                                  },
                                  isSelected: context
                                          .read<CollectionAcquisitionBloc>()
                                          .selectedItem
                                          ?.id ==
                                      collectionAcquisitionList[index]
                                          .id, // Check if the item is selected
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
                  context.pop(context
                      .read<CollectionAcquisitionBloc>()
                      .selectedItem
                      ?.toJson());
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
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton(
                onPressed: () {
                  showCollectionAcquisitionViewPopup(context);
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
          ),
        ],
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
              context.read<CollectionAcquisitionBloc>().totalPage = 1;
              context.read<CollectionAcquisitionBloc>().currentPage = 1;
              context.read<CollectionAcquisitionBloc>().search = value;
              context
                  .read<CollectionAcquisitionBloc>()
                  .add(CollectionAcquisitionGetDataEvent());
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
                      context.read<CollectionAcquisitionBloc>().totalPage = 1;
                      context.read<CollectionAcquisitionBloc>().currentPage = 1;
                      context.read<CollectionAcquisitionBloc>().search = "";
                      context.read<CollectionAcquisitionBloc>().add(CollectionAcquisitionGetDataEvent());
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

  void showCollectionAcquisitionViewPopup(BuildContext context,
      {CollectionAcquisitionDataItems? editObj}) async {
    final collectionViewPopupBloc =
        BlocProvider.of<CollectionAcquisitionBloc>(context);
    final result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return BlocProvider.value(
          value: collectionViewPopupBloc,
          child: NewCollectionAcquisitionViewPopUp(editObj),
        );
      },
    );

    if (result != null) {
      _searchController.clear();
      context.read<CollectionAcquisitionBloc>().currentPage = 1;
      context.read<CollectionAcquisitionBloc>().search = "";
      context
          .read<CollectionAcquisitionBloc>()
          .add(CollectionAcquisitionGetDataEvent());
    }
  }

  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });

    // Dispatch the event to load more categories
    context.read<CollectionAcquisitionBloc>().currentPage += 1;
    context
        .read<CollectionAcquisitionBloc>()
        .add(CollectionAcquisitionGetDataEvent());
  }

  void editData(int index) async {
    showCollectionAcquisitionViewPopup(context,
        editObj: collectionAcquisitionList[index]);
    print("Edit clicked");
  }

  void deleteData(int index) {
    context.read<CollectionAcquisitionBloc>().add(
        DeleteCollectionAcquisitionEvent(
            collectionAcquisitionList[index].id?.toInt() ?? 0));
    // collectionAcquisitionList.removeAt(index);
  }
}
