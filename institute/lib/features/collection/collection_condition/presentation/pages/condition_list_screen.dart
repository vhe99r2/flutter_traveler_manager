import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/util/Debouncer.dart';
import 'package:tmo_institution/features/collection/collection_condition/data/models/ConditionListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_condition/presentation/bloc/collection_condition_bloc.dart';
import 'package:tmo_institution/features/collection/collection_condition/presentation/pages/new_condition_pop_up.dart';
import 'package:tmo_institution/widgets/collection/collection_common_action.dart';
import 'package:tmo_institution/widgets/collection/collection_common_list_item.dart';
import 'package:tmo_institution/widgets/data_unavialble_widget.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';

class ConditionListScreen extends StatefulWidget {
  static const String name = "ConditionList";
  const ConditionListScreen({super.key});

  @override
  State<ConditionListScreen> createState() => _ConditionListScreenState();
}

class _ConditionListScreenState extends State<ConditionListScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final List<ConditionListDataItem> conditionList = <ConditionListDataItem>[];
  final _debouncer = Debouncer(milliseconds: 1000);

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context.read<CollectionConditionBloc>().add(GetConditionListDataEvent());

    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<CollectionConditionBloc>().totalPage >
                context.read<CollectionConditionBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionConditionBloc, CollectionConditionState>(
        builder: (context, state) {
      EasyLoading.dismiss();
      if (state is ConditionListLoading) {
        if (conditionList.isEmpty) {
          EasyLoading.show(status: 'Loading...'.tr());
        }
      } else if (state is ConditionListSuccess) {
        if ((conditionList.length + state.response.length) > 10) {
          isLoadingMore = false;
        }
        if (context.read<CollectionConditionBloc>().currentPage == 1) {
          conditionList.clear();
        }
        conditionList.addAll(state.response);
      } else if (state is DeleteConditionSuccess) {

      } else if (state is CreateConditionSuccess) {
        // if (_searchController.text.isNotEmpty) {
        //   if (state.createdData.condition
        //           ?.contains(_searchController.text) ??
        //       false) {
        //     conditionList.add(state.createdData);
        //   }
        // } else {
        //   conditionList.add(state.createdData);
        // }
        // Timer(const Duration(microseconds: 500), () {
        //   showSnackBar(context, "Condition Created successfully");
        // });
        // context..read<CollectionConditionBloc>().currentPage = 1;
        // context
        //     .read<CollectionConditionBloc>()
        //     .add(GetConditionListDataEvent());
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is UpdateConditionSuccess) {
        int? findIndex =
            conditionList.indexWhere((obj) => obj.id == state.updateId);
        if (findIndex != -1) {
          conditionList[findIndex] = state.createdData;
          if (context.read<CollectionConditionBloc>().selectedItem?.id ==
              conditionList[findIndex].id) {
            context.read<CollectionConditionBloc>().selectedItem =
                state.createdData;
          }
        }
      } else if(state is DeleteConditionSuccess){
        int index = conditionList
            .indexWhere((item) => item.id?.toInt() == state.deleteId);
        if (index > -1) {
          conditionList.removeAt(index);
        }
        showSnackBar(context, "msg_deleted_successfully".tr());
      }
      else if (state is ConditionListFail) {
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

  Widget customHeader() {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          SizedBox(
            width: 80,
            child: TextButton(
                onPressed: () {
                  for (var element in conditionList) {
                    if (context
                            .read<CollectionConditionBloc>()
                            .selectedItem
                            ?.id ==
                        element.id) {
                      context.read<CollectionConditionBloc>().selectedItem =
                          element;
                    }
                  }

                  context.pop(context
                      .read<CollectionConditionBloc>()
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
                  showNewConditionViewPopUp(context);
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

  Widget mainUi(BuildContext context) {
    var isShowingLoading = context.read<CollectionConditionBloc>().totalPage >
        context.read<CollectionConditionBloc>().currentPage;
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
                  child: Text("label_header_condition".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                (conditionList.isEmpty)
                    ? const DataUnavialbleWidget()
                    : Expanded(
                        child: ListView.separated(
                          controller: _scrollController,
                          itemCount:
                              conditionList.length + (isShowingLoading ? 1 : 0),
                          itemBuilder: (context1, index) {
                            if (index < conditionList.length) {
                              return CollectionCommonListItem(
                                itemId: conditionList[index].id?.toInt(),
                                itemName: conditionList[index].condition,
                                index: index,
                                onTap: () {
                                  context.pop(conditionList[index].toJson());
                                },
                                onLongPress: () {
                                  CollectionCommonAction.showActionSheet(
                                      context,
                                      context1,
                                      index,
                                      context
                                              .read<CollectionConditionBloc>()
                                              .selectedItem
                                              ?.id ==
                                          conditionList[index].id,
                                      editData,
                                      deleteData);
                                },
                                isSelected: context
                                        .read<CollectionConditionBloc>()
                                        .selectedItem
                                        ?.id ==
                                    conditionList[index]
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
              ])),
    );
  }

  void showNewConditionViewPopUp(BuildContext context,
      {ConditionListDataItem? editObj}) async {
    final collectionViewPopupBloc =
        BlocProvider.of<CollectionConditionBloc>(context);
    final result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return BlocProvider.value(
          value: collectionViewPopupBloc,
          child: NewConditionViewPopUp(editObj),
        );
      },
    );

    if (result != null) {
      context.read<CollectionConditionBloc>().currentPage = 1;
      context.read<CollectionConditionBloc>().search = "";
      context.read<CollectionConditionBloc>().add(GetConditionListDataEvent());
    }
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
              context.read<CollectionConditionBloc>().totalPage = 1;
              context.read<CollectionConditionBloc>().currentPage = 1;
              context.read<CollectionConditionBloc>().search = value;
              context
                  .read<CollectionConditionBloc>()
                  .add(GetConditionListDataEvent());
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
                      context.read<CollectionConditionBloc>().totalPage = 1;
                      context.read<CollectionConditionBloc>().currentPage = 1;
                      context.read<CollectionConditionBloc>().search = "";
                      context
                          .read<CollectionConditionBloc>()
                          .add(GetConditionListDataEvent());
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

  void editData(int index) async {
    showNewConditionViewPopUp(context, editObj: conditionList[index]);
    print("Edit clicked");
  }

  void deleteData(int index) {
    context
        .read<CollectionConditionBloc>()
        .add(DeleteConditionEvent(conditionList[index].id?.toInt() ?? 0));
    //  conditionList.removeAt(index);
  }

  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });

    // Dispatch the event to load more categories
    context.read<CollectionConditionBloc>().currentPage += 1;
    context.read<CollectionConditionBloc>().add(GetConditionListDataEvent());
  }
}
