import 'dart:async';
import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/constant/images.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/util/Debouncer.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/CollectionMovementHistoryDataItems.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/presentation/bloc/collection_movement_history_bloc.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/presentation/bloc/collection_movement_history_event.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/presentation/bloc/collection_movement_history_state.dart';
import 'package:tmo_institution/widgets/data_unavialble_widget.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';

class CollectionMovementHistoryScreen extends StatefulWidget {
  static const String name = "CollectionMovementHistory";

  const CollectionMovementHistoryScreen({super.key});

  @override
  State<CollectionMovementHistoryScreen> createState() =>
      _CollectionMovementHistoryViewScreenState();
}

class _CollectionMovementHistoryViewScreenState
    extends State<CollectionMovementHistoryScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;
  final List<CollectionMovementHistoryDataItems> collectionMovementHistoryList =
      <CollectionMovementHistoryDataItems>[];
  final _debouncer = Debouncer(milliseconds: 1000);

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {

    var id = context.read<CollectionMovementHistoryBloc>().collectionId ?? 0;

    if (id > 0) {
      print("id ---> ${id}");
      context
          .read<CollectionMovementHistoryBloc>()
          .add(CollectionMovementHistoryGetDataEvent());
    }
    super.initState();
    // Add listener to scroll controller for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        if (!isLoadingMore &&
            context.read<CollectionMovementHistoryBloc>().totalPage >
                context.read<CollectionMovementHistoryBloc>().currentPage) {
          _loadMoreData();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionMovementHistoryBloc,
        CollectionMovementHistoryState>(builder: (context, state) {
      EasyLoading.dismiss();
      if (state is CollectionMovementHistoryLoading) {
        if (collectionMovementHistoryList.isEmpty) {
          EasyLoading.show(status: 'Loading...'.tr());
        }
      } else if (state is CollectionMovementHistorySuccess) {
        if ((collectionMovementHistoryList.length + state.response.length) >
            10) {
          isLoadingMore = false;
        }
        if (context.read<CollectionMovementHistoryBloc>().currentPage == 1) {
          collectionMovementHistoryList.clear();
        }
        collectionMovementHistoryList.addAll(state.response);
      } else if (state is DeleteCollectionMovementHistorySuccess) {
        int index = collectionMovementHistoryList
            .indexWhere((item) => item.id?.toInt() == state.deleteId);
        if (index > -1) {
          collectionMovementHistoryList.removeAt(index);
        }
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is CreateCollectionMovementHistorySuccess) {
        // if (_searchController.text.isNotEmpty) {
        //   if (state.createdData.name?.contains(_searchController.text) ??
        //       false) {
        //     collectionMovementHistoryList.add(state.createdData);
        //   }
        // } else {
        //   collectionMovementHistoryList.add(state.createdData);
        // }
        // EasyLoading.dismiss();

        Future.delayed(const Duration(milliseconds: 500)).then((_) {
          showSnackBar(context, "msg_move_history_created_success".tr());
        });
      } else if (state is UpadteCollectionMovementHistorySuccess) {
        int? findIndex = collectionMovementHistoryList
            .indexWhere((obj) => obj.id == state.updateId);
        if (findIndex != -1) {
          collectionMovementHistoryList[findIndex] = state.updatedData;
        }
      } else if (state is CollectionMovementHistoryFail) {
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
    var isShowingLoading =
        context.read<CollectionMovementHistoryBloc>().totalPage >
            context.read<CollectionMovementHistoryBloc>().currentPage;
    final groupedData = groupByDate(collectionMovementHistoryList);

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
                  child: Text("label_permission_item_movement_history".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                (collectionMovementHistoryList.isEmpty && !isLoadingMore)
                    ? const DataUnavialbleWidget()
                    : Container(
                        height: 200,
                        padding: const EdgeInsets.fromLTRB(18, 10, 18, 10),
                        child: ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: subImages(
                                context
                                        .read<CollectionMovementHistoryBloc>()
                                        .mainImage ??
                                    "",
                                MediaQuery.of(context).size.width - 40,
                                MediaQuery.of(context).size.width - 100)),
                      ),
                Expanded(
                  child: Container(
                    color: Theme.of(context).appBarTheme.backgroundColor,
                    child: ListView.separated(
                      controller: _scrollController,
                      itemCount: groupedData.keys.length,
                      itemBuilder: (context1, index) {
                        final title = groupedData.keys.elementAt(index);
                        final items = groupedData[title]!;

                        //  return Column(
                        //     mainAxisSize: MainAxisSize.min,
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       Padding(
                        //         padding:
                        //             const EdgeInsets.fromLTRB(16, 10, 16, 10),
                        //         child: Expanded(
                        //           child: Text(
                        //               (index == 0) ? "Today" : "20yy-03-31",
                        //               style: Theme.of(context)
                        //                   .textTheme
                        //                   .titleSmall
                        //                   ?.copyWith(
                        //                       fontWeight: FontWeight.w600)),
                        //         ),
                        //       ),
                        //       buildActivityTile(
                        //         icon: Icons.subdirectory_arrow_left,
                        //         iconColor: Colors.green,
                        //         title: collectionMovementHistoryList[index]
                        //                 .itemStatus
                        //                 ?.name ??
                        //             "",
                        //         subtitle: collectionMovementHistoryList[index]
                        //                 .moveItemDetail
                        //                 ?.name ??
                        //             "",
                        //       ),
                        //     ],
                        //   );
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w600)),
                            ),
                            ...items.map((item) {
                              return buildActivityTile(
                                  title: item.itemStatus?.name ?? "",
                                  subtitle: item.itemStatus?.statusType=="IN"?(item.locationDetail?.locationName??""):(item.moveItemDetail?.name??""),
                                  statusType:
                                      item.itemStatus?.statusType ?? "");
                            }),
                          ],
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
                ),
              ])),
    );
  }

  subImages(String? imageUrl, double width, double height) {
    return (isOnlineUrl(imageUrl ?? ""))
        ? Image.network(
            imageUrl ?? "",
            fit: BoxFit.cover,
            width: width,
            height: height,
            errorBuilder: (BuildContext context, Object exception,
                StackTrace? stackTrace) {
              return Text('Error'.tr());
            },
          )
        : Image.file(
            File(imageUrl ?? ""),
            fit: BoxFit.cover,
            width: width,
            height: height,
          );
  }

  bool isOnlineUrl(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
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
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero, // Remove padding
                  minimumSize: const Size(
                      0, 0), // Set the minimum size to match the icon size
                ),
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: Image.asset(
                    kFilterIcon,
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

  Widget buildActivityTile({
    required String title,
    required String subtitle,
    required String statusType,
  }) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return Container(
      color: isLightMode
          ? HexColor.fromHex("#F0F0F0")
          : HexColor.fromHex("#202020"),
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      margin: const EdgeInsets.fromLTRB(0, 5, 0, 5),
      child: Row(
        children: [
          (statusType == "IN")
              ? const Icon(Icons.subdirectory_arrow_right, color: Colors.green)
              :const Icon(Icons.subdirectory_arrow_left, color:Colors.red),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 14),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Map<String, List<CollectionMovementHistoryDataItems>> groupByDate(
      List<CollectionMovementHistoryDataItems> data) {
    final now = DateTime.now();
    final groupedData = <String, List<CollectionMovementHistoryDataItems>>{};

    for (var item in data) {
      final updatedAt = DateTime.parse(item.updatedAt ?? "");
      String title;

      if (now.difference(updatedAt).inDays == 0) {
        title = "txt_label_today".tr();
      } else if (now.difference(updatedAt).inDays == 1) {
        title = "txt_label_yesterday".tr();
      } else if (now.difference(updatedAt).inDays < 7) {
        title = "txt_label_this_week".tr();
      } else if (now.difference(updatedAt).inDays < 30) {
        title = "txt_label_this_month".tr();
      } else {
        title =
            "${updatedAt.year}-${updatedAt.month.toString().padLeft(2, '0')}-${updatedAt.day.toString().padLeft(2, '0')}";
      }

      groupedData.putIfAbsent(title, () => []).add(item);
    }

    // Sort the grouped data in descending order of key priority
    final sortedKeys = groupedData.keys.toList()
      ..sort((a, b) {
        final keyPriority = {
          "txt_label_today".tr(): 0,
          "txt_label_yesterday".tr(): 1,
          "txt_label_this_week".tr(): 2,
          "txt_label_this_month".tr(): 3
        };

        // Assign priority for known keys or parse the date for custom keys
        final aPriority =
            keyPriority[a] ?? DateTime.parse(a).millisecondsSinceEpoch;
        final bPriority =
            keyPriority[b] ?? DateTime.parse(b).millisecondsSinceEpoch;

        return aPriority.compareTo(bPriority);
      });

    // Return a sorted map based on the ordered keys
    return {
      for (var key in sortedKeys) key: groupedData[key]!,
    };
  }

  void _loadMoreData() {
    setState(() {
      isLoadingMore = true;
    });

    // Dispatch the event to load more categories
    context.read<CollectionMovementHistoryBloc>().currentPage += 1;
    context
        .read<CollectionMovementHistoryBloc>()
        .add(CollectionMovementHistoryGetDataEvent());
  }

  void deleteData(int index) {
    context.read<CollectionMovementHistoryBloc>().add(
        DeleteCollectionMovementHistoryEvent(
            collectionMovementHistoryList[index].id?.toInt() ?? 0));
    // collectionMovementHistoryList.removeAt(index);
  }
}
