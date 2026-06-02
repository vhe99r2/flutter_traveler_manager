import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/SourceContactEntityDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/delete_source_contact_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/presentation/bloc/source_contact_entity_bloc.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/presentation/bloc/source_contact_entity_event.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/presentation/bloc/source_contact_entity_state.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/presentation/pages/new_source_contact_entity_organization_pop_up.dart';
import 'package:tmo_institution/widgets/collection/collection_common_action.dart';
import 'package:tmo_institution/widgets/collection/collection_common_list_item.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/util/Debouncer.dart';
import '../../../../../../core/util/show_snackbar.dart';
import '../../../../../../widgets/data_unavialble_widget.dart';
import '../../../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';

class SourceContactEntityScreen extends StatefulWidget {
  static const String name = "SourceContactEntityScreen";

  const SourceContactEntityScreen({super.key});

  @override
  State<SourceContactEntityScreen> createState() =>
      _SourceContactEntityScreenState();
}

class _SourceContactEntityScreenState extends State<SourceContactEntityScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  int deletedIndex = -1;
  final List<SourceContactEntityDataItems> collectionLocationList =
      <SourceContactEntityDataItems>[];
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
        .read<SourceContactEntityBloc>()
        .add(GetSourceContactEntityListDataEvent());

    context.read<SourceContactEntityBloc>().title =
        context.read<SourceContactEntityBloc>().isContact
            ? "label_add_entity_contact".tr()
            : "label_souce_entity".tr();
    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<SourceContactEntityBloc>().totalPage >
                context.read<SourceContactEntityBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SourceContactEntityBloc, SourceContactEntityState>(
        builder: (context, state) {

      EasyLoading.dismiss();
      if (state is SourceContactEntityListLoading && collectionLocationList.isEmpty) {
        // if (collectionLocationList.isEmpty) {
          isLoadingMore = true;
          // EasyLoading.show(status: 'Loading...'.tr());
          return _buildSkeletonView(context);
        // }
      } else if (state is SourceContactEntityListSuccess) {
        isLoadingMore = false;
        if (context.read<SourceContactEntityBloc>().currentPage == 1) {
          collectionLocationList.clear();
        }
        collectionLocationList.addAll(state.response);
      } else if (state is DeleteSourceContactEntitySuccess) {
        int index = collectionLocationList
            .indexWhere((item) => item.id?.toInt() == state.deleteId);
        if (index > -1) {
          collectionLocationList.removeAt(index);
        }
      } else if (state is CreateSourceContactEntitySuccess) {
        context.read<SourceContactEntityBloc>().totalPage = 1;
        context.read<SourceContactEntityBloc>().currentPage = 1;
        context
            .read<SourceContactEntityBloc>()
            .add(GetSourceContactEntityListDataEvent());
        Future.delayed(const Duration(milliseconds: 500)).then((_) {
          showSnackBar(context, state.response.message!);
        });
      }

      return mainUi(context);
    }, listener: (context, state) {
      if (state is UpdateSourceContactEntitySuccess) {
        int? findIndex = collectionLocationList
            .indexWhere((obj) => obj.id == state.updateId);
        if (findIndex != -1) {
          if (context.read<SourceContactEntityBloc>().selectedItem ==
              collectionLocationList[findIndex].name) {
            context.read<SourceContactEntityBloc>().selectedItem =
                state.reponse?.name;
          }
          collectionLocationList[findIndex] = state.reponse!;
        }
      } else if (state is DeleteSourceContactEntitySuccess) {
        showSnackBar(context, "msg_deleted_successfully".tr());
      } else if (state is SourceContactEntityFail) {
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
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Skeletonizer(
                        child: Text(
                          "Contacts Types",
                          style: TextStyle(fontSize: 22),
                        )),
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
    var isShowingLoading = context.read<SourceContactEntityBloc>().totalPage >
        context.read<SourceContactEntityBloc>().currentPage;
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
                  child: Text(
                      "${context.read<SourceContactEntityBloc>().title} ${"lable_contact_type".tr()}",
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
                                itemName:
                                    collectionLocationList[index].name ?? "",
                                index: index,
                                onTap: () {
                                  if(!context.read<BottomNavigationBloc>().isSelectedBack)
                                  context
                                      .pop(collectionLocationList[index].name);
                                },
                                onLongPress: () {
                                  CollectionCommonAction.showActionSheet(
                                      context,
                                      context1,
                                      index,
                                      context
                                              .read<SourceContactEntityBloc>()
                                              .selectedItem ==
                                          collectionLocationList[index].name,
                                      editData,
                                      deleteData);
                                },
                                isSelected: context
                                        .read<SourceContactEntityBloc>()
                                        .selectedItem ==
                                    collectionLocationList[index]
                                        .name, // Check if the item is selected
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
              ])),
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
              context.read<SourceContactEntityBloc>().totalPage = 1;
              context.read<SourceContactEntityBloc>().currentPage = 1;
              context.read<SourceContactEntityBloc>().search = value;
              context
                  .read<SourceContactEntityBloc>()
                  .add(GetSourceContactEntityListDataEvent());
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
                      context.read<SourceContactEntityBloc>().totalPage = 1;
                      context.read<SourceContactEntityBloc>().currentPage = 1;
                      context.read<SourceContactEntityBloc>().search = "";
                      context
                          .read<SourceContactEntityBloc>()
                          .add(GetSourceContactEntityListDataEvent());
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

  void editData(int index)  {
    showSourceContactEntityViewItemPopup(context,
        editObj: collectionLocationList[index]);
    print("Edit clicked");
  }

  void deleteData(int index) {
    deletedIndex = index;
    context.read<SourceContactEntityBloc>().add(DeleteSourceContactEntityEvent(
          DeleteSourceContactEntityParams(
              deleteId: collectionLocationList[index].id?.toInt() ?? 0,
              isContact: context.read<SourceContactEntityBloc>().isContact),
        ));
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
                  context.read<BottomNavigationBloc>().isSelectedBack  =false;
                  context.pop(
                      context.read<SourceContactEntityBloc>().selectedItem);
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
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton(
                onPressed: () {
                  showSourceContactEntityViewItemPopup(context);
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

  void showSourceContactEntityViewItemPopup(BuildContext context,
      {SourceContactEntityDataItems? editObj}) async {
    final collectionViewPopupBloc =
        BlocProvider.of<SourceContactEntityBloc>(context);
    var result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return BlocProvider.value(
          value: collectionViewPopupBloc,
          child: NewSourceContactEntityViewPopUp(editObj: editObj),
        );
      },
    );
    if (result != null) {
      _searchController.clear();
      context.read<SourceContactEntityBloc>().currentPage = 1;
      context.read<SourceContactEntityBloc>().search = "";
      context
          .read<SourceContactEntityBloc>()
          .add(GetSourceContactEntityListDataEvent());
    }
  }

  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });
    // Dispatch the event to load more categories
    context.read<SourceContactEntityBloc>().currentPage += 1;
    context
        .read<SourceContactEntityBloc>()
        .add(GetSourceContactEntityListDataEvent());
  }
}
