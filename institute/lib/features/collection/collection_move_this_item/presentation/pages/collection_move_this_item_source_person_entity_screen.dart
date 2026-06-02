import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/bloc/collection_move_this_item_bloc.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/bloc/collection_move_this_item_event.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/bloc/collection_move_this_item_state.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/data/models/SourceDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/SourceEntityDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/presentation/pages/new_source_entity_organization_pop_up.dart';
import 'package:tmo_institution/widgets/collection/collection_common_list_item.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/util/Debouncer.dart';
import '../../../../../../core/util/show_snackbar.dart';
import '../../../../../../widgets/data_unavialble_widget.dart';
import '../../../../../core/extension/color_code_extension.dart';
import '../../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../source/collelction_source_contact/data/models/SourceContactDataItems.dart';
import '../../../source/collelction_source_contact/presentation/pages/source_contact_screen.dart';
import '../../../source/collelction_source_entity/presentation/pages/source_entity_screen.dart';
import 'new_entity_organization_pop_up.dart';

class CollectionMoveThisItemSourcePersonEntityScreen extends StatefulWidget {
  static const String name = "collectionMoveThisItemSourcePersonEntityScreen";
  const CollectionMoveThisItemSourcePersonEntityScreen({super.key});

  @override
  State<CollectionMoveThisItemSourcePersonEntityScreen> createState() =>
      _collectionMoveThisItemSourcePersonEntityScreenState();
}

