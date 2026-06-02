import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/presentation/pages/licenses_subscription_screen.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/presentation/pages/plan_and_usage_licenses_screen.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/OrganizationPlanAndUsageDataItems.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/bloc/organization_plan_and_usage_bloc.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/bloc/organization_plan_and_usage_state.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/pages/organization_plan_detail_screen.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/pages/organization_usage_detail_screen.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../bloc/organization_plan_and_usage_event.dart';

class OrganizationPlanAndUsageScreen extends StatefulWidget {
  static const String name = "OrganizationPlanAndUsageScreen";

  const OrganizationPlanAndUsageScreen({super.key});

  @override
  State<OrganizationPlanAndUsageScreen> createState() =>
      _OrganizationPlanAndUsageViewScreenState();
}

class _OrganizationPlanAndUsageViewScreenState
    extends State<OrganizationPlanAndUsageScreen> {
  bool isLoadingMore = false;
  final List<OrganizationPlanAndUsageDataItems> organizationPlanAndUsageList =
      <OrganizationPlanAndUsageDataItems>[];
  TextEditingController licencesController = TextEditingController();
  TextEditingController dataUsageController = TextEditingController();
  TextEditingController planController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    getPlanData();
  }

  void getPlanData(){
    context
        .read<OrganizationPlanAndUsageBloc>()
        .add(OrganizationPlanAndUsageGetDataEvent());
  }


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationPlanAndUsageBloc,
        OrganizationPlanAndUsageState>(builder: (context, state) {
      EasyLoading.dismiss();
      if (state is OrganizationPlanAndUsageLoading) {
        if (organizationPlanAndUsageList.isEmpty) {
          EasyLoading.show(status: 'dialog_loading'.tr());
        }
      }
      return mainUi(context);
    }, listener: (context, state) {
      if (state is OrganizationPlanAndUsageSuccess) {
        EasyLoading.dismiss();
        licencesController.text=state.response?.data?.numberOfUsers!=null?"${state.response?.data?.numberOfUsers} Users":"";
        dataUsageController.text=state.response?.data?.totalDataUsed!=null?"${state.response?.data?.totalDataUsed} ${state.response?.data?.unit}":"";
        planController.text = state.response?.data?.plan?.name??  "";
      }  else if (state is DeleteOrganizationPlanAndUsageSuccess) {
        int index = organizationPlanAndUsageList
            .indexWhere((item) => item.id?.toInt() == state.deleteId);
        if (index > -1) {
          organizationPlanAndUsageList.removeAt(index);
        }
      }else if (state is UpadteOrganizationPlanAndUsageSuccess) {
        int? findIndex = organizationPlanAndUsageList
            .indexWhere((obj) => obj.id == state.updateId);
        if (findIndex != -1) {
          organizationPlanAndUsageList[findIndex] = state.updatedData;
        }
      } else if (state is OrganizationPlanAndUsageFail) {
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
          print(" Exception no token");
        }
      }
    });
  }

  Widget mainUi(BuildContext mainContext) {
    return SafeArea(
      child: Container(
          color: Theme.of(context).appBarTheme.backgroundColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              customHeader(),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
                child: Text("org_setting_arr_plan_usage".tr(),
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600)),
              ),
              buildItem("licences".tr(), isEditable: false, licencesController,
                  onTap: () async{
              final result= await context.pushNamed(LicensesSubscriptionScreen.name);
              if(result!=null){
                getPlanData();
              }
              }),
              buildItem(
                  "data_usage".tr(),
                  isEditable: false,
                  dataUsageController, onTap: () {
                mainContext.pushNamed(OrganizationUsageDetailScreen.name);
              }),
              buildItem("plan".tr(), isEditable: false, planController,
                  onTap: () async {
              final result= await mainContext.pushNamed(OrganizationPlanDetailScreen.name);
              if(result!=null){
                apiRefresh();
              }
              })
            ],
          )),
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
      bool rightArrow = true}) {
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
                                  : "${"Select".tr()} $title"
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

  void apiRefresh(){
    context
        .read<OrganizationPlanAndUsageBloc>()
        .add(OrganizationPlanAndUsageGetDataEvent());
  }
}
