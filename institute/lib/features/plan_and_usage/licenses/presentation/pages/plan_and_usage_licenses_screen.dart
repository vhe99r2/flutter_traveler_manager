import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/util/Debouncer.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserResponse.dart';
import 'package:tmo_institution/features/organization_user/presentation/pages/organization_user_screen.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/PlanAndUsageLicensesDataItems.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/create_plan_and_usage_licenses_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/presentation/bloc/plan_and_usage_licenses_bloc.dart';
import 'package:tmo_institution/widgets/collection/collection_common_action.dart';
import 'package:tmo_institution/widgets/collection/collection_common_list_item.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../../widgets/data_unavialble_widget.dart';

class PlanAndUsageLicensesScreen extends StatefulWidget {
  static const String name = "PlanAndUsageLicenses";

  const PlanAndUsageLicensesScreen({super.key});

  @override
  State<PlanAndUsageLicensesScreen> createState() =>
      _PlanAndUsageLicensesViewScreenState();
}

class _PlanAndUsageLicensesViewScreenState
    extends State<PlanAndUsageLicensesScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final List<PlanAndUsageLicensesDataItems> planAndUsageLicensesList =
      <PlanAndUsageLicensesDataItems>[];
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
        .read<PlanAndUsageLicensesBloc>()
        .add(PlanAndUsageLicensesGetDataEvent());

    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<PlanAndUsageLicensesBloc>().totalPage >
                context.read<PlanAndUsageLicensesBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PlanAndUsageLicensesBloc, PlanAndUsageLicensesState>(
        builder: (context, state) {
      EasyLoading.dismiss();
      if (state is PlanAndUsageLicensesLoading) {
        if (planAndUsageLicensesList.isEmpty) {
          EasyLoading.show(status: 'Loading...'.tr());
        }
      } else if (state is PlanAndUsageLicensesSuccess) {
        if ((planAndUsageLicensesList.length + state.response.length) > 10) {
          isLoadingMore = false;
        }
        if (context.read<PlanAndUsageLicensesBloc>().currentPage == 1) {
          planAndUsageLicensesList.clear();
        }
        planAndUsageLicensesList.addAll(state.response);
      } else if (state is DeletePlanAndUsageLicensesSuccess) {
        int index = planAndUsageLicensesList
            .indexWhere((item) => item.id.toInt() == state.deleteId);
        if (index > -1) {
          planAndUsageLicensesList.removeAt(index);
        }
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is CreatePlanAndUsageLicensesSuccess) {
        // if (_searchController.text.isNotEmpty) {
        //   if (state.createdData.name?.contains(_searchController.text) ??
        //       false) {
        //     PlanAndUsageLicensesList.add(state.createdData);
        //   }
        // } else {
        //   PlanAndUsageLicensesList.add(state.createdData);
        // }
        // EasyLoading.dismiss();
        planAndUsageLicensesList.add(PlanAndUsageLicensesDataItems(
            id: state.item?.id ?? 0,
            name: ("${state.item?.firstName} ${state.item?.lastName}").trim()));
        Future.delayed(const Duration(milliseconds: 500)).then((_) {
          showSnackBar(context, "licenses_created_successfully".tr());
        });
      } else if (state is UpadtePlanAndUsageLicensesSuccess) {
        int? findIndex = planAndUsageLicensesList
            .indexWhere((obj) => obj.id == state.updateId);
        if (findIndex != -1) {
          planAndUsageLicensesList[findIndex] = state.updatedData;
        }
      } else if (state is PlanAndUsageLicensesFail) {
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
    var isShowingLoading = context.read<PlanAndUsageLicensesBloc>().totalPage >
        context.read<PlanAndUsageLicensesBloc>().currentPage;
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
                  child: Text("licenses".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                (planAndUsageLicensesList.isEmpty && !isLoadingMore)
                    ? const DataUnavialbleWidget()
                    : Expanded(
                        child: Container(
                          color: Theme.of(context).appBarTheme.backgroundColor,
                          child: ListView.separated(
                            controller: _scrollController,
                            itemCount: planAndUsageLicensesList.length +
                                (isShowingLoading ? 1 : 0),
                            itemBuilder: (context1, index) {
                              if (index < planAndUsageLicensesList.length) {
                                return CollectionCommonListItem(
                                  itemId: planAndUsageLicensesList[index]
                                      .id
                                      .toInt(),
                                  itemName:
                                      planAndUsageLicensesList[index].name,
                                  index: index,
                                  onTap: () {
                                    context.pop(planAndUsageLicensesList[index]
                                        .toJson());
                                  },
                                  onLongPress: () {
                                    showActionSheet(
                                        context,
                                        context1,
                                        index,
                                        context
                                                .read<
                                                    PlanAndUsageLicensesBloc>()
                                                .selectedItem
                                                ?.id ==
                                            planAndUsageLicensesList[index].id,
                                        deleteData);
                                  },
                                  isSelected: context
                                          .read<PlanAndUsageLicensesBloc>()
                                          .selectedItem
                                          ?.id ==
                                      planAndUsageLicensesList[index]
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
                  showPlanAndUsageLicensesViewPopup(context);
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
              context.read<PlanAndUsageLicensesBloc>().totalPage = 1;
              context.read<PlanAndUsageLicensesBloc>().currentPage = 1;
              context.read<PlanAndUsageLicensesBloc>().search = value;
              context
                  .read<PlanAndUsageLicensesBloc>()
                  .add(PlanAndUsageLicensesGetDataEvent());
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
                      context.read<PlanAndUsageLicensesBloc>().totalPage = 1;
                      context.read<PlanAndUsageLicensesBloc>().currentPage = 1;
                      context.read<PlanAndUsageLicensesBloc>().search = "";
                      context
                          .read<PlanAndUsageLicensesBloc>()
                          .add(PlanAndUsageLicensesGetDataEvent());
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

  void showPlanAndUsageLicensesViewPopup(BuildContext context,
      {PlanAndUsageLicensesDataItems? editObj}) async {
    // final collectionViewPopupBloc =
    //     BlocProvider.of<PlanAndUsageLicensesBloc>(context);
    // final result = await showModalBottomSheet(
    //   context: context,
    //   isScrollControlled: true,
    //   backgroundColor: Colors.transparent,
    //   builder: (context) {
    //     return BlocProvider.value(
    //       value: collectionViewPopupBloc,
    //       child: NewPlanAndUsageLicensesViewPopUp(editObj),
    //     );
    //   },
    // );
    var result = await context.pushNamed(OrganizationUserScreen.name);
    if (result != null) {
      OrganizationUserItem? item = OrganizationUserItem.fromJson(result);
      context.read<PlanAndUsageLicensesBloc>().add(
          CreatePlanAndUsageLicensesEvent(
              CreatePlanAndUsageLicensesParams(
                  memberDetailId: item.id?.toInt() ?? 0),
              item));
    }
  }

  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });

    // Dispatch the event to load more categories
    context.read<PlanAndUsageLicensesBloc>().currentPage += 1;
    context
        .read<PlanAndUsageLicensesBloc>()
        .add(PlanAndUsageLicensesGetDataEvent());
  }

  void showActionSheet(BuildContext context, BuildContext context1, int index,
      bool isSelectedIndex, Function deleteData) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text('selected_item_options'.tr()),
        actions: <CupertinoActionSheetAction>[
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              if (isSelectedIndex) {
                CollectionCommonAction.showNoDeletePopUp(
                    context, index, deleteData);
                return;
              }
              CollectionCommonAction.showDeletePopUp(
                  context1, index, deleteData);
            },
            isDestructiveAction: true,
            child: Text('delete'.tr()),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('cancel'.tr()),
        ),
      ),
    );
  }

  void deleteData(int index) {
    context.read<PlanAndUsageLicensesBloc>().add(
        DeletePlanAndUsageLicensesEvent(
            planAndUsageLicensesList[index].id.toInt() ?? 0));
    planAndUsageLicensesList.removeAt(index);
  }
}
