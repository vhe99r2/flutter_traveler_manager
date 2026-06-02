import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/util/show_snackbar.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionDataItems.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionDetailResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/create_organization_permission_usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/presentation/bloc/organization_permission_bloc.dart';
import 'package:tmo_institution/features/organization_permission_sets/presentation/pages/organization_permission_select.dart';

class NewOrganizationPermissionView extends StatefulWidget {
  static const String name = "NewOrganizationPermissionView";
  const NewOrganizationPermissionView({super.key});

  @override
  State<NewOrganizationPermissionView> createState() =>
      _NewOrganizationPermissionState();
}

class _NewOrganizationPermissionState
    extends State<NewOrganizationPermissionView> {
  // Form key to handle validation
  final _formKey = GlobalKey<FormState>();
  OrganizationPermissionDataItems? editObj;
  Map<String, Map<String, dynamic>> modulePermissions = {};
  List<ModulePermission> editModulePermissions = [];
  TextEditingController nameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

// FocusNode for the Name TextFormField
  final FocusNode _nameFocusNode = FocusNode();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    editObj = context.read<OrganizationPermissionBloc>().editObj;
    if (editObj != null) {
      context
          .read<OrganizationPermissionBloc>()
          .add(OrganizationPermissionDetailGetDataEvent());
    }
    // Request focus on the name text field when the popup opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _nameFocusNode.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationPermissionBloc,
        OrganizationPermissionState>(builder: (context, state) {
      if (state is OrganizationPermissionLoading) {
        EasyLoading.show(status: 'dialog_loading'.tr());
      }
      return mainUi();
    }, listener: (context, state) {
      EasyLoading.dismiss();
      if (state is OrganizationPermissionDetailSuccess) {
        setEditData(state.response);
      } else if (state is CreateOrganizationPermissionSuccess) {
        EasyLoading.dismiss();
        // showSnackBar(context, "Organization Permission Created Successfully");
        //   showSnackBar(context, "msg_org_permission_create_success".tr());
        backPopWithData(state.createdData);
      }else if (state is UpadteOrganizationPermissionSuccess) {
        EasyLoading.dismiss();
        showSnackBar(
            context, "Organization Permission Edited Successfully");
        backPopWithData(null);
      } else if (state is OrganizationPermissionFail) {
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
                        ? 'new_permission_set'.tr()
                      : 'edit_permission_set'.tr(),
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontSize: 22)),
            ),
            Column(children: [
              Column(
                children: [
                  buildItem('label_hint_name'.tr(), nameController),
                  buildItem('description'.tr(), descriptionController),
                  buildButton('label_header_permissions'.tr(), onTap: () async {
                    var data = await context.pushNamed(
                        OrganizationPermissionSelectView.name,
                        extra: editModulePermissions);
                    if (data != null &&
                        data is Map<String, Map<String, dynamic>>) {
                      modulePermissions = data;
                      editModulePermissions = convertPermissionsToModulePermissionList(data);
                      context.read<OrganizationPermissionBloc>().updateEditModulePermissions(editModulePermissions);
                      print(data);
                    }
                  }),
                  // buildDescription("Name", nameController),
                ],
              ),
            ])
          ]),
        ),
      ),
    );
  }


  List<ModulePermission> convertPermissionsToModulePermissionList(Map<String, Map<String, dynamic>> permissions) {
    List<ModulePermission> modulePermissionsList = [];

    permissions.forEach((moduleName, permissionData) {
      modulePermissionsList.add(ModulePermission(
        module: moduleName,
        adminModuleId: permissionData['admin_module_id'],
        read: permissionData['read'] ?? false,
        write: permissionData['write'] ?? false,
        edit: permissionData['edit'] ?? false,
        delete: permissionData['delete'] ?? false,
        import: permissionData['import']??false,
        export: permissionData['export']??false
      ));
    });

    return modulePermissionsList;
  }
  backPopWithData(OrganizationPermissionDataItems? data){
    if(data!=null){
      context.pop(data);
    }else{
      context.pop();
    }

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
                    List<Map<String, dynamic>> modulePermissionsList =
                        modulePermissions.values.toList();

                    if (editObj == null) {
                      context.read<OrganizationPermissionBloc>().add(
                          CreateOrganizationPermissionEvent(
                              CreateOrganizationPermissionParams(
                                  name: nameController.text,
                                  description: descriptionController.text,
                                  modulePermissions: modulePermissionsList)));
                    } else {
                      context.read<OrganizationPermissionBloc>().add(
                          UpdateOrganizationPermissionEvent(
                              CreateOrganizationPermissionParams(
                                  name: nameController.text,
                                  description: descriptionController.text,
                                  modulePermissions: modulePermissionsList),
                              editObj!.id?.toInt() ?? 0));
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
              ],
            ),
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
                      color: HexColor.fromHex("#8E8E93"),
                      fontSize: 15,
                      fontFamily: "SF Ui Text",
                    ),
                  ),
                ),
                const Spacer(),
                if ((rightText ?? "") != "")
                  Text(
                    rightText ?? "",
                    style: TextStyle(
                        color: HexColor.fromHex("#8E8E93"),
                        fontSize: 15,
                        fontFamily: "SF Ui Text"),
                  ),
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

  setEditData(OrganizationPermissionDetaildata? response) {
    nameController.text = response?.name ?? "";
    descriptionController.text = response?.description ?? "";
    editModulePermissions = response?.modulePermissions ?? [];
  }
}
