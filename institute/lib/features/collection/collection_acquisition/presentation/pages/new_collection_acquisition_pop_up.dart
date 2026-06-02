import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/util/show_snackbar.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionDataItems.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/use_cases/create_collection_acquisition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/presentation/bloc/collection_acquisition_bloc.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/presentation/bloc/collection_acquisition_event.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/presentation/bloc/collection_acquisition_state.dart';
import 'package:tmo_institution/widgets/collection/collection_common_builditem.dart';

class NewCollectionAcquisitionViewPopUp extends StatefulWidget {
  final CollectionAcquisitionDataItems? editObj;
  const NewCollectionAcquisitionViewPopUp(this.editObj, {super.key});
  @override
  State<NewCollectionAcquisitionViewPopUp> createState() =>
      _NewCollectionViewPopUpState();
}

class _NewCollectionViewPopUpState
    extends State<NewCollectionAcquisitionViewPopUp> {
  // Form key to handle validation
  final _formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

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
    return BlocConsumer<CollectionAcquisitionBloc, CollectionAcquisitionState>(
        builder: (context, state) {
      if (state is CollectionAcquisitionLoading) {
        EasyLoading.show(status: 'Loading...'.tr());
      } else if (state is CreateCollectionAcquisitionSuccess) {
        EasyLoading.dismiss();
        // showSnackBar(context, "Acquisition Created Successfully");
        Navigator.of(context).pop(state.createdData);
      }
      return mainUi();
    }, listener: (context, state) {
      if (state is UpadteCollectionAcquisitionSuccess) {
        EasyLoading.dismiss();
        showSnackBar(context, "message_success_acquisition_edit".tr());
        Navigator.of(context).pop();
      } else if (state is CollectionAcquisitionFail) {
        EasyLoading.dismiss();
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
                          'label_hint_name'.tr(), nameController,
                          focusNode: _nameFocusNode),
                      // buildDescription("Name", nameController),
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
                  Text(
                      (widget.editObj == null)
                          ? 'add_acquisition_header'.tr()
                          : 'edit_acquisition_header'.tr(),
                      style: Theme.of(context).textTheme.labelLarge),
                  TextButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        if (widget.editObj == null) {
                          context.read<CollectionAcquisitionBloc>().add(
                              CreateCollectionAcquisitionEvent(
                                  CreateCollectionAcquisitionParams(
                                      name: nameController.text)));
                        } else {
                          context.read<CollectionAcquisitionBloc>().add(
                              UpdateCollectionAcquisitionEvent(
                                  CreateCollectionAcquisitionParams(
                                      name: nameController.text),
                                  widget.editObj!.id?.toInt() ?? 0));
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
