import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/util/show_snackbar.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/AdminModuleResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/presentation/bloc/organization_permission_bloc.dart';

import '../../data/models/OrganizationPermissionDataItems.dart';

class OrganizationPermissionSelectView extends StatefulWidget {
  static const String name = "OrganizationPermissionSelectView";
  const OrganizationPermissionSelectView({super.key});
  @override
  State<OrganizationPermissionSelectView> createState() =>
      _OrganizationPermissionSelectViewState();
}

class _OrganizationPermissionSelectViewState
    extends State<OrganizationPermissionSelectView> {
  // Form key to handle validation
  List<AdminModule>? adminModules = [];

  final Map<String, Map<String, dynamic>> permissionsData = {};

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context
        .read<OrganizationPermissionBloc>()
        .add(OrganizationPermissionAdminModulesGetDataEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationPermissionBloc,
        OrganizationPermissionState>(builder: (context, state) {
      if (state is OrganizationPermissionLoading) {
        EasyLoading.show(status: 'Loading...'.tr());
      } else if (state is CreateOrganizationPermissionSuccess) {
        EasyLoading.dismiss();
        showSnackBar(context, "permission_created_successfully".tr());
       // context.pop(state.createdData);
        backWithData(state.createdData);

      }
      return mainUi();
    }, listener: (context, state) {
      if (state is OrganizationPermissionAdminModulesSuccess) {
        EasyLoading.dismiss();
        adminModules = state.response;
        setPermissionsData();
      } else if (state is OrganizationPermissionFail) {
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

  backWithData(OrganizationPermissionDataItems data){
    if (mounted && context.canPop()) {
      context.pop(data);
    }
  }

  mainUi() {
    return SafeArea(
      child: Container(
        decoration:
            BoxDecoration(color: Theme.of(context).appBarTheme.backgroundColor),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          customHeader(),
          Padding(
            padding: const EdgeInsets.only(left: 20, bottom: 20),
            child: Text('permissions'.tr(),
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(fontSize: 22)),
          ),
          Expanded(
            child: ListView(
              children: permissionsData.keys.map((section) {
                return buildPermissionSection(
                  title: section,
                  permissions: permissionsData[section]!,
                );
              }).toList(),
            ),
          )
        ]),
      ),
    );
  }

  setPermissionsData() {
    for (var i = 0; i < (adminModules?.length ?? 0); i++) {
      String adminModulesName = (adminModules?[i].name ?? "");
      int adminModuleId = (adminModules?[i].id ?? 0);
      List<String> permissionsKey=adminModules?[i].permissions??[];
      permissionsData[adminModulesName] = {
        'admin_module_id': adminModuleId,
          for (var key in permissionsKey) key: false,

      };
    }
    if (context
        .read<OrganizationPermissionBloc>()
        .editModulePermissions
        .isNotEmpty) {
      setEditData();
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
                        size: 18,
                      ),
                    ),
                    Positioned(
                      left: 14,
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
                  sendPermissionsToBackend(permissionsData);
                },
                child: Text(
                    (context
                            .read<OrganizationPermissionBloc>()
                            .editModulePermissions
                            .isEmpty)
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

  Widget buildPermissionSection({
    required String title,
    required Map<String, dynamic> permissions,
  }) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, top: 15, bottom: 15),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        ...permissions.entries
            .where((entry) => entry.key != 'admin_module_id')
            .map((entry) {
          String permission = entry.key;
          bool isChecked = entry.value;
          bool disable=false;
          if(title=="Dashboard"&&(permission!="read")){
            disable=true;
          }else if(title=="Activity"&&(permission!="read")){
            disable=true;
          }


          String capitalizedPermission =
              permission[0].toUpperCase() + permission.substring(1);

          return disable?Container(
            margin: const EdgeInsets.symmetric(vertical: 2.0),
            padding: const EdgeInsets.fromLTRB(30, 15, 20, 15),
            decoration: BoxDecoration(
              color: isLightMode
                  ? HexColor.fromHex("#F0F0F0")
                  : HexColor.fromHex("#202020"),
              // borderRadius: BorderRadius.circular(4.0),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Opacity(
                  opacity: 0.4,
                  child: Text(
                    capitalizedPermission,
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                const SizedBox(height: 25),
              ],
            ),
          ):GestureDetector(
            onTap: () {
              setState(() {
                if(permission=="edit"&&!isChecked){
                  if(title!="Organization Settings"){
                    permissions["read"]=true;
                    permissions["write"]=true;
                  }
                }else if(permission=="delete"&&!isChecked){
                  permissions["read"]=true;
                  permissions["write"]=true;
                  permissions["edit"]=true;
                }else if(permission=="write"&&!isChecked){
                  permissions["read"]=true;
                }else if(permission=="read" && isChecked){
                  if(title=="Organization Settings"||title=="Dashboard"||title=="Activity"||title=="Organization Data and Analytics"){
                    permissions[permission] = !isChecked;
                    return;
                  }
                  permissions["write"]=false;
                  permissions["edit"]=false;
                  permissions["delete"]=false;
                } else if(permission=="write" && isChecked){
                  permissions["edit"]=false;
                  permissions["delete"]=false;
                }else if(permission=="edit" && isChecked){
                  if(title!="Organization Settings"){
                  permissions["delete"]=false;
                  }
                }
                permissions[permission] = !isChecked;


              });
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 2.0),
              padding: const EdgeInsets.fromLTRB(30, 15, 20, 15),
              decoration: BoxDecoration(
                color: isLightMode
                    ? HexColor.fromHex("#F0F0F0")
                    : HexColor.fromHex("#202020"),
                // borderRadius: BorderRadius.circular(4.0),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(capitalizedPermission,
                      style: const TextStyle(fontSize: 16)),
                  (isChecked)
                      ? const Icon(
                          Icons.check,
                          color: Colors.blue,
                          size: 25,
                        )
                      : const SizedBox(height: 25),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  void sendPermissionsToBackend(Map<String, Map<String, dynamic>> permissions) {
    // Convert permissions map to JSON-like structure
    final payload = permissions.map((key, value) {
      return MapEntry(
          key,
          value.map(
              (k, v) => MapEntry(k, k == 'admin_module_id' ? v : (v as bool))));
    });
    context.pop(payload);
    // Replace with actual backend call
  }

  setEditData() {
    var editModulePermissions =
        context.read<OrganizationPermissionBloc>().editModulePermissions;

    for (var editPermission in editModulePermissions) {
      String adminModulesName = editPermission.module;
      if (permissionsData.containsKey(adminModulesName)) {
        permissionsData[adminModulesName] = {
          'admin_module_id': editPermission.adminModuleId,
          'read': editPermission.read,
          if (editPermission.write != null) 'write':editPermission.write,
          if (editPermission.edit != null) 'edit':editPermission.edit,
          if (editPermission.delete != null) 'delete':editPermission.delete,
          if (editPermission.import != null) 'import':editPermission.import,
          if (editPermission.export != null) 'export':editPermission.export,
        };
      }
    }


  }
}
