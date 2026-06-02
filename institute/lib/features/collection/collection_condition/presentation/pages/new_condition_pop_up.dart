import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/util/show_snackbar.dart';
import 'package:tmo_institution/features/collection/collection_condition/data/models/ConditionListDataItem.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/use_cases/create_collection_condition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_condition/presentation/bloc/collection_condition_bloc.dart';
import 'package:tmo_institution/widgets/collection/collection_common_builditem.dart';

class NewConditionViewPopUp extends StatefulWidget {
  final ConditionListDataItem? editObj;
  const NewConditionViewPopUp(this.editObj, {super.key});

  @override
  State<NewConditionViewPopUp> createState() => _NewConditionPopUpState();
}

class _NewConditionPopUpState extends State<NewConditionViewPopUp> {
  // Form key to handle validation
  final _formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.editObj != null) {
      setEditData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionConditionBloc, CollectionConditionState>(
        builder: (context, state) {
      EasyLoading.dismiss();
      if (state is ConditionListLoading) {
        EasyLoading.show(status: 'Loading...'.tr());
      }
      return mainUi();
    }, listener: (context, state) {
      if (state is CreateConditionSuccess) {
        EasyLoading.dismiss();
        context.pop(state.createdData);
        showSnackBar(context, "message_condition_create_success".tr());
      } else if (state is UpdateConditionSuccess) {
        EasyLoading.dismiss();
        context.pop();
        showSnackBar(context, "message_condition_update_success".tr());
      }
      if (state is ConditionListFail) {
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

  DraggableScrollableSheet mainUi() {
    return DraggableScrollableSheet(
        initialChildSize: 0.9, // Initial size when sheet is opened
        minChildSize: 0.25, // Minimum size when the sheet is draggable
        maxChildSize: 0.9, // Maximum size the sheet can expand to
        builder: (BuildContext context, ScrollController scrollController) {
          return Form(
            key: _formKey,
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).appBarTheme.backgroundColor,
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12)), // Rounded corners at the top
              ),
              child: Column(children: [
                Column(children: [
                  customHeader(),
                  Column(
                    children: [
                      CollectionCommonBuiltem(
                          'label_hint_name'.tr(), nameController),
                      // buildDescription("Description", descriptionController),
                    ],
                  ),
                ])
              ]),
            ),
          );
        });
  }

  Widget customHeader() {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context)
            .bottomSheetTheme
            .backgroundColor, //Theme.of(context).appBarTheme.backgroundColor,
        borderRadius: const BorderRadius.vertical(
            top: Radius.circular(12)), // Rounded corners at the top
      ),
      child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey[400], // Handle color
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            // Custom Header Bar
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 8.0), // Adds some padding
              child: Row(
                mainAxisAlignment: MainAxisAlignment
                    .spaceBetween, // Aligns "Cancel" and "Done"
                children: [
                  TextButton(
                    onPressed: () {
                      context.pop();
                    },
                    child: Text('cancel'.tr(),
                        style: TextStyle(
                            color: Colors.blue,
                            fontSize: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.fontSize)),
                  ),
                  Text(
                      (widget.editObj == null)
                          ? 'label_new_condition'.tr()
                          : 'label_edit_condition'.tr(),
                      style: Theme.of(context).textTheme.labelLarge),
                  TextButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        if (widget.editObj == null) {
                          context.read<CollectionConditionBloc>().add(
                                  CreateConditionEvent(
                                      CreateCollectionConditionParams(
                                condition: nameController.text,
                              )));
                        } else {
                          context
                              .read<CollectionConditionBloc>()
                              .add(UpdateConditionEvent(
                                  UpdateCollectionConditionParams(
                                    condition: nameController.text,
                                  ),
                                  widget.editObj?.id?.toInt() ?? 0));
                        }
                      }
                    },
                    child: Text(
                        (widget.editObj == null)
                            ? 'btn_save'.tr()
                            : 'site_crt_btn_text_update'.tr(),
                        style: TextStyle(
                            color: Colors.blue,
                            fontSize: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.fontSize)),
                  ),
                ],
              ),
            )
          ]),
    );
  }

  Widget buildDescription(String title, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(height: 1),
        Padding(
          padding: const EdgeInsets.fromLTRB(25, 16, 25, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                    color: HexColor.fromHex("#8E8E93"),
                    fontSize: 15,
                    fontFamily: "SF Ui Text"),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 95,
                child: TextField(
                  controller: controller,
                  maxLines: 4,
                  decoration: InputDecoration(
                    fillColor: Colors.transparent,
                    hintText: 'hint_enter_text'.tr(),
                    hintStyle: TextStyle(
                        fontSize: 14, color: HexColor.fromHex("#8E8E93")),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: Theme.of(context)
                              .dividerColor), // Static border color when not editing
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: Theme.of(context).dividerColor,
                          width: 1.0), // Border color when focused (editing)
                    ),
                  ),
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  setEditData() {
    nameController.text = widget.editObj?.condition ?? "";
  }
}
