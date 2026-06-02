import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/add_in_out_method_usecase.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/collection/collection_common_builditem.dart';
import '../../../collection/collection_move_this_item/data/models/CollectionMoveThisItemDataItems.dart';
import '../bloc/organization_data_bloc.dart';

class NewInMethodPopUp extends StatefulWidget {

  final String? itemStatusType;
  final CollectionMoveThisItemDataItems? editObj;
  const NewInMethodPopUp(this.editObj,this.itemStatusType,{super.key});


  @override
  State<NewInMethodPopUp> createState() => _NewInMethodPopUpState();
}

class _NewInMethodPopUpState extends State<NewInMethodPopUp> {

  final _formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if(widget.editObj!=null){
      nameController.text = widget.editObj?.name??"";
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationDataBloc,
        OrganizationDataState>(
      builder: (context, state) {
       if(state is OrganizationDataLoading) {
         EasyLoading.show(status: 'Loading...'.tr());
       }
        return mainUi();
      },
      listener: (context, state) {
        if(state is AddEditMethodSuccess){
          EasyLoading.dismiss();
          Navigator.of(context).pop(true);
        }else if(state is OrganizationDataExportFail){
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
      },
    );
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
                  Text('${widget.editObj!=null?"Edit":"New"}  ${widget.itemStatusType=="IN"?"In":"Out"} Methods'.tr(),
                      style: Theme.of(context).textTheme.labelLarge),
                  TextButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        if(widget.editObj!=null){
                          BlocProvider.of<OrganizationDataBloc>(context).add(AddItemInOutMethodeDataEvent(AddInOutMethodParams( id: widget.editObj?.id?.toInt(),itemStatus: nameController.text, itemStatusType: widget.itemStatusType!)));
                        }else{
                          BlocProvider.of<OrganizationDataBloc>(context).add(AddItemInOutMethodeDataEvent(AddInOutMethodParams( itemStatus: nameController.text, itemStatusType: widget.itemStatusType!)));
                        }
                      }
                    },
                    child: Text(
                        'btn_save'.tr(),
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
}
