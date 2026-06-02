import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/util/Debouncer.dart';
import 'package:tmo_institution/features/collection/collection_item_number/presentation/bloc/collection_item_number_bloc.dart';
import 'package:tmo_institution/widgets/common_class.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../../widgets/data_unavialble_widget.dart';

class CollectionItemNumberListScreen extends StatefulWidget {
  static const String name = "ItemNumberList";
  const CollectionItemNumberListScreen({super.key});

  @override
  State<CollectionItemNumberListScreen> createState() =>
      _CollectionItemNumberListScreenState();
}

class _CollectionItemNumberListScreenState
    extends State<CollectionItemNumberListScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool isLoadingMore = false;

  final _debouncer = Debouncer(milliseconds: 1000);

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionItemNumberBloc, CollectionItemNumberState>(
        builder: (context, state) {
          EasyLoading.dismiss();
          if (state is ItemNumberListFail) {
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
          return mainUi(context);
        },
        listener: (context, state) {
          if (state is IncreaseIndexSuccessStete) {
            context.read<CollectionItemNumberBloc>().itemNumberList.add("");
          }
        });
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
                  var findIndex = context
                      .read<CollectionItemNumberBloc>()
                      .itemNumberList
                      .indexWhere((checkStr) =>
                          context
                              .read<CollectionItemNumberBloc>()
                              .selectedItem ==
                          checkStr);

                  // context.pop([
                  //   findIndex,
                  //   context
                  //       .read<CollectionItemNumberBloc>()
                  //       .itemNumberList
                  //       .length
                  // ]);
                  context.pop([
                    findIndex != -1 ? findIndex : null,
                    context.read<CollectionItemNumberBloc>().itemNumberList.length
                  ]);

                },
                child:  Stack(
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
          if (context.read<CollectionItemNumberBloc>().itemNumberList.length <
              10)
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 10),
                child: TextButton(
                  onPressed: () {
                    context.read<CollectionItemNumberBloc>().add(IncreaseIndexEvent());
                    // setState(() {});

                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero, // Remove padding
                    minimumSize: const Size(0, 0), // Set the minimum size to match the icon size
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

  Widget mainUi(BuildContext context) {
    var itemNumberList =
        context.read<CollectionItemNumberBloc>().itemNumberList;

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
                  child: Text("label_item_number".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                (itemNumberList.isEmpty)
                    ? const DataUnavialbleWidget()
                    : Expanded(
                        child: ListView.separated(
                          controller: _scrollController,
                          itemCount: itemNumberList.length,
                          itemBuilder: (context, index) {
                            if (index < itemNumberList.length) {
                              return GestureDetector(
                                onTap: () {
                                  context.pop([
                                    (itemNumberList[index] != "")
                                        ? index
                                        : null,
                                    itemNumberList.length
                                  ]);
                                },
                                child: Container(
                                    color: CommonClass.getColorForIndex(
                                        context, index),
                                    padding: const EdgeInsets.fromLTRB(
                                        25, 16, 25, 16),
                                    child: Row(
                                      children: [
                                        Text(
                                          (index + 1).toString(),
                                          style: TextStyle(
                                            fontSize: 15,
                                            color: HexColor.fromHex("#8E8E93"),
                                          ),
                                        ),
                                        const SizedBox(width: 20),
                                        Expanded(
                                          child: Text(
                                            itemNumberList[index],
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelLarge,
                                          ),
                                        ),
                                        // Check if this item is the selected one
                                        if (context
                                                    .read<
                                                        CollectionItemNumberBloc>()
                                                    .selectedItem ==
                                                itemNumberList[index] &&
                                            (itemNumberList[index] != ""))
                                          const Icon(
                                            Icons.check, // The tick mark icon
                                            color: Colors
                                                .blue, // You can customize the color of the tick
                                            size: 25,
                                          ),
                                      ],
                                    )),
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
}
