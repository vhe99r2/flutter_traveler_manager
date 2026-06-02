import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/presentation/bloc/source_bloc.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/SourceContactDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/presentation/pages/source_contact_screen.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/SourceEntityDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/presentation/pages/source_entity_screen.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/util/show_snackbar.dart';

class SourceMainScreen extends StatefulWidget {
  static const String name = "SourceMainScreen";
  const SourceMainScreen({super.key});

  @override
  State<SourceMainScreen> createState() => _SourceMainScreenState();
}

class _SourceMainScreenState extends State<SourceMainScreen> {
  final TextEditingController _personController = TextEditingController();
  final TextEditingController _entityController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // context.read<SourceBloc>().add(GetSourceListDataEvent());
    var selectedItem = context.read<SourceBloc>().selectedItem;
    if (selectedItem != null) {
      if (selectedItem.sourceType == "CONTACT") {
        context.read<SourceBloc>().selectedContactItem =
            SourceContactDataItems.fromJson(selectedItem.toJson());
        _personController.text =
            "${context.read<SourceBloc>().selectedContactItem?.firstName ?? ""} ${context.read<SourceBloc>().selectedContactItem?.lastName ?? ""}";
      }
      if (selectedItem.sourceType == "ENTITY") {
        context.read<SourceBloc>().selectedEntityItem =
            SourceEntityDataItems.fromJson(selectedItem.toJson());
        _entityController.text =
            context.read<SourceBloc>().selectedEntityItem?.name ?? "";
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SourceBloc, SourceState>(builder: (context, state) {
      EasyLoading.dismiss();
      if (state is SourceListLoading) {
      } else if (state is SourceListSuccess) {
      } else if (state is DeleteSourceSuccess) {
      } else if (state is CreateSourceSuccess) {
        context.read<SourceBloc>().totalPage = 1;
        context.read<SourceBloc>().currentPage = 1;
        context.read<SourceBloc>().add(GetSourceListDataEvent());
        Future.delayed(const Duration(milliseconds: 500)).then((_) {
          showSnackBar(context,
              "msg_source_type_create_success".tr(args: [context.read<SourceBloc>().title]));
        });
      }

      return mainUi(context);
    }, listener: (context, state) {
      if (state is UpdateSourceSuccess) {
      } else if (state is DeleteSourceSuccess) {
      } else if (state is SourceFail) {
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
    return Scaffold(body:
      SafeArea(
          child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customHeader(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
                  child: Text(context.read<SourceBloc>().title,
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                ),
                buildItem("label_source_person".tr(), _personController, onTap: () async {
                  var data = await context.pushNamed(SourceContactScreen.name,
                      extra: [
                        context.read<SourceBloc>().selectedContactItem,
                        context.read<SourceBloc>().title
                      ]);
                  if (data != null) {
                    context.read<SourceBloc>().selectedContactItem =
                        SourceContactDataItems.fromJson(data);
                    _personController.text =
                        "${SourceContactDataItems.fromJson(data).firstName ?? ""} ${SourceContactDataItems.fromJson(data).lastName}";

                    context.read<SourceBloc>().selectedEntityItem = null;
                    _entityController.text = "";
                  }
                }, isEditable: false),
                buildItem("label_souce_entity".tr(), _entityController, onTap: () async {
                  var data = await context.pushNamed(SourceEntityScreen.name,
                      extra: [
                        context.read<SourceBloc>().selectedEntityItem,
                        context.read<SourceBloc>().title
                      ]);
                  if (data != null) {
                    context.read<SourceBloc>().selectedEntityItem =
                        SourceEntityDataItems.fromJson(data);
                    _entityController.text =
                        SourceEntityDataItems.fromJson(data).name ?? "";

                    context.read<SourceBloc>().selectedContactItem = null;
                    _personController.text = "";
                  }
                }, isEditable: false),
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
                  // if (context.read<SourceBloc>().selectedEntityItem != null) {
                  //   context.pop(context
                  //       .read<SourceBloc>()
                  //       .selectedEntityItem
                  //       ?.toJson());
                  // } else if (context.read<SourceBloc>().selectedContactItem !=
                  //     null) {
                  //   context.pop(context
                  //       .read<SourceBloc>()
                  //       .selectedContactItem
                  //       ?.toJson());
                  // } else {
                  context.pop();
                  // }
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
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton(
                onPressed: () {
                  if (context.read<SourceBloc>().selectedEntityItem != null) {
                    context.pop(context
                        .read<SourceBloc>()
                        .selectedEntityItem
                        ?.toJson());
                  } else if (context.read<SourceBloc>().selectedContactItem !=
                      null) {
                    context.pop(context
                        .read<SourceBloc>()
                        .selectedContactItem
                        ?.toJson());
                  } else {
                    context.pop();
                  }
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero, // Remove padding
                  minimumSize: const Size(
                      0, 0), // Set the minimum size to match the icon size
                ),
                child:  Text(
                  "btn_save".tr(),
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ),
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
                        maxLength: 150,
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

                        onChanged: (String? value) {},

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
}
