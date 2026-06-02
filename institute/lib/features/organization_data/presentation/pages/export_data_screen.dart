import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/core/services/permission/permission_service.dart';
import 'package:tmo_institution/features/Activity/presentation/pages/activity_history_screen.dart';
import 'package:tmo_institution/features/analytics/presentation/bloc/analytics_bloc.dart';
import 'package:tmo_institution/features/collection/collection_category/presentation/pages/category_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/pages/collection_item_screen.dart';
import 'package:tmo_institution/features/collection/collection_location/presentation/pages/location_list_screen.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/bloc/collection_view_bloc.dart';
import 'package:tmo_institution/features/organization/presentation/bloc/organization_bloc.dart';
import 'package:tmo_institution/features/organization_dashboard/presentation/pages/organization_dashboard_screen.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/download_file_usecase.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/generate_file_usecase.dart';
import 'package:tmo_institution/features/organization_data/presentation/pages/what_to_export_screen.dart';
import 'package:tmo_institution/features/organization_data/presentation/widgets/export_data_enum.dart';
import 'package:tmo_institution/features/sites/site_item/presentation/pages/site_item_screen.dart';
import 'package:tmo_institution/widgets/tab_bar_section_header.dart';
import 'package:tmo_institution/widgets/tab_bar_section_tile.dart';
import '../../../../core/constant/colors.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/input_form_button.dart';
import '../../../collection/collection_sub_collection/presentation/pages/sub_collection_screen.dart';
import '../../../collection/collection_view/presentation/pages/collection_view_screen.dart';
import '../../../collection/source/collelction_source_contact/presentation/pages/source_contact_screen.dart';
import '../../../collection/source/collelction_source_contact_entity_type/presentation/pages/source_contact_entity_screen.dart';
import '../../../collection/source/collelction_source_entity/presentation/pages/source_entity_screen.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../bloc/organization_data_bloc.dart';

class ExportDataScreen extends StatefulWidget {
  static const String name = "ExportData";

  const ExportDataScreen({super.key});

  @override
  State<ExportDataScreen> createState() => _ExportDataScreenState();
}

