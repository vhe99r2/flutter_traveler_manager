import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/util/show_snackbar.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/presentation/bloc/collection_create_new_bloc.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/presentation/bloc/collection_create_new_event.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/presentation/bloc/collection_create_new_state.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/bloc/collection_item_state.dart';
import 'package:tmo_institution/features/collection/collection_item_type/data/models/CollectionItemTypeListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_item_type/presentation/pages/collection_item_type_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/pages/collection_view_screen.dart';
import 'package:tmo_institution/features/dashboard/presentation/bloc/bottom_navigation_bloc.dart';

import '../../../collection_view/presentation/pages/individual_collection_view_screen.dart';

class CollectionCreateNewItem extends StatefulWidget {
  static const String name = "CollectionCreateNewItem";

  const CollectionCreateNewItem({super.key});

  @override
  State<CollectionCreateNewItem> createState() =>
      _CollectionCreateNewItemState();
}

class _CollectionCreateNewItemState extends State<CollectionCreateNewItem> {
  final _formKey = GlobalKey<FormState>();

  bool isEditMode = false;
  bool isAnyThingUpdate = false;

  // Registration
  TextEditingController nameController = TextEditingController();
  TextEditingController itemTypeController = TextEditingController();
  CollectionItemTypeListDataItem? itemTypeSelectedItem;