class _collectionMoveThisItemSourcePersonEntityScreenState
    extends State<CollectionMoveThisItemSourcePersonEntityScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _personController = TextEditingController();
  final TextEditingController _entityController = TextEditingController();
  bool isLoadingMore = false;
  int deletedIndex = -1;
  final List<SourceEntityDataItems> collectionLocationList =
      <SourceEntityDataItems>[];
  final _debouncer = Debouncer(milliseconds: 1000);
  SourceDataItems? selectedSource;
  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    selectedSource = context.read<CollectionMoveThisItemBloc>().selectedSource;

    if (selectedSource != null) {
      if (selectedSource?.sourceType == "CONTACT") {
        context.read<CollectionMoveThisItemBloc>().selectedContactItem =
            SourceContactDataItems.fromJson(selectedSource?.toJson());
        _personController.text =
        "${context.read<CollectionMoveThisItemBloc>().selectedContactItem?.firstName ?? ""} ${context.read<CollectionMoveThisItemBloc>().selectedContactItem?.lastName ?? ""}";
      }
      if (selectedSource?.sourceType == "ENTITY") {
        context.read<CollectionMoveThisItemBloc>().selectedEntityItem =
            SourceEntityDataItems.fromJson(selectedSource?.toJson());
        _entityController.text =
            context.read<CollectionMoveThisItemBloc>().selectedEntityItem?.name ?? "";
      }
    }
    // context
    //     .read<CollectionMoveThisItemBloc>()
    //     .add(GetcollectionMoveThisItemSourceEntityListDataEvent());

  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionMoveThisItemBloc,
        CollectionMoveThisItemState>(builder: (context, state) {
      EasyLoading.dismiss();
      if (state is CollectionMoveThisItemLoading) {
        if (collectionLocationList.isEmpty) {
          isLoadingMore = true;
          EasyLoading.show(status: 'Loading...'.tr());
        }
      } else if (state is CollectionMoveThisItemSourceEntityListSuccess) {
        isLoadingMore = false;
        if (context.read<CollectionMoveThisItemBloc>().currentPage == 1) {
          collectionLocationList.clear();
        }
        collectionLocationList.addAll(state.response);
      }

      return mainUi(context);
    }, listener: (context, state) {
      if (state is CollectionMoveThisItemFail) {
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
        context.read<CollectionMoveThisItemBloc>().totalPage >
            context.read<CollectionMoveThisItemBloc>().currentPage;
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
                  child: Text("label_where_this_item_coming_from".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),

                buildButton("label_source_person".tr(),rightText: _personController.text, onTap: () async {
            var data = await context.pushNamed(SourceContactScreen.name,
                extra: [

                ]);
            if (data != null) {
              context.read<CollectionMoveThisItemBloc>().selectedSource =
                  SourceDataItems.fromJson(data);

              _personController.text =
              "${SourceContactDataItems.fromJson(data).firstName ?? ""} ${SourceContactDataItems.fromJson(data).lastName}";

              context.read<CollectionMoveThisItemBloc>().selectedEntityItem = null;
              _entityController.text = "";
            }
          }),
                buildButton("label_add_entity_organization".tr(), rightText:_entityController.text, onTap: () async {
            var data = await context.pushNamed(SourceEntityScreen.name,
                extra: [

                ]);
            if (data != null) {
              context.read<CollectionMoveThisItemBloc>().selectedContactItem =
                  null;
              context.read<CollectionMoveThisItemBloc>().selectedSource = SourceDataItems.fromJson(data);
              _entityController.text =
              "${SourceEntityDataItems.fromJson(data).name ?? ""}";
              _personController.text = "";
            }
          },),
              const  Spacer(),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          context.pop();
                        },
                        child: Text(
                          'btn_text_back'.tr(),
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                      TextButton(
                        onPressed: () async {
                          if (context
                                  .read<CollectionMoveThisItemBloc>()
                                  .selectedSource ==
                              null) {
                            showSnackBar(context,
                                'validation_msg_select_any_option'.tr());
                            return;
                          }
                          context.pop();
                          context.pop();
                          context.pop([
                            context
                                .read<CollectionMoveThisItemBloc>()
                                .selectedInOut,
                            context
                                .read<CollectionMoveThisItemBloc>()
                                .selectedSource
                          ]);



                          // print(context
                          //         .read<CollectionMoveThisItemBloc>()
                          //         .selectedSource
                          //         ?.name ??
                          //     "");
                        },
                        child: Text(
                          'btn_collection_popup_finish'.tr(),
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                )
              ])),
    );
  }

  Padding searchBar() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 5, 16, 16),
      child: SizedBox(
        height: 40,
        child: TextField(
          controller: _searchController,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 18),
          onChanged: (value) {
            _debouncer.run(() {
              context.read<CollectionMoveThisItemBloc>().totalPage = 1;
              context.read<CollectionMoveThisItemBloc>().currentPage = 1;
              context.read<CollectionMoveThisItemBloc>().search = value;
              context
                  .read<CollectionMoveThisItemBloc>()
                  .add(GetcollectionMoveThisItemSourceEntityListDataEvent());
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
                      context.read<CollectionMoveThisItemBloc>().totalPage = 1;
                      context.read<CollectionMoveThisItemBloc>().currentPage =
                          1;
                      context.read<CollectionMoveThisItemBloc>().search = "";
                      context.read<CollectionMoveThisItemBloc>().add(
                          GetcollectionMoveThisItemSourceEntityListDataEvent());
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
        ],
      ),
    );
  }

  void showcollectionMoveThisItemSourceEntityViewItemPopup(BuildContext context,
      {SourceEntityDataItems? editObj}) {
    final collectionViewPopupBloc =
        BlocProvider.of<CollectionMoveThisItemBloc>(context);
    var result = showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return BlocProvider.value(
          value: collectionViewPopupBloc,
          child: NewEntityViewPopUp(editObj: editObj),
        );
      },
    );
    _searchController.clear();
    context.read<CollectionMoveThisItemBloc>().currentPage = 1;
    context.read<CollectionMoveThisItemBloc>().search = "";
    context
        .read<CollectionMoveThisItemBloc>()
        .add(GetcollectionMoveThisItemSourceEntityListDataEvent());
  }


  Widget buildButton(String title, {String? rightText, VoidCallback? onTap}) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return GestureDetector(
      onTap: onTap, // Handle tap if not editable
      behavior: HitTestBehavior.opaque, // Ensures full area is touchable
      child: Column(
        children: [
          const SizedBox(height: 2),
          Container(
            color: isLightMode
                ? HexColor.fromHex("#F0F0F0")
                : HexColor.fromHex("#202020"),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 100, // Set the minimum width
                  ),
                  child: Text(
                    title,
                    style: TextStyle(
                        fontSize: 16,
                        color: HexColor.fromHex("#8E8E93") // Optionally set the font size
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                if ((rightText ?? "") != "")
                  Text(
                    rightText ?? "",
                    style: TextStyle(
                        color: isLightMode ? Colors.black : Colors.white,
                        fontSize: 18,
                        fontFamily: "SF Ui Text"),
                  ),
                const Spacer(),
                Icon(
                  size: 18,
                  Icons.arrow_forward_ios,
                  color: Theme.of(context).iconTheme.color,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }



}