class _ExportDataScreenState extends State<ExportDataScreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController filenameController = TextEditingController();
  // final timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
  String selectedField = "Collection";
  String downloadDirectoryPath = "Downloads";
  ExportDataEnum selectedValue = ExportDataEnum.collection;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationDataBloc, OrganizationDataState>(
        builder: (context, state) {
      if (state is OrganizationDataLoading) {
        EasyLoading.show(status: 'Loading...'.tr());
        // if (OrganizationDashboardList.isEmpty) {
        //   EasyLoading.show(status: 'Loading...'.tr());
        // }
      }
      return Scaffold(
        body: SafeArea(
          child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).appBarTheme.backgroundColor,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Scrollable content below the static header
                    customHeader(),
                    Expanded(
                      child: SingleChildScrollView(
                        // controller: scrollController,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          color: Theme.of(context).appBarTheme.backgroundColor,
                          child: Form(
                            key: _formKey,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                buildButton('label_what_to_export'.tr(),
                                    rightText: selectedField, onTap: () async {
                                  var result = await context
                                      .pushNamed(WhatToExportScreen.name);
                                  if (result != null) {
                                    print("resulte--> $result");
                                    selectedValue = result as ExportDataEnum;
                                    getSelectedData(result);
                                  }
                                }),
                                buildItem(
                                  'label_export_filename'.tr(),
                                  filenameController,
                                ),
                                buildButton('label_where_to_save'.tr(),
                                    rightText: downloadDirectoryPath,
                                    onTap: () async {}),
                                50.heightBox,
                                InputFormButton(
                                  color: kLightPrimaryColor,
                                  cornerRadius: 8.0,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 80),
                                  onClick: ()  async{
                                    if (_formKey.currentState!.validate()) {
                                       apiCall(selectedField);
                                    }
                                  },
                                  titleText: 'label_export_download'.tr(),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                  ])),
        ),
      );
    }, listener: (context, state) {
      if (state is GenerateFileSuccess) {
        downloadFileApi(state.response.data!);
      } else if (state is DownloadFileSuccess) {
        EasyLoading.dismiss();
        showSnackBar(context, "msg_success_download".tr());
      } else if (state is OrganizationDataExportFail) {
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
  void downloadFileApi(String url) async {
    // var directory= await getExternalStorageDirectory();
    Directory? downloadsDir;
    if (Platform.isAndroid) {
      downloadsDir = Directory('/storage/emulated/0/Download');
      if (!await downloadsDir.exists()) {
        downloadsDir = await getExternalStorageDirectory();
      }
    } else {
      downloadsDir = await getApplicationSupportDirectory();
    }
    final timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());

    final savePath = "${downloadsDir!.path}/${filenameController.text}_$timestamp.csv";
    // final savePath = "${downloadsDir!.path}/${filenameController.text}.csv";
    context.read<OrganizationDataBloc>().add(DownloadFileEvent(DownloadParams(url: url, savePath: savePath)));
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
          Center(
            child: Text("label_export_data".tr(),
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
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
                        fontSize: 15,
                        color: HexColor.fromHex(
                            "#8E8E93") // Optionally set the font size
                        ),
                  ),
                ),
                20.widthBox,
                if ((rightText ?? "") != "")
                  Text(
                    rightText ?? "",
                    style: TextStyle(
                        color: isLightMode ? Colors.black : Colors.white,
                        fontSize: 15,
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

  Widget buildItem(String title, TextEditingController editingController,
      {bool isEditable = true,
      VoidCallback? onTap,
      bool isValidationCheck = true,
      bool showHintText = true,
      int maxLines = 1,
      int maxLength = 75}) {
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
                const SizedBox(width: 36),
                Expanded(
                  child: GestureDetector(
                    onTap: isEditable
                        ? null // Do nothing if editable
                        : onTap, // Trigger action if not editable
                    child: AbsorbPointer(
                      absorbing: !isEditable, // Absorb input if not editable
                      child: TextFormField(
                        maxLines: maxLines,
                        style: TextStyle(
                          fontSize: 16,
                          color: isLightMode ? Colors.black : Colors.white,
                        ),
                        controller: editingController,
                        maxLength: isEditable ? maxLength : 150,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(0.0),
                          isDense: true,
                          fillColor: Colors.transparent,
                          filled: true,
                          hintText: "hint_export_data_enter_file_name".tr(),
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

  void getSelectedData(ExportDataEnum value) {
    switch (value) {
      case ExportDataEnum.collection:
        selectedField = "Collection";
        break;
      case ExportDataEnum.itemCategory:
        selectedField = "Category";
        break;
      case ExportDataEnum.inMethods:
        selectedField = "ItemIn";
        break;
      case ExportDataEnum.outMethods:
        selectedField = "ItemOut";
        break;
      case ExportDataEnum.sucollections:
        selectedField = "Subcollections";

        break;
      case ExportDataEnum.locations:
        selectedField = "Locations";
        break;
      case ExportDataEnum.organizationUsers:
        selectedField = "Organization users";
        break;
      case ExportDataEnum.permissionSets:
        selectedField = "Permission Sets";
        break;
      case ExportDataEnum.organizationRoles:
        selectedField = "Organization Roles";
        break;
      case ExportDataEnum.contacts:
        selectedField = "Contacts";
        break;
      case ExportDataEnum.contactTypes:
        selectedField = "Contact Types";
        break;
      case ExportDataEnum.entities:
        selectedField = "Entities";
        break;
      case ExportDataEnum.entityTypes:
        selectedField = "Entity Types";
        break;
    }

    setState(() {});
  }

  static Future<bool> _permissionRequest() async {
    PermissionStatus result;
    result = await Permission.storage.request();
    if (result.isGranted) {
      return true;
    } else {
      return false;
    }
  }

  void apiCall(String selectedField){
    context.read<OrganizationDataBloc>().add(
        GenerateFileEvent(GenerateFileParams(
            export: selectedField,
            fileName:
            filenameController.text)));
  }


}