  int itemCount = 1;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionCreateNewItemBloc,
        CollectionCreateNewItemState>(builder: (context, state) {
      EasyLoading.dismiss();
      if (state is CollectionItemListSuccess) {
      } else if (state is DeleteItemListSuccess) {
        //  showSnackBar(context, " Deleted Successfully");
      }
      return mainUI(context);
    }, listener: (context, state) {
      EasyLoading.dismiss();
      if (state is CollectionCreateNewItemPopupFailure) {
        EasyLoading.dismiss();
        print("State--->> ${state.failure.props.first}");
        if (state.failure is ExceptionFailure) {
          showSnackBar(context, state.failure.props.first.toString());
          //EasyLoading.showError(state.failure.props.first.toString());
        } else if (state.failure is NetworkFailure) {
          showSnackBarNoInternet(context);
        }
      } else if (state is CollectionCreateNewItemPopupSuccess) {


         if (itemTypeController.text.toLowerCase() !=
                          "set of items".toLowerCase()) {

          context.pushNamed(IndividualCollectionViewScreen.name, extra: [
          nameController.text,
          itemTypeSelectedItem,
          itemCount,
          state.collectionDataItems?.id ?? 0,
          context.read<CollectionCreateNewItemBloc>().organizationSubcollection
        ]);
                      
         }else{
 context.pushNamed(CollectionViewScreen.name, extra: [
          nameController.text,
          itemTypeSelectedItem,
          itemCount,
          state.collectionDataItems?.id ?? 0,
          context.read<CollectionCreateNewItemBloc>().organizationSubcollection
        ]);

         }
        // context.pop();
       
      }
    });
  }

  Widget mainUI(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).appBarTheme.backgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
          ),
          child: Form(
            key: _formKey,
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  customHeader(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 0, 14),
                    child: Text(
                      "label_header_create_new_item".tr(),
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontSize: 22, fontWeight: FontWeight.w600),
                    ),
                  ),
                  buildItem(
                    'label_hint_name_of_item'.tr(),
                    nameController,
                  ),
                  buildItem('label_item_type'.tr(), itemTypeController,
                      isEditable: false, onTap: () async {
                    var data = await context.pushNamed(
                        CollectionItemTypeListScreen.name,
                        extra: itemTypeSelectedItem);
                    if (data != null) {
                      if (!mounted) return;

                      itemTypeController.text =
                          CollectionItemTypeListDataItem.fromJson(data).name ??
                              "";
                      itemTypeSelectedItem =
                          CollectionItemTypeListDataItem.fromJson(data);
                      if (itemTypeController.text.toLowerCase() !=
                          "set of items".toLowerCase()) {
                        itemCount = 1;
                      }
                      setState(() {});
                    }
                  }),
                  if (itemTypeController.text.toLowerCase() ==
                      "set of items".toLowerCase())
                    buildIncrementDecrement(
                        "label_number_of_items_in_set".tr()),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 2, left: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              context.read<CollectionCreateNewItemBloc>().add(
                                  CreateCollectionEvent(
                                      CreateNewCollectionParams(
                                          name: nameController.text,
                                          itemType: (itemTypeSelectedItem?.id ?? 0))));
                            }
                          },
                          child: Text(
                            "site_crt_btn_text_create".tr(),
                            style: const TextStyle(color: Colors.blue),
                          ),
                        ),
                      ],
                    ),
                  ),
                ]),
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
                  if (isAnyThingUpdate) {
                    EditBackPopUp(context, () {
                      context
                          .read<BottomNavigationBloc>()
                          .isPageCollectionAddEdit = false;
                      context.pop();
                    });
                  } else {
                    context.pop();
                    context
                        .read<BottomNavigationBloc>()
                        .isPageCollectionAddEdit = false;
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
        ],
      ),
    );
  }

  Widget buildItem(String title, TextEditingController editingController,
      {bool isEditable = true,
      VoidCallback? onTap,
      bool isValidationCheck = true,
      bool showHintText = true}) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return GestureDetector(
      onTap: isEditable ? null : onTap, // Handle tap if not editable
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
                      color: HexColor.fromHex("#8E8E93"),
                      fontSize: 15,
                      fontFamily: "SF Ui Text",
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: GestureDetector(
                    onTap: isEditable
                        ? null // Do nothing if editable
                        : onTap, // Trigger action if not editable
                    child: AbsorbPointer(
                      absorbing: !isEditable, // Absorb input if not editable
                      child: TextFormField(
                        style: TextStyle(
                          fontSize: 16,
                          color: isLightMode ? Colors.black : Colors.white,
                        ),
                        controller: editingController,
                        maxLength: isEditable ? 75 : 150,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(0.0),
                          isDense: true,
                          fillColor: Colors.transparent,
                          filled: true,
                          hintText: showHintText
                              ? isEditable
                                  ? "label_hint_enter_text_here".tr()
                                  : "label_hint_select".tr(args: [title])
                              : "",
                          hintStyle: TextStyle(
                            color: HexColor.fromHex("#8E8E93"),
                            fontSize: 15,
                            fontFamily: "SF Ui Text",
                          ),
                          // Ensure the field is filled
                          border: InputBorder.none,
                          // Removes the border
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          counterText: '',
                        ),
                        validator: (String? value) {
                          if (isValidationCheck) {
                            if (value == null || value.trim().isEmpty) {
                              return 'validation_message_this_field_cannot_be_empty'
                                  .tr();
                            }
                          }
                          return null;
                        },
                        onChanged: (String? value) {
                          isAnyThingUpdate = true;
                          context
                              .read<BottomNavigationBloc>()
                              .isPageCollectionAddEdit = true;
                        },

                        onTapOutside: (PointerDownEvent event) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                        readOnly:
                            !isEditable, // Make TextField non-editable if needed
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildIncrementDecrement(
    String title,
  ) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return Column(
      children: [
        const SizedBox(height: 2),
        Container(
          color: isLightMode
              ? HexColor.fromHex("#F0F0F0")
              : HexColor.fromHex("#202020"),
          padding: const EdgeInsets.fromLTRB(20, 16, 0, 16),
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
                    color: HexColor.fromHex("#8E8E93"),
                    fontSize: 15,
                    fontFamily: "SF Ui Text",
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(itemCount.toString()),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: isLightMode
                            ? CupertinoColors.lightBackgroundGray
                            : CupertinoColors.darkBackgroundGray,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // Minus Button
                          InkWell(
                            onTap: _decrementCounter,
                            child: Container(
                              padding: const EdgeInsets.fromLTRB(12, 9, 12, 9),
                              child: const Icon(Icons.remove, size: 16),
                            ),
                          ),
                          Container(
                            color: CupertinoColors.systemGrey4,
                            height: 20,
                            width: 1,
                          ),
                          // Plus Button
                          InkWell(
                            onTap: _incrementCounter,
                            child: Container(
                              padding: const EdgeInsets.fromLTRB(12, 9, 12, 9),
                              child: const Icon(Icons.add, size: 16),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _incrementCounter() {
    setState(() {
      itemCount++;
    });
  }

  void _decrementCounter() {
    setState(() {
      if (itemCount > 1) itemCount--;
    });
  }
}
