import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/core/services/user_session_service.dart';
import 'package:tmo_institution/core/util/Debouncer.dart';
import 'package:tmo_institution/features/dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserDataItems.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserResponse.dart';
import 'package:tmo_institution/features/organization_user/presentation/bloc/organization_user_bloc.dart';
import 'package:tmo_institution/features/organization_user/presentation/bloc/organization_user_event.dart';
import 'package:tmo_institution/features/organization_user/presentation/bloc/organization_user_state.dart';
import 'package:tmo_institution/features/organization_user/presentation/pages/new_organization_user_view.dart';
import 'package:tmo_institution/widgets/collection/collection_common_action.dart';
import 'package:tmo_institution/widgets/collection/collection_common_list_item.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../../widgets/data_unavialble_widget.dart';
import '../../../plan_and_usage/licenses/presentation/pages/licenses_subscription_screen.dart';
import '../bloc/createNewUser/organization_create_new_user_bloc.dart';

class OrganizationUserScreen extends StatefulWidget {
  static const String name = "OrganizationUser";

  const OrganizationUserScreen({super.key});

  @override
  State<OrganizationUserScreen> createState() =>
      _OrganizationUserViewScreenState();
}

class _OrganizationUserViewScreenState extends State<OrganizationUserScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final List<OrganizationUserItem> OrganizationUserList =
  <OrganizationUserItem>[];
  final _debouncer = Debouncer(milliseconds: 1000);

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    GetIt.instance.get<UserSessionService>().isDisableBack=false;
    EasyLoading.dismiss();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context.read<OrganizationUserBloc>().add(OrganizationUserGetDataEvent());

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<OrganizationUserBloc>().totalPage >
                context.read<OrganizationUserBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationUserBloc, OrganizationUserState>(
      listener: (context, state) {
        if (state is OrganizationUserFail) {
          EasyLoading.dismiss();
          try {
            if (state.failure is ExceptionFailure) {
              showSnackBar(context, state.failure.props.first.toString());
            } else if (state.failure is NetworkFailure) {
              showSnackBarNoInternet(context);
            } else if (state.failure is CacheFailure) {
              print("CacheFailure no token");
            }
          } catch (e) {
            print("Exception no token");
          }
        } else if(state is CheckAccessPlanSuccess){
          if(state.isActive){
            showOrganizationUserView();
          }else{
            upgradePlanPopUp();
          }
        }


        else if (state is DeleteOrganizationUserSuccess) {
          EasyLoading.dismiss();
          showSnackBar(context, "Deleted Successfully");

          // Update the list
          final index = OrganizationUserList.indexWhere(
                  (item) => item.user?.id?.toInt() == state.deleteId
          );

          if (index != -1) {
            setState(() {
              OrganizationUserList.removeAt(index);
            });
          }
          context.read<OrganizationUserBloc>().add(OrganizationUserGetDataEvent());
        }
      },
      builder: (context, state) {
        if (state is OrganizationUserLoading && OrganizationUserList.isEmpty) {
          // if (OrganizationUserList.isEmpty) {
            // EasyLoading.show(status: 'Loading...'.tr());
            return _buildSkeletonView(context);
          // }
        } else if (state is OrganizationUserSuccess) {
          EasyLoading.dismiss();
          if (state.response != null) {
            if ((OrganizationUserList.length + (state.response?.length ?? 0)) > 10) {
              isLoadingMore = false;
            }
            if (context.read<OrganizationUserBloc>().currentPage == 1) {
              OrganizationUserList.clear();
            }
            OrganizationUserList.addAll(state.response!);
          }
        }

        return mainUi(context);
      },
    );
  }

  void _refreshListAfterCreate() {
    _searchController.clear();
    context.read<OrganizationUserBloc>().currentPage = 1;
    context.read<OrganizationUserBloc>().search = "";
    context.read<OrganizationUserBloc>().add(OrganizationUserGetDataEvent());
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
                          "Organization Users",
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
    var isShowingLoading = context.read<OrganizationUserBloc>().totalPage >
        context.read<OrganizationUserBloc>().currentPage;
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
                  child: Text("analytics_array_label_organization_users".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                (OrganizationUserList.isEmpty && !isLoadingMore)
                    ? const DataUnavialbleWidget()
                    : Expanded(
                  child: Container(
                    color: Theme.of(context).appBarTheme.backgroundColor,
                    child: ListView.separated(
                      controller: _scrollController,
                      itemCount: OrganizationUserList.length +
                          (isShowingLoading ? 1 : 0),
                      itemBuilder: (context1, index) {
                        if (index < OrganizationUserList.length) {
                          return CollectionCommonListItem(
                            itemId: OrganizationUserList[index].id?.toInt(),
                            itemName: '${OrganizationUserList[index].firstName} ${OrganizationUserList[index].lastName}'.trim(),
                            index: index,
                            onTap: () {
                              if (GetIt.instance.get<UserSessionService>().isDisableBack!=true) {
                                context.pop(OrganizationUserList[index].toJson());
                              }
                            },
                            onLongPress: () {
                              CollectionCommonAction.showActionSheet(
                                  context,
                                  context1,
                                  index,
                                  context.read<OrganizationUserBloc>().editObj?.id == OrganizationUserList[index].id,
                                  editData,
                                  deleteData);
                            },
                            isSelected: context.read<OrganizationUserBloc>().editObj?.id == OrganizationUserList[index].id,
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
                  GetIt.instance.get<UserSessionService>().isDisableBack=false;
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
                )),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton(
                onPressed: () {
                  //showOrganizationUserView();
                  context.read<OrganizationUserBloc>().add(CheckAccessPlanEvent());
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
              context.read<OrganizationUserBloc>().totalPage = 1;
              context.read<OrganizationUserBloc>().currentPage = 1;
              context.read<OrganizationUserBloc>().search = value;
              context.read<OrganizationUserBloc>().add(OrganizationUserGetDataEvent());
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
                context.read<OrganizationUserBloc>().totalPage = 1;
                context.read<OrganizationUserBloc>().currentPage = 1;
                context.read<OrganizationUserBloc>().search = "";
                context.read<OrganizationUserBloc>().add(OrganizationUserGetDataEvent());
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

  void showOrganizationUserView({OrganizationUserDataItems? editObj}) async {
    final result = await context.pushNamed(NewOrganizationUserView.name, extra: editObj);
    if (result != null) {
      _refreshListAfterCreate();
    }
  }

  upgradePlanPopUp() {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('plan_limits_exceeded'.tr()),
        content: Text('message_for_plan_upgrade'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            onPressed: () {
              Navigator.of(context).pop();
              context.pushNamed(LicensesSubscriptionScreen.name);
            },
            child: Text('txt_upgrade'.tr()),
          ),
        ],
      ),
    );
  }

  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });
    context.read<OrganizationUserBloc>().currentPage += 1;
    context.read<OrganizationUserBloc>().add(OrganizationUserGetDataEvent());
  }

  void editData(int index) async {
    final result = await context.pushNamed(
      NewOrganizationUserView.name,
      extra: OrganizationUserList[index],
    );
    if (result != null) {
      _refreshListAfterCreate();
    }
  }

  void deleteData(int index) {
    final userId = OrganizationUserList[index].user?.id.toInt() ?? 0;
    if (userId != 0) {
      context.read<OrganizationUserBloc>().add(
          DeleteOrganizationUserEvent(userId)
      );
    }
  }
}