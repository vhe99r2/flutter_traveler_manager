import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo/core/constant/colors.dart';
import 'package:tmo/featuers/home_Invitations/data/models/add_Invitations_response.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/accept_reject_usercases.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/get_travelers_usecases.dart';
import 'package:tmo/featuers/home_Invitations/presentation/bloc/home_invitations_bloc.dart';
import 'package:tmo/featuers/home_Invitations/presentation/bloc/home_invitations_event.dart';
import 'package:tmo/featuers/home_Invitations/presentation/bloc/travelers_item_state.dart';
import 'package:tmo/widgets/common_class.dart';
import '../../../../../widgets/data_unavialble_widget.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';

class HomeInvitationsScreen extends StatefulWidget {
  static const String name = "HomeInvitations";

  const HomeInvitationsScreen({super.key});

  @override
  State<HomeInvitationsScreen> createState() => _HomeInvitationsScreenState();
}

class _HomeInvitationsScreenState extends State<HomeInvitationsScreen> {
  bool isEditMode = false;
  int _selectedSegment = 0;
  List<GetHomeInvitationsItems>? items;

  @override
  void initState() {
    super.initState();
    isEditMode = context.read<HomeInvitationsBloc>().editItem != null;
    context.read<HomeInvitationsBloc>().add(GetHomeInvitationsEvent(
        GetHomeInvitationsParams(
            connectionStatus: "requests",
            limit: 10,
            page: 1,
            requestStatus: 1)));
  }

