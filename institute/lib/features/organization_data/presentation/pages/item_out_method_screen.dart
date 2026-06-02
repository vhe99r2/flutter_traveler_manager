

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/Debouncer.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/collection/collection_common_action.dart';
import '../../../../widgets/collection/collection_common_list_item.dart';
import '../../../../widgets/data_unavialble_widget.dart';
import '../../../collection/collection_move_this_item/data/models/CollectionMoveThisItemDataItems.dart';
import '../bloc/organization_data_bloc.dart';
import 'new_in_method_pop_up.dart';

class ItemOutMethodeScreen extends StatefulWidget {
  static const String name = "ItemOutMethode";
  const ItemOutMethodeScreen({super.key});

  @override
  State<ItemOutMethodeScreen> createState() => _ItemOutMethodeScreenState();
}

class _ItemOutMethodeScreenState extends State<ItemOutMethodeScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final List<CollectionMoveThisItemDataItems> collectionLocationList =
  <CollectionMoveThisItemDataItems>[];
  final _debouncer = Debouncer(milliseconds: 1000);

  @override
  void dispose() {
    _scrollController.dispose();
    EasyLoading.dismiss();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context.read<OrganizationDataBloc>().add(ItemInOutMethodeGetDataEvent("OUT"));
    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<OrganizationDataBloc>().totalPage >
                context.read<OrganizationDataBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationDataBloc,
        OrganizationDataState>(builder: (context, state) {
      EasyLoading.dismiss();
      if (state is OrganizationDataLoading && collectionLocationList.isEmpty) {
        // if (collectionLocationList.isEmpty) {
          // EasyLoading.show(status: 'Loading...'.tr());
          return _buildSkeletonView(context);
        // }
      } else if (state is OrganizationItemInOutMethodeSuccess) {
        if ((collectionLocationList.length + state.response.length) > 10) {
          isLoadingMore = false;
        }
        collectionLocationList.clear();

        collectionLocationList.addAll(state.response);
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is OrganizationDataExportFail) {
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
                  mainAxisAlignment: MainAxisAlignment.start,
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
                          "Items Out Method",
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
    var isShowingLoading = context.read<OrganizationDataBloc>().totalPage >
        context.read<OrganizationDataBloc>().currentPage;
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
                  child: Text("label_org_data_arr_item_out_method".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                searchBar(),
                 10.heightBox,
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
                            collectionLocationList[index].name??"",
                            index: index,
                            onTap: () {

                            },
                            onLongPress: () {
                              CollectionCommonAction.showActionSheet(
                                  context,
                                  context1,
                                  index,
                                  false,
                                  editData,
                                  deleteData);
                            },
                            isSelected:false // Check if the item is selected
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
              context.read<OrganizationDataBloc>().totalPage = 1;
              context.read<OrganizationDataBloc>().currentPage = 1;
              context.read<OrganizationDataBloc>().search = value;
              context.read<OrganizationDataBloc>().add(ItemInOutMethodeGetDataEvent("OUT"));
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
                context.read<OrganizationDataBloc>().totalPage = 1;
                context.read<OrganizationDataBloc>().currentPage = 1;
                context.read<OrganizationDataBloc>().search = "";
                context
                    .read<OrganizationDataBloc>()
                    .add(ItemInOutMethodeGetDataEvent("OUT"));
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
                  showSubCollectionViewPopup(context);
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


  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });
    // Dispatch the event to load more categories
    context.read<OrganizationDataBloc>().currentPage += 1;
    context.read<OrganizationDataBloc>().add(ItemInOutMethodeGetDataEvent("OUT"));
  }

  void showSubCollectionViewPopup(BuildContext context,{CollectionMoveThisItemDataItems? editObj}) async {
    final collectionViewPopupBloc =
    BlocProvider.of<OrganizationDataBloc>(context);
    final result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return BlocProvider.value(
          value: collectionViewPopupBloc,
          child: NewInMethodPopUp(editObj,"OUT"),
        );
      },
    );

    if(result!=null){
      context.read<OrganizationDataBloc>().add(ItemInOutMethodeGetDataEvent("OUT"));
    }
  }

  void editData(int index) async {
    showSubCollectionViewPopup(context, editObj: collectionLocationList[index]);
    print("Edit clicked");
  }

  void deleteData(int index) {
    context
        .read<OrganizationDataBloc>()
        .add(DeleteItemInOutMethodeDataEvent(collectionLocationList[index].id?.toInt() ?? 0));
    collectionLocationList.removeAt(index);
  }
}
