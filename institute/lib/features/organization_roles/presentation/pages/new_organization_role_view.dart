import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/util/date_utils.dart';
import 'package:tmo_institution/core/util/show_snackbar.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionDataItems.dart';
import 'package:tmo_institution/features/organization_permission_sets/presentation/pages/organization_permission_screen.dart';
import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleDetailResponse.dart';
import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleResponse.dart';
import 'package:tmo_institution/features/organization_roles/data/models/new/OrganizationRoleDataItems.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/create_organization_role_usecase.dart';
import 'package:tmo_institution/features/organization_roles/presentation/bloc/organization_role_bloc.dart';
import 'package:tmo_institution/features/organization_roles/presentation/bloc/organization_role_event.dart';
import 'package:tmo_institution/features/organization_roles/presentation/bloc/organization_role_state.dart';

import '../../data/models/organization_role/Create_organization_role_response.dart';

class NewOrganizationRoleView extends StatefulWidget {
  static const String name = "NewOrganizationRoleView";
  const NewOrganizationRoleView({super.key});

  @override
  State<NewOrganizationRoleView> createState() => _NewOrganizationRoleState();
}

class _NewOrganizationRoleState extends State<NewOrganizationRoleView> {
  // Form key to handle validation
  final _formKey = GlobalKey<FormState>();
  OrganizationRoleDataItems? editObj;
  Map<String, Map<String, dynamic>> moduleRoles = {};
  // List<ModuleRole> editModuleRoles = [];
  TextEditingController nameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController permissionSetController = TextEditingController();

  OrganizationPermissionDataItems? moduleUser;
// FocusNode for the Name TextFormField
  final FocusNode _nameFocusNode = FocusNode();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    editObj = context.read<OrganizationRoleBloc>().editObj;
    if (editObj != null) {
      context.read<OrganizationRoleBloc>().add(OrganizationRoleDetailGetDataEvent());
    }
    // Request focus on the name text field when the popup opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _nameFocusNode.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationRoleBloc, OrganizationRoleState>(
        builder: (context, state) {
      if (state is OrganizationRoleLoading) {
        EasyLoading.show(status: 'Loading...'.tr());
      }
      return mainUi();
    }, listener: (context, state) {
      EasyLoading.dismiss();
      if (state is OrganizationRoleDetailSuccess) {
        setEditData(state.response);
      } else if (state is CreateOrganizationRoleSuccess) {
        EasyLoading.dismiss();
        showSnackBar(context, "role_created_successfully".tr());
        backPopWithData(state.createdData);
      }else if (state is UpadteOrganizationRoleSuccess) {
        EasyLoading.dismiss();
        showSnackBar(context, "organization_role_edited_successfully".tr());
        context.pop(); // Just go back without returning data
        // backPopWithData(null);
      } else if (state is OrganizationRoleFail) {
        EasyLoading.dismiss();
        try {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
            //EasyLoading.showError(state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context, "error_message_no_internet_available".tr());

          } else if (state.failure is CacheFailure) {
            print(" CacheFailure no token");
          }
        } catch (e) {
          print("Exception no token");
        }
      }
    });
  }


  backPopWithData(OrganizationRoleItem? data){
    if(data!=null){
      context.pop(data);
    }else{
      context.pop();
    }

  }
  mainUi() {
    return SafeArea(
      child: Form(
        key: _formKey,
        child: Container(
          decoration: BoxDecoration(
              color: Theme.of(context).appBarTheme.backgroundColor),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            customHeader(),
            Padding(
              padding: const EdgeInsets.only(left: 20, bottom: 20),
              child: Text(
                  (editObj == null)
                      ? 'new_organization_role'.tr()
                      : 'edit_organization_role'.tr(),
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontSize: 22)),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(children: [
                  Column(
                    children: [
                      buildItem('label_hint_name'.tr(), nameController),
                      buildItem('description'.tr(), descriptionController),
                      buildItem('permission_sets'.tr(), permissionSetController,
                          isEditable: false, onTap: () async {
                        var data = await context.pushNamed(
                            OrganizationPermissionScreen.name,
                            extra: moduleUser);
                        if (data != null) {
                          moduleUser = OrganizationPermissionDataItems.fromJson(data);
                          permissionSetController.text = moduleUser?.name ?? "";
                          setState(() {});
                        }
                      }, rightArrow: true),
                    ],
                  ),
                ]),
              ),
            )
          ]),
        ),
      ),
    );
  }

  Widget customHeader() {
    return SizedBox(
      height: 54,
      child: Stack(
        // Aligns "Cancel" and "Done"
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
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    List<Map<String, dynamic>> moduleRolesList =
                        moduleRoles.values.toList();

                    if (editObj == null) {
                      context.read<OrganizationRoleBloc>().add(
                          CreateOrganizationRoleEvent(
                              CreateOrganizationRoleParams(
                                  name: nameController.text,
                                  description: descriptionController.text,
                                  organizationMemberRoleId:
                                      moduleUser?.id ?? 0)));
                    } else {
                      context.read<OrganizationRoleBloc>().add(
                          UpdateOrganizationRoleEvent(
                              CreateOrganizationRoleParams(
                                  name: nameController.text,
                                  description: descriptionController.text,
                                  organizationMemberRoleId:
                                      moduleUser?.id ?? 0),
                              editObj!.id!.toInt()));
                    }
                  }
                },
                child: Text(
                    (editObj == null)
                        ? 'btn_save'.tr()
                        : 'site_crt_btn_text_update'.tr(),
                    style: TextStyle(
                        color: Colors.blue,
                        fontSize:
                            Theme.of(context).textTheme.labelLarge?.fontSize)),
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
      bool showHintText = true,
      int maxLines = 1,
      int maxLength = 75,
      bool rightArrow = false}) {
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
                          hintText: showHintText
                              ? isEditable
                                  ? "label_hint_enter_text_here".tr()
                                  : "${"select".tr()} $title"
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
                if (rightArrow)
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

  setEditData(OrganizationRoleDetailData? response) {
    nameController.text = response?.name ?? "";
    descriptionController.text = response?.description ?? "";
    moduleUser = OrganizationPermissionDataItems(
        id: response?.permissionSetId, name: response?.permissionSetName);
    permissionSetController.text = moduleUser?.name ?? "";
    // editModuleRoles = response?.moduleRoles ?? [];
  }

  Future<DateTime?> _pickDate(
      BuildContext context,
      DateTime selectedDate,
      DateTime firstDate,
      DateTime lastDate,
      ValueChanged<DateTime> onDateChanged) async {
    var pickedDate = await DateUtil.showCustomDatePicker(context,
        initialDateStr:
            (selectedDate == null) ? null : selectedDate.toString());
    if (pickedDate != null && pickedDate != selectedDate) {
      onDateChanged(pickedDate); // Notify parent of the new date
    }
    return null;
  }
}
