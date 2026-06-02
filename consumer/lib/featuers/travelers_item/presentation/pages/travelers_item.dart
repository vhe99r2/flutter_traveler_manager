import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo/core/constant/colors.dart';
import 'package:tmo/core/util/Debouncer.dart';
import 'package:tmo/featuers/traveler_user_detail/presentation/pages/traveler_user_detail_screen.dart';
import 'package:tmo/featuers/travelers_item/presentation/bloc/travelers_item_bloc.dart';
import 'package:tmo/featuers/travelers_item/presentation/bloc/travelers_item_event.dart';
import 'package:tmo/featuers/travelers_item/presentation/bloc/travelers_item_state.dart';
import 'package:tmo/featuers/add_traveler_connection/presentation/pages/travelers_add_connection.dart';
import 'package:tmo/widgets/common_class.dart';
import '../../../../../widgets/data_unavialble_widget.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../data/models/connected_user/ConnectedTravelerDataItems.dart';

class TravelersItemScreen extends StatefulWidget {
  static const String name = "TravelersItem";

  const TravelersItemScreen({super.key});

  @override
  State<TravelersItemScreen> createState() => _TravelersItemScreenState();
}

class _TravelersItemScreenState extends State<TravelersItemScreen> {
  bool isEditMode = false;
  List<ConnectedTravelerDataItems> userConnected =
      <ConnectedTravelerDataItems>[];
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final _debouncer = Debouncer(milliseconds: 1000);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    isEditMode = context.read<TravelersItemBloc>().editItem != null;
    context.read<TravelersItemBloc>().add(GetConnectedTravelerEvent());
    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<TravelersItemBloc>().totalPage >
                context.read<TravelersItemBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TravelersItemBloc, TravelersItemState>(
      builder: (context, state) {
        if (state is GetConnectedTravelersSuccess) {
          userConnected = [];
          userConnected.addAll(state.connectedTravelersItemResponse);
          EasyLoading.dismiss();
        }
        if (state is TravelersItemLoading && userConnected.isEmpty) {
          // Show a loading indicator
          return _buildSkeletonView(context);
        }
        return Scaffold(
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customHeader(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                  child: Text(
                    "${"travelers".tr()} ${(userConnected.isNotEmpty) ? userConnected.length==1?'(${userConnected.length} ${"connection".tr()})':  '(${userConnected.length} ${"connections".tr()})' : ""}",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                searchBar(),
                SizedBox(height: 16),
                (userConnected.isEmpty)
                    ? DataUnavialbleWidget()
                    : context.read<TravelersItemBloc>().isGrid
                        ? gridView()
                        : listView(),
              ],
            ),
          ),
        );
      },
      listener: (BuildContext context, TravelersItemState state) {
        EasyLoading.dismiss();
        if (state is AddTravelersItemSuccess) {
        } else if (state is RemoveConnectionSuccess) {
          userConnected.removeWhere(
              (element) => element.connectionId == state.userConnectionData.id);
        } else if (state is TravelersItemFailure) {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context,
                "No Internet Available, Please check your internet connection");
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
                "Travelers (0 Connections)",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Skeletonizer(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 15, 16, 0),
              child: Container(
                color: Colors.white,
                height: 35,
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
          controller: _scrollController,
          itemCount: userConnected.length,
          itemBuilder: (context, index) {
            String fileName = "";
            return GestureDetector(
              onTap: () async {
                openTravelerUserDetails(userConnected[index].id.toString());
              },
              onLongPress: () {
                _removeConnectionItemSheet(context, index);
              },
              child: Container(
                color: CommonClass.getColorForIndex(context, index),
                padding: const EdgeInsets.fromLTRB(20, 16, 25, 16),
                child: Row(
                  children: [
                    SizedBox(
                        height: 40,
                        width: 40,
                        child: userProfile(userConnected[index].profileImage)),
                    const SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          textAlign: TextAlign.center, "${userConnected[index].username}".trim(), // Adjusted to handle both types
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        if ((userConnected[index].countryName ?? "") != "")
                          Text(
                            textAlign: TextAlign.center,
                            "${userConnected[index].countryName}"
                                .trim(), // Adjusted to handle both types
                            style: Theme.of(context).textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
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
        controller: _scrollController,
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        itemCount: userConnected.length,
        // Total number of items
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Number of columns
          crossAxisSpacing: 20, // Space between items horizontally
          mainAxisSpacing: 20,
          childAspectRatio: 0.8, // Adjust as needed for item size
        ),
        itemBuilder: (context, index) {
          double iconSize = (MediaQuery.of(context).size.width / 4.5);

          return GestureDetector(
            onTap: () async {
              openTravelerUserDetails(userConnected[index].id.toString());
            },
            onLongPress: () {
              _removeConnectionItemSheet(context, index);
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                    height: iconSize,
                    width: iconSize,
                    child: userProfile(userConnected[index].profileImage,size:iconSize)),
                const SizedBox(height: 10),
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      children: [
                        Text(
                          textAlign: TextAlign.center,
                          "${userConnected[index].username}"
                                  .trim(), // Adjusted to handle both types
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        if ((userConnected[index].countryName ?? "") != "")
                          Text(
                            textAlign: TextAlign.center,
                            "${userConnected[index].countryName}"
                                .trim(), // Adjusted to handle both types
                            style: Theme.of(context).textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                      ],
                    ),
                  ),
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
                // final travelersItemBloc = context.read<TravelersItemBloc>();
                // final List<dynamic> travelersItemItems = [
                //   TravelersItemBloc.selectedFiles, // Local files
                //   (TravelersItemBloc
                //       .organizationDocuments), // Online images, or empty list if none
                //   (TravelersItemBloc.deleteOrganizationDocuments.isNotEmpty
                //       ? TravelersItemBloc.deleteOrganizationDocuments
                //       : []), // Delete Online images
                // ];
                // context.pop(TravelersItemItems);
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
                      context.read<TravelersItemBloc>().isGrid
                          ? Icons.view_list
                          : Icons.grid_view,
                      color: Colors.blue),
                  onPressed: () {
                    context.read<TravelersItemBloc>().isGrid =
                        !(context.read<TravelersItemBloc>().isGrid);
                    context.read<TravelersItemBloc>().add(ToggleViewEvent());
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.add, color: Colors.blue),
                  onPressed: () {
                    context.pushNamed(TravelersAddConnectionScreen.name);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }



  openTravelerUserDetails(String? userId) async {
    context.pushNamed<bool>(TravelerUserDetailScreen.name, queryParameters: {"userId":userId});
  }
  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });

    // Dispatch the event to load more categories
    context.read<TravelersItemBloc>().currentPage += 1;
    context.read<TravelersItemBloc>().add(GetConnectedTravelerEvent());
  }

  void _removeConnectionItemSheet(BuildContext context1, int index) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text('selected_item_options'.tr()),
        // Title of the action sheet
        actions: <CupertinoActionSheetAction>[
          CupertinoActionSheetAction(
            onPressed: () {
              // Handle delete action
              Navigator.pop(context);
              context1.read<TravelersItemBloc>().add(RemoveConnectionEvent(
                  (userConnected[index].connectionId ?? 0)));
            },
            child: const Text('Remove Connection',
                style: TextStyle(color: Colors.blue)),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          isDestructiveAction: true, // Makes the button red
          onPressed: () {
            // Handle cancel action
            Navigator.pop(context);
            print("Cancel clicked");
          },
          child: Text('dialog_btn_cancel'.tr()),
        ),
      ),
    );
  }

  Padding searchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
      child: SizedBox(
        height: 40,
        child: TextField(
          cursorColor: Theme.of(context).textTheme.bodySmall?.color,
          // <-- Add this
          controller: _searchController,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 18),
          onChanged: (value) {
            _debouncer.run(() {
              context.read<TravelersItemBloc>().totalPage = 1;
              context.read<TravelersItemBloc>().currentPage = 1;
              context.read<TravelersItemBloc>().search = value;
              context
                  .read<TravelersItemBloc>()
                  .add(GetConnectedTravelerEvent());
            });
          },
          decoration: InputDecoration(
            contentPadding: EdgeInsets.zero,
            hintText: 'hint_txt_search_my_connections'.tr(),
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      context.read<TravelersItemBloc>().totalPage = 1;
                      context.read<TravelersItemBloc>().currentPage = 1;
                      context.read<TravelersItemBloc>().search = "";
                      context
                          .read<TravelersItemBloc>()
                          .add(GetConnectedTravelerEvent());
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
}
