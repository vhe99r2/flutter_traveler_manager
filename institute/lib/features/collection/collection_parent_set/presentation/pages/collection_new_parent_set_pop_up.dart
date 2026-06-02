import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/util/show_snackbar.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/domain/use_cases/create_collection_parent_set_usecase.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/presentation/bloc/collection_parent_set_bloc.dart';
import 'package:tmo_institution/widgets/collection/collection_common_builditem.dart';

class CollectionNewParentSetPopUp extends StatefulWidget {
  const CollectionNewParentSetPopUp({super.key});

  @override
  State<CollectionNewParentSetPopUp> createState() =>
      _CollectionNewParentSetState();
}

class _CollectionNewParentSetState extends State<CollectionNewParentSetPopUp> {
  TextEditingController nameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionParentSetBloc, CollectionParentSetState>(
        builder: (context, state) {
      if (state is ParentSetListLoading) {
        EasyLoading.show(status: 'Loading...'.tr());
      } else if (state is CreateParentSetSuccess) {
        Navigator.of(context).pop();
      }
      return mainUi();
    }, listener: (context, state) {
      if (state is ParentSetListFail) {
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
          return Container(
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
                    buildDescription("description".tr(), descriptionController),
                  ],
                ),
              ])
            ]),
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
                      Navigator.of(context).pop();
                    },
                    child: Text('cancel'.tr(),
                        style: TextStyle(
                            color: Colors.blue,
                            fontSize: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.fontSize)),
                  ),
                  Text('new_parentset'.tr(),
                      style: Theme.of(context).textTheme.labelLarge),
                  TextButton(
                    onPressed: () {
                      context.read<CollectionParentSetBloc>().add(
                              CreateParentSetEvent(
                                  CreateCollectionParentSetParams(
                            condition: nameController.text,
                          )));
                    },
                    child: Text('btn_save'.tr(),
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
}
