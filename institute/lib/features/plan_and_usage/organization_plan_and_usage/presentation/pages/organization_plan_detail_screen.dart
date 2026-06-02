import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/models/OrganizationPlanAndUsageDetailResponse.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/bloc/organization_plan_and_usage_bloc.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/bloc/organization_plan_and_usage_event.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/bloc/organization_plan_and_usage_state.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../data/models/organization_plan_and_usage_detail_data.dart';

class OrganizationPlanDetailScreen extends StatefulWidget {
  static const String name = "OrganizationPlanDetailScreen";

  const OrganizationPlanDetailScreen({super.key});

  @override
  State<OrganizationPlanDetailScreen> createState() =>
      _OrganizationPlanDetailViewScreenState();
}

class _OrganizationPlanDetailViewScreenState
    extends State<OrganizationPlanDetailScreen> {
  bool isLoadingMore = false;
  bool isChangePlan = false;
  bool isActive=false;
  bool isRestore=false;
  bool isPreview=true;
  String groupValue = '';
  String currentPlan='';
  TextEditingController licencesController = TextEditingController();
  TextEditingController dataUsageController = TextEditingController();
  TextEditingController planController = TextEditingController();
  List<OrganizationPlanAndUsageDetailData>? organizationPlanAndUsageDetails =
      [];

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context
        .read<OrganizationPlanAndUsageBloc>()
        .add(OrganizationPlanAndUsageDetailGetDataEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationPlanAndUsageBloc,
        OrganizationPlanAndUsageState>(builder: (context, state) {
      EasyLoading.dismiss();
      if (state is OrganizationPlanAndUsageLoading) {
        EasyLoading.show(status: 'dialog_loading'.tr());
      } else if (state is OrganizationPlanAndUsageSuccess) {

      } else if (state is DeleteOrganizationPlanAndUsageSuccess) {}
      return mainUi(context);
    }, listener: (context, state) {
      if (state is CreateOrganizationPlanAndUsageSuccess) {
      } else if(state is SubscriptionPlanPurchaseSuccess){
        isRestore=false;
        callPaymentSubscriptionSdk(state.response.data!.productId!);
      }else if(state is VerifyPaymentStatusSuccessState){
        isChangePlan=false;
        isActive=true;
        if(!isRestore)
        showPaymentSuccessDialog();
        isRestore=false;
      } else if(state is IapPurchased){
        isRestore=false;
        print("purchase data---->");
      } else if (state is OrganizationPlanAndUsageDetailSuccess) {
        organizationPlanAndUsageDetails = state.response;

        if (organizationPlanAndUsageDetails?.isNotEmpty ?? false) {
          isChangePlan = false;

          // 1. Try to find an explicitly active plan
          OrganizationPlanAndUsageDetailData? activePlan;
          for (var plan in organizationPlanAndUsageDetails!) {
            if (plan.isActive == true) {
              activePlan = plan;
              break;
            }
          }

          if (activePlan != null) {
            currentPlan = activePlan.name ?? "";
            groupValue = currentPlan;
            isActive = true;
          } else {
            // 2. Try to find the latest plan with payments (even if expired)
            OrganizationPlanAndUsageDetailData? paidPlan;
            for (var plan in organizationPlanAndUsageDetails!) {
              if (plan.organizationPlanPayments?.isNotEmpty ?? false) {
                paidPlan = plan; // Keep updating to get the last one
              }
            }

            if (paidPlan != null) {
              currentPlan = paidPlan.name ?? "";
              groupValue = currentPlan;
              isActive = false;
            } else {
              // 3. Fallback: try to find "Preview" or use the last one
              OrganizationPlanAndUsageDetailData? previewPlan;
              for (var plan in organizationPlanAndUsageDetails!) {
                if (plan.name == "Preview") {
                  previewPlan = plan;
                  break;
                }
              }

              var fallbackPlan = previewPlan ?? organizationPlanAndUsageDetails!.last;
              currentPlan = fallbackPlan.name ?? "";
              groupValue = currentPlan;
              isActive = (currentPlan == "Preview");
            }
          }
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

  Widget mainUi(BuildContext context) {
    final plans = organizationPlanAndUsageDetails ?? [];

    return SafeArea(
      child: Container(
          color: Theme.of(context).appBarTheme.backgroundColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              customHeader(),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
                        child: Text("plan".tr(),
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.w600)),
                      ),
                      /// Plans List
                      ...plans.map((item) => _buildRadioListTile(
                        item.name ?? "",
                        item.isActive??false,
                        groupValue,
                            (value) => _onPlanSelected(value),
                      )),
                      detailView(),
                     Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                           TextButton(
                        onPressed: () {
                        //  context.pop();
                           changePlanPopUp((){
                             print(" change --- subscription----->>>$groupValue");
                             for (var item in organizationPlanAndUsageDetails!){
                               if(item.name==groupValue){
                                 print("subscription----->>>");
                                 subscriptionPlan(item.id.toString());
                                 break;
                               }
                             }
                           });


                        },
                          child: Text(
                           _getButtonText(),
                        style: const TextStyle(
                          color: Colors.blue,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ))],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          )),
    );
  }

  void _onPlanSelected(String? value) {
    if (value == null) return;

    setState(() {
      final selectedPlan = organizationPlanAndUsageDetails
          ?.firstWhere((e) => e.name == value);

      final isPreviewPlan = value == "Preview";

      if (value == currentPlan) {
        isChangePlan = false;
        isActive = selectedPlan?.isActive ?? false;
      } else if (isPreviewPlan) {
        isActive = true;
        isChangePlan = false;
      } else {
        isChangePlan = true;
        isActive = false;
      }

      groupValue = value;
    });
  }
  String _getButtonText() {
    if (isChangePlan) return 'txt_change_plan'.tr();
    if (isActive) return "";
    return "Subscribe Now".tr();
  }


  detailView() {
    OrganizationPlanAndUsageDetailData? planAndUsageDetail =
        (organizationPlanAndUsageDetails?.isEmpty ?? true)
            ? null
            : organizationPlanAndUsageDetails?.firstWhere(
                (element) => groupValue.contains(element.name??""),
              );
     bool checkPlanActive=planAndUsageDetail?.isActive==true??false;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Plan Details Section

          if(planAndUsageDetail?.organizationPlanPayments!= null&&planAndUsageDetail?.organizationPlanPayments!.length==1)
          Row(children: [
            if(checkPlanActive)
            Text("${"Valid till".tr()}- ${_formatDate(planAndUsageDetail?.organizationPlanPayments!.first.endDate??"")}",
              style:  Theme.of(context)
                  .textTheme
                  .titleMedium?.copyWith(fontSize: 16),
            )
            else
            Text("${"Expired".tr()}- ${_formatDate(planAndUsageDetail?.organizationPlanPayments!.first.endDate??"")}",
              style:  Theme.of(context)
                  .textTheme
                  .titleMedium?.copyWith(fontSize: 16,color: Colors.red),
            )
          ],),
          5.heightBox,
          Text(
            'plan_details'.tr(),
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            planAndUsageDetail?.planDetails?.trim() ?? "",
            style: Theme.of(context)
                .textTheme
                .labelSmall
                ?.copyWith(fontSize: 15, color: HexColor.fromHex("#8E8E93")),
          ),

          const SizedBox(height: 16),

          // Monthly Features Section
          Text(
            'monthly_features'.tr(),
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            planAndUsageDetail?.monthlyFeatures ?? "",
            style: Theme.of(context)
                .textTheme
                .labelSmall
                ?.copyWith(fontSize: 15, color: HexColor.fromHex("#8E8E93")),
          ),
        ],
      ),
    );
  }

  void showPaymentSuccessDialog() {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('payment_successful'.tr()),
        content: Text('your_transaction_was_completed_successfully'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('OK'.tr(),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontSize: 16,
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
              context.pop(true);
            },
          ),
        ],
      ),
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

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('MMM dd, yyyy hh:mm:ss a').format(date);
    } catch (e) {
      return dateString;
    }
  }

  // Helper method for RadioListTile
  Widget _buildRadioListTile(
      String title,
      bool isActive,
      String groupValue, ValueChanged<String?>? onChanged) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return GestureDetector(
      onTap: () {
        onChanged?.call(title);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 1),
        height: 50,
        color: isLightMode
            ? HexColor.fromHex("#F0F0F0")
            : HexColor.fromHex("#202020"),
        child: Row(
          children: [
            const SizedBox(width: 20),
            Radio<String>(
              visualDensity: const VisualDensity(
                  horizontal: VisualDensity.minimumDensity,
                  vertical: VisualDensity.minimumDensity),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              value: title,
              groupValue: groupValue,
              onChanged: onChanged,
              activeColor: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(fontSize: 16)
                  .color, // Allow changing directly
            ),
            const SizedBox(width: 30),
            Expanded(
              child: Text(
                "$title ${title==currentPlan?"(current plan)":""}",
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontSize: 16, fontWeight: FontWeight.w300),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void callPaymentSubscriptionSdk(String subscriptionId){

    Set<String> prod = {subscriptionId};
    print("product--->${prod.first}");
    context.read<OrganizationPlanAndUsageBloc>().add(LoadSubscriptions(prod));
  }

  void subscriptionPlan(String planId){
    context.read<OrganizationPlanAndUsageBloc>().add(SubcriptionPlanPurchaseEvent(planId));
  }

  changePlanPopUp(VoidCallback onDelete) {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('Confirm Plan Change'),
        content: Text('You’re switching from ${currentPlan} to ${groupValue}. This change will be reflected in your upcoming billing cycle.'),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            onPressed: () {
              Navigator.of(context).pop();
              onDelete(); // Trigger the callback when the "Delete" button is pressed
            },
            child: Text('dialog_btn_confirm'.tr()),
          ),
        ],
      ),
    );
  }
}
