import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/core/util/Debouncer.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionDataItems.dart';
import 'package:tmo_institution/features/organization_permission_sets/presentation/bloc/organization_permission_bloc.dart';
import 'package:tmo_institution/features/organization_permission_sets/presentation/pages/new_organization_permission_view.dart';
import 'package:tmo_institution/widgets/collection/collection_common_action.dart';
import 'package:tmo_institution/widgets/collection/collection_common_list_item.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../../widgets/data_unavialble_widget.dart';
import '../../../../core/services/user_session_service.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';

class OrganizationPermissionScreen extends StatefulWidget {
  static const String name = "OrganizationPermission";

  const OrganizationPermissionScreen({super.key});

  @override
  State<OrganizationPermissionScreen> createState() =>
      _OrganizationPermissionViewScreenState();
}

class _OrganizationPermissionViewScreenState
    extends State<OrganizationPermissionScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final List<OrganizationPermissionDataItems> OrganizationPermissionList =
      <OrganizationPermissionDataItems>[];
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
    context
        .read<OrganizationPermissionBloc>()
        .add(OrganizationPermissionGetDataEvent());

    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<OrganizationPermissionBloc>().totalPage >
                context.read<OrganizationPermissionBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationPermissionBloc,
        OrganizationPermissionState>(builder: (context, state) {
      EasyLoading.dismiss();
      if (state is OrganizationPermissionLoading && OrganizationPermissionList.isEmpty) {
        // if (OrganizationPermissionList.isEmpty) {
          // EasyLoading.show(status: 'Loading...'.tr());
          return _buildSkeletonView(context);
        // }
      } else if (state is OrganizationPermissionSuccess) {
        if (state.response != null) {
          if ((OrganizationPermissionList.length +
                  (state.response?.length ?? 0)) >
              10) {
            isLoadingMore = false;
          }
          if (context.read<OrganizationPermissionBloc>().currentPage == 1) {
            OrganizationPermissionList.clear();
          }
          OrganizationPermissionList.addAll(state.response!);
        }
      } else if (state is DeleteOrganizationPermissionSuccess) {
        int index = OrganizationPermissionList.indexWhere(
            (item) => item.id?.toInt() == state.deleteId);
        if (index > -1) {
          OrganizationPermissionList.removeAt(index);
        }
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is CreateOrganizationPermissionSuccess) {
        // if (_searchController.text.isNotEmpty) {
        //   if (state.createdData.name?.contains(_searchController.text) ??
        //       false) {
        //     OrganizationPermissionList.add(state.createdData);
        //   }
        // } else {
        //   OrganizationPermissionList.add(state.createdData);
        // }
        // EasyLoading.dismiss();

        // showSnackBar(
        //     context, "msg_org_permission_created_success".tr());
      } else if (state is UpadteOrganizationPermissionSuccess) {
        int? findIndex = OrganizationPermissionList.indexWhere(
            (obj) => obj.id == state.updateId);
        if (findIndex != -1) {
          OrganizationPermissionList[findIndex] = state.updatedData;
        }
      } else if (state is OrganizationPermissionFail) {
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
                          "Permission Sets",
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
    var isShowingLoading =
        context.read<OrganizationPermissionBloc>().totalPage >
            context.read<OrganizationPermissionBloc>().currentPage;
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
                  child: Text("permission_sets".tr(),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                ),
                (OrganizationPermissionList.isEmpty && !isLoadingMore)
                    ? const DataUnavialbleWidget() : Expanded(
                        child: Container(
                          color: Theme.of(context).appBarTheme.backgroundColor,
                          child: ListView.separated(
                            controller: _scrollController,
                            itemCount: OrganizationPermissionList.length + (isShowingLoading ? 1 : 0),
                            itemBuilder: (context1, index) {
                              if (index < OrganizationPermissionList.length) {
                                return CollectionCommonListItem(
                                  itemId: OrganizationPermissionList[index].id?.toInt(),
                                  itemName: OrganizationPermissionList[index].name,
                                  index: index,
                                  onTap: () {
                                    if(GetIt.instance.get<UserSessionService>().isDisableBack!=true) {
                                      context.pop(OrganizationPermissionList[index].toJson());
                                    }
                                  },
                                  onLongPress: () {
                                    CollectionCommonAction.showActionSheet(
                                        context,
                                        context1,
                                        index,
                                        context.read<OrganizationPermissionBloc>().editObj?.id == OrganizationPermissionList[index].id, editData, deleteData);
                                  },
                                  isSelected: context.read<OrganizationPermissionBloc>().editObj?.id == OrganizationPermissionList[index].id, // Check if the item is selected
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
                  if(mounted){
                    GetIt.instance.get<UserSessionService>().isDisableBack=false;
                    context.pop();
                  }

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
                  showOrganizationPermissionView( editObj: null);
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
              context.read<OrganizationPermissionBloc>().totalPage = 1;
              context.read<OrganizationPermissionBloc>().currentPage = 1;
              context.read<OrganizationPermissionBloc>().search = value;
              context
                  .read<OrganizationPermissionBloc>()
                  .add(OrganizationPermissionGetDataEvent());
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
                      context.read<OrganizationPermissionBloc>().totalPage = 1;
                      context.read<OrganizationPermissionBloc>().currentPage = 1;
                      context.read<OrganizationPermissionBloc>().search = "";
                      context.read<OrganizationPermissionBloc>().add(OrganizationPermissionGetDataEvent());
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

  void showOrganizationPermissionView(
      {OrganizationPermissionDataItems? editObj}) async {
    // final collectionViewPopupBloc =
    //     BlocProvider.of<OrganizationPermissionBloc>(context);
    // final result = await showModalBottomSheet(
    //   context: context,
    //   isScrollControlled: true,
    //   backgroundColor: Colors.transparent,
    //   builder: (context) {
    //     return BlocProvider.value(
    //       value: collectionViewPopupBloc,
    //       child: NewOrganizationPermissionViewPopUp(editObj),
    //     );
    //   },
    // );
    context.read<OrganizationPermissionBloc>().editObj = editObj;


    if(editObj!=null){
      final result = await context.pushNamed(NewOrganizationPermissionView.name,
          extra: editObj);
      if (!mounted) return;
      if (result != null) {
        _searchController.clear();
        context.read<OrganizationPermissionBloc>().currentPage = 1;
        context.read<OrganizationPermissionBloc>().search = "";
        context
            .read<OrganizationPermissionBloc>()
            .add(OrganizationPermissionGetDataEvent());
      }
    }else{
      final result = await context.pushNamed(NewOrganizationPermissionView.name);
      if (!mounted) return;
      if (result != null) {
        _searchController.clear();
        context.read<OrganizationPermissionBloc>().currentPage = 1;
        context.read<OrganizationPermissionBloc>().search = "";
        context
            .read<OrganizationPermissionBloc>()
            .add(OrganizationPermissionGetDataEvent());
      }
    }



  }

  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });

    // Dispatch the event to load more categories
    context.read<OrganizationPermissionBloc>().currentPage += 1;
    context
        .read<OrganizationPermissionBloc>()
        .add(OrganizationPermissionGetDataEvent());
  }

  void editData(int index) async {
    showOrganizationPermissionView(
        editObj: OrganizationPermissionList[index]);
    print("Edit clicked");
  }

  void deleteData(int index) {
    context.read<OrganizationPermissionBloc>().add(
        DeleteOrganizationPermissionEvent(
            OrganizationPermissionList[index].id?.toInt() ?? 0));
    // OrganizationPermissionList.removeAt(index);
  }
}
