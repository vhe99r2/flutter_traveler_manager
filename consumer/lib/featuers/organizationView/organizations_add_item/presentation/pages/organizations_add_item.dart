import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/constant/colors.dart';
import 'package:tmo/core/constant/images.dart';
import 'package:tmo/core/util/Debouncer.dart';
import 'package:tmo/featuers/organizationView/organization_detail/presentation/pages/organization_detail.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/presentation/bloc/organizations_add_Item_bloc.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/presentation/bloc/organizations_add_Item_event.dart';
import 'package:tmo/featuers/organizationView/organizations_add_item/presentation/bloc/organizations_add_Item_state.dart';
import 'package:tmo/featuers/organizationView/organizations_item/data/models/organizations_user/OrganizationsItemDataItems.dart';
import 'package:tmo/widgets/common_class.dart';
import '../../../../../../widgets/data_unavialble_widget.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';

class OrganizationsAddItemScreen extends StatefulWidget {
  static const String name = "OrganizationsAddItem";

  const OrganizationsAddItemScreen({super.key});

  @override
  State<OrganizationsAddItemScreen> createState() =>
      _OrganizationsAddItemScreenState();
}

class _OrganizationsAddItemScreenState
    extends State<OrganizationsAddItemScreen> {
  bool isEditMode = false;
  List<OrganizationsItemDataItem> organizationsAddItems =
      <OrganizationsItemDataItem>[];
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final _debouncer = Debouncer(milliseconds: 1000);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    isEditMode = context.read<OrganizationsAddItemBloc>().editItem != null;
    context
        .read<OrganizationsAddItemBloc>()
        .add(GetOrganizationsAddItemEvent());
    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<OrganizationsAddItemBloc>().totalPage >
                context.read<OrganizationsAddItemBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }
  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    EasyLoading.dismiss(); // Ensure loader is dismissed when screen disposes
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationsAddItemBloc, OrganizationsAddItemState>(
      builder: (context, state) {
        if (state is GetOrganizationsAddItemSuccess) {
          // organizationsAddItems = [];
          // organizationsAddItems
          //     .addAll(state.connectedOrganizationsAddItemResponse);
          // EasyLoading.dismiss();
          if (context.read<OrganizationsAddItemBloc>().currentPage == 1) {
            // First page: replace items
            organizationsAddItems = List.from(state.connectedOrganizationsAddItemResponse);
          } else {
            // Next page: append items
            organizationsAddItems.addAll(state.connectedOrganizationsAddItemResponse);
          }
          isLoadingMore = false;
          if (EasyLoading.isShow) {
            EasyLoading.dismiss();
          }
        }
        // if (state is OrganizationsAddItemLoading) {
        //   // Show a loading indicator
        //   EasyLoading.show(status: 'Loading...'.tr());
        // }
        else if (state is OrganizationsAddItemLoading) {
          if (!EasyLoading.isShow) {
            EasyLoading.show(status: 'Loading...'.tr());
          }
        }
        else if (state is OrganizationsAddItemFailure) {
          EasyLoading.dismiss();
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context,
                "No Internet Available, Please check your internet connection");
          } else if (state.failure is CacheFailure) {

          }
        }

        return Scaffold(
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customHeader(),
                searchBar(),
                const SizedBox(height: 16),
                (organizationsAddItems.isEmpty)
                    ? const DataUnavialbleWidget()
                    : listView(),
              ],
            ),
          ),
        );
      },
      listener: (BuildContext context, OrganizationsAddItemState state) {
        if (state is OrganizationsAddItemFailure) {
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

  Widget listView() {
    return Expanded(
      child: Container(
        color: Theme.of(context).appBarTheme.backgroundColor,
        child: ListView.separated(
          controller: _scrollController,
          // Count the total items in both lists
          itemCount: organizationsAddItems.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () async {
                openOrganizationItemDetails(organizationsAddItems[index]);
              },
              child: Container(
                color: CommonClass.getColorForIndex(context, index),
                padding: const EdgeInsets.fromLTRB(20, 16, 25, 16),
                child: Row(
                  children: [
                    SizedBox(
                        height: 40,
                        width: 40,
                        child: userProfile(organizationsAddItems[index].bannerImage)),
                    const SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          textAlign: TextAlign.center,
                          "${organizationsAddItems[index].name}".trim(), // Adjusted to handle both types
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        if ((organizationsAddItems[index].location ?? "") != "")
                          Text(
                            textAlign: TextAlign.center,
                            "${organizationsAddItems[index].location}".trim(), // Adjusted to handle both types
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

  Widget userProfile(String? profileImage) {
    return ((profileImage ?? "") != "")
        ? Image.network(
            (profileImage ?? ""),
            fit: BoxFit.fill,
            loadingBuilder: (BuildContext context, Widget child,
                ImageChunkEvent? loadingProgress) {
              if (loadingProgress == null) return child;
              return Center(
                child: CircularProgressIndicator(
                  color: kCommonButtonBackgroundColor,
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                      : null,
                ),
              );
            },
          )
        : const CircleAvatar(
            backgroundImage: AssetImage(kOrgIconLight),
          );
  }

  openOrganizationItemDetails(OrganizationsItemDataItem item) {
    context.pushNamed(OrganizationDetailScreen.name, extra: item);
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
                // final OrganizationsAddItemBloc = context.read<OrganizationsAddItemBloc>();
                // final List<dynamic> OrganizationsAddItemItems = [
                //   OrganizationsAddItemBloc.selectedFiles, // Local files
                //   (OrganizationsAddItemBloc
                //       .organizationDocuments), // Online images, or empty list if none
                //   (OrganizationsAddItemBloc.deleteOrganizationDocuments.isNotEmpty
                //       ? OrganizationsAddItemBloc.deleteOrganizationDocuments
                //       : []), // Delete Online images
                // ];
                // context.pop(OrganizationsAddItemItems);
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
          Center(
            child: Text("add_an_organization".tr(),
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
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
    context.read<OrganizationsAddItemBloc>().currentPage += 1;
    context
        .read<OrganizationsAddItemBloc>()
        .add(GetOrganizationsAddItemEvent());
  }

  Padding searchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
      child: SizedBox(
        height: 40,
        child: TextField(
          cursorColor: Theme.of(context).textTheme.bodySmall?.color, // <-- Add this
          controller: _searchController,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 18),
          onChanged: (value) {
            _debouncer.run(() {
              context.read<OrganizationsAddItemBloc>().totalPage = 1;
              context.read<OrganizationsAddItemBloc>().currentPage = 1;
              context.read<OrganizationsAddItemBloc>().search = value;
              context
                  .read<OrganizationsAddItemBloc>()
                  .add(GetOrganizationsAddItemEvent());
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
                      context.read<OrganizationsAddItemBloc>().totalPage = 1;
                      context.read<OrganizationsAddItemBloc>().currentPage = 1;
                      context.read<OrganizationsAddItemBloc>().search = "";
                      context
                          .read<OrganizationsAddItemBloc>()
                          .add(GetOrganizationsAddItemEvent());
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
