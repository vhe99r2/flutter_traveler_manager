import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo/core/constant/colors.dart';
import 'package:tmo/core/constant/images.dart';
import 'package:tmo/core/util/Debouncer.dart';
import 'package:tmo/featuers/organizationView/organization_detail/presentation/pages/organization_detail.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/presentation/pages/organizations_add_item.dart';
import 'package:tmo/featuers/organizationView/organizations_item/data/models/organizations_user/OrganizationsItemDataItems.dart';
import 'package:tmo/featuers/organizationView/organizations_item/presentation/bloc/organizations_Item_bloc.dart';
import 'package:tmo/featuers/organizationView/organizations_item/presentation/bloc/organizations_Item_event.dart';
import 'package:tmo/featuers/organizationView/organizations_item/presentation/bloc/organizations_Item_state.dart';
import 'package:tmo/widgets/common_class.dart';
import '../../../../../../widgets/data_unavialble_widget.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';

class OrganizationsItemScreen extends StatefulWidget {
  static const String name = "OrganizationsItem";

  const OrganizationsItemScreen({super.key});

  @override
  State<OrganizationsItemScreen> createState() =>
      _OrganizationsItemScreenState();
}

class _OrganizationsItemScreenState extends State<OrganizationsItemScreen> {
  bool isEditMode = false;
  List<OrganizationsItemDataItem> organizationsItems = <OrganizationsItemDataItem>[];
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final _debouncer = Debouncer(milliseconds: 1000);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    isEditMode = context.read<OrganizationsItemBloc>().editItem != null;
    context.read<OrganizationsItemBloc>().add(GetOrganizationsItemEvent());
    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<OrganizationsItemBloc>().totalPage >
                context.read<OrganizationsItemBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }
  // Method to refresh data
  void _refreshData() {
    context.read<OrganizationsItemBloc>().currentPage = 1;
    context.read<OrganizationsItemBloc>().search = _searchController.text;
    context.read<OrganizationsItemBloc>().add(GetOrganizationsItemEvent());
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationsItemBloc, OrganizationsItemState>(
      builder: (context, state) {
        if (state is OrganizationsItemLoading && organizationsItems.isEmpty) {
          // Show a loading indicator
          // EasyLoading.show(status: 'Loading...'.tr());
          return _buildSkeletonView(context);
        }
        final total = context.read<OrganizationsItemBloc>().totalItems;
        final label = total == 1 ? "connection".tr() : "connections".tr();
        final countText = total > 0 ? " ($total $label)" : "";

        return Scaffold(
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customHeader(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                  child: Text(
                    "${"organizations".tr()}$countText",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                searchBar(),
                SizedBox(height: 16),
                (organizationsItems.isEmpty)
                    ? DataUnavialbleWidget()
                    : context.read<OrganizationsItemBloc>().isGrid
                        ? gridView()
                        : listView(),
              ],
            ),
          ),
        );
      },
      listener: (BuildContext context, OrganizationsItemState state) {
        if (state is GetOrganizationsItemSuccess) {
          isLoadingMore = false;
          if (context.read<OrganizationsItemBloc>().currentPage == 1) {
            organizationsItems = state.connectedOrganizationsItemResponse;
          } else {
            // Create a temporary list to store the new items
            List<OrganizationsItemDataItem> newItems =
                List.from(state.connectedOrganizationsItemResponse);
            organizationsItems.addAll(newItems);
          }

          EasyLoading.dismiss();
        } else if (state is OrganizationsItemFailure) {
          EasyLoading.dismiss();
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context, "error_message_no_internet_available".tr());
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
          // Count the total items in both lists
          itemCount: organizationsItems.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () async {
                openOrganizationItemDetails(organizationsItems[index]);
              },
              child: Container(
                color: CommonClass.getColorForIndex(context, index),
                padding: const EdgeInsets.fromLTRB(20, 16, 25, 16),
                child: Row(
                  children: [
                    SizedBox(
                        height: 40,
                        width: 40,
                        child: userProfile(organizationsItems[index].bannerImage)),
                    const SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          textAlign: TextAlign.center,
                          "${organizationsItems[index].name}"
                              .trim(), // Adjusted to handle both types
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        if ((organizationsItems[index].city ?? "").isNotEmpty)
                          Text(
                            textAlign: TextAlign.center,
                            organizationsItems[index].location!.city!,
                            style: Theme.of(context).textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        if ((organizationsItems[index].county ?? "").isNotEmpty)
                          Text(
                            textAlign: TextAlign.center,
                            organizationsItems[index].county??"",
                            style: Theme.of(context).textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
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
        itemCount: organizationsItems.length, // Total number of items
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Number of columns
          crossAxisSpacing: 20, // Space between items horizontally
          mainAxisSpacing: 20,
          childAspectRatio: 0.8, // Adjust as needed for item size
        ),
        itemBuilder: (context, index) {
          double iconSize = (MediaQuery.of(context).size.width / 4.5);
          final city = organizationsItems[index].location?.city;


          return GestureDetector(
            onTap: () async {
              openOrganizationItemDetails(organizationsItems[index]);
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                    height: iconSize,
                    width: iconSize,
                    child: userProfile(organizationsItems[index].bannerImage,size: iconSize)),
                const SizedBox(height: 10),
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      children: [
                        Text(
                          textAlign: TextAlign.center,
                          "${organizationsItems[index].name}"
                              .trim(), // Adjusted to handle both types
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        if (city != null && city.isNotEmpty)
                          Text(
                            textAlign: TextAlign.center,
                            organizationsItems[index].city??"",
                            style: Theme.of(context).textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        if ((organizationsItems[index].county ?? "").isNotEmpty)
                          Text(
                            textAlign: TextAlign.center,
                            organizationsItems[index].county??"",
                            style: Theme.of(context).textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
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
        backgroundImage: const AssetImage(kOrgIconLight),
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
            backgroundImage: AssetImage(kOrgIconLight),
          ),
        ),
      ),
    );
  }

  openOrganizationItemDetails(OrganizationsItemDataItem item) async {
    final shouldRefresh = await context.pushNamed<bool>(OrganizationDetailScreen.name, extra: item);
    if (shouldRefresh ?? false) {
      _refreshData();
    }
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
                // final OrganizationsItemBloc = context.read<OrganizationsItemBloc>();
                // final List<dynamic> OrganizationsItemItems = [
                //   OrganizationsItemBloc.selectedFiles, // Local files
                //   (OrganizationsItemBloc
                //       .organizationDocuments), // Online images, or empty list if none
                //   (OrganizationsItemBloc.deleteOrganizationDocuments.isNotEmpty
                //       ? OrganizationsItemBloc.deleteOrganizationDocuments
                //       : []), // Delete Online images
                // ];
                // context.pop(OrganizationsItemItems);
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
                      context.read<OrganizationsItemBloc>().isGrid
                          ? Icons.view_list
                          : Icons.grid_view,
                      color: Colors.blue),
                  onPressed: () {
                    context.read<OrganizationsItemBloc>().isGrid = !(context.read<OrganizationsItemBloc>().isGrid);
                    context.read<OrganizationsItemBloc>().add(ToggleViewEvent());
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.add, color: Colors.blue),
                  onPressed: () async {
                    // Navigate to add organization screen and wait for result
                    await context.pushNamed(OrganizationsAddItemScreen.name);
                    // Refresh data when coming back
                    _refreshData();
                  },
                ),
              ],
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
    context.read<OrganizationsItemBloc>().currentPage += 1;
    context.read<OrganizationsItemBloc>().add(GetOrganizationsItemEvent());
  }

  Padding searchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
      child: SizedBox(
        height: 40,
        child: TextField(
          cursorColor: Theme.of(context).textTheme.bodySmall?.color,
          controller: _searchController,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 18),
          onChanged: (value) {
            _debouncer.run(() {
              context.read<OrganizationsItemBloc>().totalPage = 1;
              context.read<OrganizationsItemBloc>().currentPage = 1;
              context.read<OrganizationsItemBloc>().search = value;
              context.read<OrganizationsItemBloc>().add(GetOrganizationsItemEvent());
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
                      context.read<OrganizationsItemBloc>().totalPage = 1;
                      context.read<OrganizationsItemBloc>().currentPage = 1;
                      context.read<OrganizationsItemBloc>().search = "";
                      context.read<OrganizationsItemBloc>().add(GetOrganizationsItemEvent());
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