  @override
  Widget build(BuildContext context) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return BlocConsumer<HomeInvitationsBloc, HomeInvitationsState>(
      builder: (context, state) {
        if (state is HomeInvitationsUpdated) {
          print("object");
        }
        if (state is HomeInvitationsLoading && items == null) {
          // Show a loading indicator
          // EasyLoading.show(status: 'Loading...'.tr());
          return _buildSkeletonView(context);
        }
        return Scaffold(
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customHeader(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: Text(
                    "${"invitations".tr()} ${(items?.isNotEmpty ?? false) ? '(${items?.length} ${(_selectedSegment == 0) ? "received".tr() : 'sent'.tr()})' : ""}",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
                  child: SizedBox(
                    width: double.infinity,
                    child: CupertinoSlidingSegmentedControl(
                        thumbColor:
                        isLightMode ? Colors.white : Colors.grey.shade700,
                        children: {
                          0: Text("received".tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500)),
                          1: Text('sent'.tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500)),
                        },
                        // backgroundColor: Theme.of(context).highlightColor,
                        groupValue: _selectedSegment,
                        onValueChanged: (newValue) {
                          setState(() {
                            _selectedSegment = newValue!;
                            context.read<HomeInvitationsBloc>().add(
                                GetHomeInvitationsEvent(
                                    GetHomeInvitationsParams(
                                        connectionStatus:
                                        (_selectedSegment == 0)
                                            ? "requests"
                                            : "requested",
                                        limit: 10,
                                        page: 1,
                                        requestStatus: 1)));
                          });
                        }),
                  ),
                ),
                const SizedBox(height: 16),
                (items?.isEmpty ?? false)
                    ? const DataUnavialbleWidget()
                    : context.read<HomeInvitationsBloc>().isGrid
                    ? gridView()
                    : listView(),
              ],
            ),
          ),
        );
      },
      listener: (BuildContext context, HomeInvitationsState state) {
        EasyLoading.dismiss();
        if (state is GetHomeInvitationsSuccess) {
          if (context.read<HomeInvitationsBloc>().currentPage == 1) {
            items = state.getHomeInvitationsResponse.data?.items ?? [];
          } else {
            items?.addAll(state.getHomeInvitationsResponse.data?.items ?? []);
          }
          EasyLoading.dismiss();
        } else if (state is AcceptRejectHomeInvitationsSuccess) {
          items?.removeWhere(
                  (element) => element.id == state.connectionResponse?.id);
        }
        else if(state is HomeInvitationsFailure){
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context,
                "No Internet Available, Please check your internet connection");
          } else if (state.failure is CacheFailure) {

          }
        }
      },
    );
  }

  Widget _buildSkeletonView(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: Skeletonizer(
              enabled: true,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    color: Colors.white,
                    height: 30,
                    width: 40,
                  ),
                  Row(
                    children: [
                      Container(
                        color: Colors.white,
                        height: 30,
                        width: 30,
                      ),
                      const SizedBox(width: 10),
                      Container(
                        color: Colors.white,
                        height: 30,
                        width: 30,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Skeletonizer(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Invitation",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Skeletonizer(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 15, 16, 0),
              child: Container(
                color: Colors.white,
                height: 32,
                width: double.infinity,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 40,
                childAspectRatio: 0.8,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Skeletonizer(
                      child: Container(
                        color: Colors.white,
                        height: 100,
                        width: 100,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Skeletonizer(child: Text("User one")),
                    const Skeletonizer(child: Text("India")),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }


  Widget listView() {
    return Expanded(
      child: Container(
        color: Theme.of(context).appBarTheme.backgroundColor,
        child: ListView.separated(
          // Count the total items in both lists
          itemCount: items?.length ?? 0,
          itemBuilder: (context, index) {
            String fileName = "";
            return GestureDetector(
              onTap: () async {},
              child: Container(
                color: CommonClass.getColorForIndex(context, index),
                padding: const EdgeInsets.fromLTRB(20, 16, 25, 16),
                child: Row(
                  children: [
                    SizedBox(
                        width: 50,
                        height: 50,
                        child: ClipOval(
                          child: userProfile(items?[index].profileImage),
                        )),
                    const SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ((items?[index].firstName?.trim().isNotEmpty ?? false) ||
                              (items?[index].lastName?.trim().isNotEmpty ?? false))
                              ? "${items?[index].firstName} ${items?[index].lastName}".trim()
                              : "${items?[index].username}".trim(),
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        if ("${items?[index].countryName}".trim() != "")
                          Text(
                            "${items?[index].countryName}".trim(),
                            style: Theme.of(context).textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                      ],
                    ),
                    const Spacer(),
                    if (_selectedSegment == 0)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.close, color: Colors.red),
                            onPressed: () {
                              context.read<HomeInvitationsBloc>().add(
                                  AcceptRejectEvent(
                                      AcceptRejectHomeInvitationsParams(
                                          connectionId: items?[index].id ?? 0,
                                          statusId: 3)));
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.check, color: Colors.green),
                            onPressed: () {
                              context.read<HomeInvitationsBloc>().add(
                                  AcceptRejectEvent(
                                      AcceptRejectHomeInvitationsParams(
                                          connectionId: items?[index].id ?? 0,
                                          statusId: 2)));
                            },
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            );
          },
          separatorBuilder: (context, index) {
            return const Divider(
              height: 2,
              color: Colors.transparent,
            );
          },
        ),
      ),
    );
  }

  Widget gridView() {
    return Expanded(
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        itemCount: items?.length ?? 0, // Total number of items
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Number of columns
          crossAxisSpacing: 20, // Space between items horizontally
          mainAxisSpacing: 20,
          childAspectRatio: 0.8, // Adjust as needed for item size
        ),
        itemBuilder: (context, index) {
          double screenWidth = MediaQuery.of(context).size.width - 60;
          double iconSize = screenWidth / 4.6;

          return GestureDetector(
            onTap: () async {},
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                    width: iconSize,
                    height: iconSize,
                    child: ClipOval(
                      child: userProfile(items?[index].profileImage,size: iconSize),
                    )),
                const SizedBox(height: 10),
                Text(
                  textAlign: TextAlign.center,
                  ((items?[index].firstName?.trim().isNotEmpty ?? false) ||
                      (items?[index].lastName?.trim().isNotEmpty ?? false))
                      ? "${items?[index].firstName} ${items?[index].lastName}"
                      .trim()
                      : "${items?[index].username}"
                      .trim(), // Adjusted to handle both types
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                if ("${items?[index].countryName}".trim() != "")
                  Text(
                    textAlign: TextAlign.center,
                    "${items?[index].countryName}"
                        .trim(), // Adjusted to handle both types
                    style: Theme.of(context).textTheme.bodySmall,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                if (_selectedSegment == 0)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: () {
                          AcceptRejectEvent(AcceptRejectHomeInvitationsParams(
                              connectionId: items?[index].id ?? 0,
                              statusId: 3));
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.check, color: Colors.green),
                        onPressed: () {
                          context.read<HomeInvitationsBloc>().add(
                              AcceptRejectEvent(
                                  AcceptRejectHomeInvitationsParams(
                                      connectionId: items?[index].id ?? 0,
                                      statusId: 2)));
                        },
                      ),
                    ],
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget userProfile(String? profileImage, {double size = 48}) {
    final url = profileImage?.trim() ?? "";

    if (url.isEmpty) {
      return CircleAvatar(
        radius: size / 2,
        backgroundImage: const AssetImage('assets/profile/profile_picture.png'),
      );
    }

    return CircleAvatar(
      radius: size / 2,
      backgroundColor: Colors.grey.shade200,
      child: ClipOval(
        child: CachedNetworkImage(
          imageUrl: url,
          width: size,
          height: size,
          fit: BoxFit.cover,
          placeholder: (_, __) => Center(
            child: SizedBox(
              width: size * 0.4,
              height: size * 0.4,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
          errorWidget: (_, __, ___) => const CircleAvatar(
            backgroundImage: AssetImage('assets/profile/profile_picture.png'),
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
                // final HomeInvitationsBloc = context.read<HomeInvitationsBloc>();
                // final List<dynamic> HomeInvitationsItems = [
                //   HomeInvitationsBloc.selectedFiles, // Local files
                //   (HomeInvitationsBloc
                //       .organizationDocuments), // Online images, or empty list if none
                //   (HomeInvitationsBloc.deleteOrganizationDocuments.isNotEmpty
                //       ? HomeInvitationsBloc.deleteOrganizationDocuments
                //       : []), // Delete Online images
                // ];
                // context.pop(HomeInvitationsItems);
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
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize
                  .min, // Makes the row only as wide as its children
              children: [
                IconButton(
                  icon: Icon(
                      context.read<HomeInvitationsBloc>().isGrid
                          ? Icons.view_list
                          : Icons.grid_view,
                      color: Colors.blue),
                  onPressed: () {
                    context.read<HomeInvitationsBloc>().isGrid =
                    !(context.read<HomeInvitationsBloc>().isGrid);
                    context.read<HomeInvitationsBloc>().add(ToggleViewEvent());
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
