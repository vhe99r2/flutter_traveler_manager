import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/SourceContactEntityDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/create_source_contact_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/presentation/bloc/source_contact_entity_bloc.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/presentation/bloc/source_contact_entity_event.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/presentation/bloc/source_contact_entity_state.dart';
import 'package:tmo_institution/widgets/collection/collection_common_builditem.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/util/show_snackbar.dart';

class NewSourceContactEntityViewPopUp extends StatefulWidget {
  const NewSourceContactEntityViewPopUp({super.key, this.editObj});
  final SourceContactEntityDataItems? editObj;
  @override
  State<NewSourceContactEntityViewPopUp> createState() =>
      _NewLocationViewPopUpState();
}

class _NewLocationViewPopUpState
    extends State<NewSourceContactEntityViewPopUp> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();

// FocusNode for the Name TextFormField
  final FocusNode _nameFocusNode = FocusNode();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.editObj != null) {
      setEditData();
    }
    // Request focus on the name text field when the popup opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _nameFocusNode.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SourceContactEntityBloc, SourceContactEntityState>(
        builder: (context, state) {
      if (state is SourceContactEntityListLoading) {
        EasyLoading.show(status: 'Loading...'.tr());
      } else if (state is CreateSourceContactEntitySuccess) {
        EasyLoading.dismiss();
        Navigator.of(context).pop();
      }
      return mainUi();
    }, listener: (context, state) {
      if (state is UpdateSourceContactEntitySuccess) {
        showSnackBar(context,
            "${context.read<SourceContactEntityBloc>().title} ${"msg_updated_successfully".tr()}");
          context.pop();
      } else if (state is SourceContactEntityFail) {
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
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        customHeader(),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                          child: Text(
                              (widget.editObj == null)
                                  ? "${context.read<SourceContactEntityBloc>().title}  ${"lable_contact_type".tr()}"
                                  : "label_edit_contact_entity_type".tr(args: [
                                      context
                                          .read<SourceContactEntityBloc>()
                                          .title
                                    ]),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w600)),
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            controller: scrollController,
                            child: Column(
                              children: [
                                CollectionCommonBuiltem(
                                    'label_hint_name'.tr(), nameController,
                                    focusNode: _nameFocusNode),
                              ],
                            ),
                          ),
                        ),
                      ])));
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
                  // Text('New Location',
                  //     style: Theme.of(context).textTheme.labelLarge),
                  TextButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        var objParam = CreateSourceContactEntityParams(
                            name: nameController.text.toString(),
                            isContact: context
                                .read<SourceContactEntityBloc>()
                                .isContact);

                        if (widget.editObj == null) {
                          context
                              .read<SourceContactEntityBloc>()
                              .add(CreateSourceContactEntityEvent(objParam));
                        } else {
                          context.read<SourceContactEntityBloc>().add(
                              UpdateSourceContactEntityEvent(
                                  objParam, (widget.editObj?.id ?? 0).toInt()));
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

  setEditData() {
    nameController.text = widget.editObj?.name ?? "";
  }
}
