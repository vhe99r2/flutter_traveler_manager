import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/core/util/Debouncer.dart';
import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleResponse.dart';
import 'package:tmo_institution/features/organization_roles/data/models/new/OrganizationRoleDataItems.dart';
import 'package:tmo_institution/features/organization_roles/presentation/bloc/organization_role_bloc.dart';
import 'package:tmo_institution/features/organization_roles/presentation/bloc/organization_role_event.dart';
import 'package:tmo_institution/features/organization_roles/presentation/bloc/organization_role_state.dart';
import 'package:tmo_institution/features/organization_roles/presentation/pages/new_organization_role_view.dart';
import 'package:tmo_institution/widgets/collection/collection_common_action.dart';
import 'package:tmo_institution/widgets/collection/collection_common_list_item.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../../widgets/data_unavialble_widget.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../data/models/organization_role/Create_organization_role_response.dart';

class OrganizationRoleScreen extends StatefulWidget {
  static const String name = "OrganizationRole";

  const OrganizationRoleScreen({super.key});

  @override
  State<OrganizationRoleScreen> createState() =>
      _OrganizationRoleViewScreenState();
}

class _OrganizationRoleViewScreenState extends State<OrganizationRoleScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final List<OrganizationRoleDataItems> OrganizationRoleList =
      <OrganizationRoleDataItems>[];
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
    context.read<OrganizationRoleBloc>().add(OrganizationRoleGetDataEvent());

    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<OrganizationRoleBloc>().totalPage >
                context.read<OrganizationRoleBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationRoleBloc, OrganizationRoleState>(
        builder: (context, state) {
      EasyLoading.dismiss();
      if (state is OrganizationRoleLoading && OrganizationRoleList.isEmpty) {
        // if (OrganizationRoleList.isEmpty) {
          // EasyLoading.show(status: 'Loading...'.tr());
          return _buildSkeletonView(context);
          // return Center(child: CircularProgressIndicator());
        // }
      } else if (state is OrganizationRoleSuccess) {
        if (state.response != null) {
          // if ((OrganizationRoleList.length + (state.response?.length ?? 0)) >
          //     10) {
          //   isLoadingMore = false;
          // }
          isLoadingMore =false;
          if (context.read<OrganizationRoleBloc>().currentPage == 1) {
            OrganizationRoleList.clear();
          }
          OrganizationRoleList.addAll(state.response!);
        }
      } else if (state is DeleteOrganizationRoleSuccess) {
        int index = OrganizationRoleList.indexWhere(
            (item) => item.id?.toInt() == state.deleteId);
        if (index > -1) {
          OrganizationRoleList.removeAt(index);
        }
        Future.delayed(const Duration(milliseconds: 500)).then((_) {
          showSnackBar(
            context,
           "Deleted successfully."
          );
        });
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is CreateOrganizationRoleSuccess) {
        // if (_searchController.text.isNotEmpty) {
        //   if (state.createdData.name?.contains(_searchController.text) ??
        //       false) {
        //     OrganizationRoleList.add(state.createdData);
        //   }
        // } else {
        //   OrganizationRoleList.add(state.createdData);
        // }
        // EasyLoading.dismiss();

        Future.delayed(const Duration(milliseconds: 500)).then((_) {
          showSnackBar(context, "organization_role_created_successfully".tr());
        });
      } else if (state is UpadteOrganizationRoleSuccess) {
        // int? findIndex =
        //     OrganizationRoleList.indexWhere((obj) => obj.id == state.updateId);
        // if (findIndex != -1) {
        //   OrganizationRoleList[findIndex] = state.updatedData;
        // }
      } else if (state is OrganizationRoleFail) {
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
                            width: MediaQuery
                                .of(context)
                                .size
                                .width * 0.9,
                            color: Colors.white,
                          )),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Padding(padding: EdgeInsets.only(left: 10), child: Align(
                    alignment: Alignment.centerLeft,
                    child: Skeletonizer(
                        child: Text(
                          "Organization Roles",
                          style: TextStyle(fontSize: 22),
                        )),
                  ),),
                  const SizedBox(height: 20),
                  Skeletonizer(
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 15,
                      itemBuilder: (context, index) =>
                          Column(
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
    // var isShowingLoading = context.read<OrganizationRoleBloc>().totalPage >
    //     context.read<OrganizationRoleBloc>().currentPage;
    var isShowingLoading = isLoadingMore;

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
                  child: Text("organization_roles".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                (OrganizationRoleList.isEmpty && !isLoadingMore)
                    ? const DataUnavialbleWidget()
                    : Expanded(
                        child: Container(
                          color: Theme.of(context).appBarTheme.backgroundColor,
                          child: ListView.separated(
                            controller: _scrollController,
                            itemCount: OrganizationRoleList.length +
                                (isShowingLoading ? 1 : 0),
                            itemBuilder: (context1, index) {
                              if (index < OrganizationRoleList.length) {
                                return CollectionCommonListItem(
                                  itemId:
                                      OrganizationRoleList[index].id?.toInt(),
                                  itemName: OrganizationRoleList[index].name,
                                  index: index,
                                  onTap: () {
                                    if(!context.read<BottomNavigationBloc>().isSelectedBack)
                                    context.pop(
                                        OrganizationRoleList[index].toJson());
                                  },
                                  onLongPress: () {
                                    CollectionCommonAction.showActionSheet(
                                        context,
                                        context1,
                                        index,
                                        context.read<OrganizationRoleBloc>().editObj
                                                ?.id == OrganizationRoleList[index].id, editData, deleteData);
                                  },
                                  isSelected: context
                                          .read<OrganizationRoleBloc>()
                                          .editObj
                                          ?.id ==
                                      OrganizationRoleList[index]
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
                  context.read<BottomNavigationBloc>().isSelectedBack = false;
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
                  showOrganizationRoleView(context);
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
              context.read<OrganizationRoleBloc>().totalPage = 1;
              context.read<OrganizationRoleBloc>().currentPage = 1;
              context.read<OrganizationRoleBloc>().search = value;
              context
                  .read<OrganizationRoleBloc>()
                  .add(OrganizationRoleGetDataEvent());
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
                      context.read<OrganizationRoleBloc>().totalPage = 1;
                      context.read<OrganizationRoleBloc>().currentPage = 1;
                      context.read<OrganizationRoleBloc>().search = "";
                      context.read<OrganizationRoleBloc>().add(OrganizationRoleGetDataEvent());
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

  void showOrganizationRoleView(BuildContext context,
      {OrganizationRoleDataItems? editObj}) async {
    // final collectionViewPopupBloc =
    //     BlocProvider.of<OrganizationRoleBloc>(context);
    // final result = await showModalBottomSheet(
    //   context: context,
    //   isScrollControlled: true,
    //   backgroundColor: Colors.transparent,
    //   builder: (context) {
    //     return BlocProvider.value(
    //       value: collectionViewPopupBloc,
    //       child: NewOrganizationRoleViewPopUp(editObj),
    //     );
    //   },
    // );
    final currentContext = context;
    final result = await context.pushNamed(NewOrganizationRoleView.name, extra: editObj);
    if (mounted) {
      // Clear search and reset pagination
      _searchController.clear();
      currentContext.read<OrganizationRoleBloc>().currentPage = 1;
      currentContext.read<OrganizationRoleBloc>().search = "";

      // Show loading indicator
      EasyLoading.show(status: 'Refreshing...'.tr());

      // Trigger API call
      currentContext.read<OrganizationRoleBloc>().add(OrganizationRoleGetDataEvent());
    }

    if (result != null) {
      _searchController.clear();
      context.read<OrganizationRoleBloc>().currentPage = 1;
      context.read<OrganizationRoleBloc>().search = "";
      context.read<OrganizationRoleBloc>().add(OrganizationRoleGetDataEvent());
    }
  }

  // void _loadMoreData() {
  //   setState(() {
  //     isLoadingMore = true;
  //   });
  //
  //   // Dispatch the event to load more categories
  //   context.read<OrganizationRoleBloc>().currentPage += 1;
  //   context.read<OrganizationRoleBloc>().add(OrganizationRoleGetDataEvent());
  // }
  void _loadMoreData() {
    if (!isLoadingMore &&
        context.read<OrganizationRoleBloc>().currentPage <
            context.read<OrganizationRoleBloc>().totalPage) {
      setState(() {
        isLoadingMore = true;
      });
      context.read<OrganizationRoleBloc>().currentPage += 1;
      context.read<OrganizationRoleBloc>().add(OrganizationRoleGetDataEvent());
    }
  }


  void editData(int index) async {
   showOrganizationRoleView(context, editObj: OrganizationRoleList[index]);
    print("Edit clicked");
  }

  void deleteData(int index) {
    context.read<OrganizationRoleBloc>().add(DeleteOrganizationRoleEvent(
        OrganizationRoleList[index].id?.toInt() ?? 0));
    // OrganizationRoleList.removeAt(index);
  }
}
