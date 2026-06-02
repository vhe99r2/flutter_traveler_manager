import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/models/licenses_subscription_list/license_subscription_data_items.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/get_licenses_subscription_list_usecase.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/extension/color_code_extension.dart';
import '../../../../../core/extension/number_extension.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../../widgets/data_unavialble_widget.dart';
import '../bloc/plan_and_usage_licenses_bloc.dart';


class LicensesSubscriptionScreen extends StatefulWidget {
  static const String name = "LicensesSubscriptionScreen";
  const LicensesSubscriptionScreen({super.key});

  @override
  State<LicensesSubscriptionScreen> createState() => _LicensesSubscriptionScreenState();
}

class _LicensesSubscriptionScreenState extends State<LicensesSubscriptionScreen> {
  String? selectedProductid;
  String? activePlanId;
  int? numberOfUser;
  bool? isActive;
  String? endDate;
  List<LicenseSubscriptionDataItems> list=[];
  bool isChangePlan=false;

  
  @override
  void initState() {
    super.initState();
    getSubscriptionPlan();
    
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('MMM dd, yyyy hh:mm:ss a').format(date);
    } catch (e) {
      return dateString;
    }
  }

  void getSubscriptionPlan(){
    context
        .read<PlanAndUsageLicensesBloc>()
        .add(GetLicensesSubscriptionListEvent(GetLicensesSubscriptionListParams(limit: "100",page: "1")));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PlanAndUsageLicensesBloc, PlanAndUsageLicensesState>(
        builder: (context, state) {
          EasyLoading.dismiss();
          if (state is PlanAndUsageLicensesLoading) {
              EasyLoading.show(status: 'Loading...'.tr());
          }

          return SafeArea(
      child: Container(
        color: Theme.of(context).appBarTheme.backgroundColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _customHeader(context),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
              child: Text(
                "Licenses".tr(),
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.10,
            ),
            list.isEmpty? const Expanded(
              child:
                DataUnavialbleWidget(),

            ) : Padding(
              padding: const EdgeInsets.fromLTRB(30, 0, 30, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Included with Plan".tr(),
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "$numberOfUser ${"User".tr()}",
                    style: TextStyle(
                      fontSize: 15,
                      color: HexColor.fromHex("#8E8E93"),
                    ),
                  ),
                  if (activePlanId != null&&activePlanId!.isNotEmpty) ...[
                    15.heightBox,

                    Row(
                      children: [
                        if (isActive == true)
                          Text(
                            "${"Valid till".tr()} - ${_formatDate(endDate ?? "")}",
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontSize: 16),
                          )
                        else
                          Text(
                            "${"Expired".tr()} - ${_formatDate(endDate ?? "")}",
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontSize: 16, color: Colors.red),
                          ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 24),
                  Text(
                    "Additional User License".tr(),
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  CustomDropdown<LicenseSubscriptionDataItems>(
                    title: "Select users",
                    selectedValue: selectedProductid,
                    items: list,
                    onSelected: (value) {
                      final selectedItem = list.firstWhere((item) => item.productId == value);
                      final isSameActivePlan =
                          activePlanId != null &&
                              selectedItem.productId == activePlanId;
                      final isAlreadyActive = isActive == true;
                      if (!(isSameActivePlan && isAlreadyActive)) {
                        showConfirmationDialog(selectedItem);
                      }

                    },
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
        },listener: (context, state) {
            if(state is GetLicensesSubscriptionListSuccess){
              list.addAll(state.response.data?.items??[]);
              activePlanId=state.response.data?.activePlaneId??"";
              numberOfUser=state.response.data?.userCount??0;
              if(activePlanId!.isNotEmpty && selectedProductid==null) {
                setState(() {
                  selectedProductid = activePlanId;
                  isActive = state.response.data?.isActive;
                  endDate = state.response.data?.endDate;
                });
              }
            }else if(state is GetLicensesPaymentIntentSuccess){
              callPaymentSubscriptionSdk(state.response.data!.productId!);
            }else if(state is LicensesVerifyPaymentStatusSuccessState){
              showPaymentSuccessDialog();
            }else if(state is LicensesIapError){
              if(state.message.isNotEmpty){
                showSnackBar(context, state.message);
              }
            }else if(state is PlanAndUsageLicensesFail){
              try {
                if (state.failure is ExceptionFailure) {
                  showSnackBar(context, state.failure.props.first.toString());
  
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
              isChangePlan=true;
              Navigator.of(context).pop();
              getSubscriptionPlan();
            },
          ),
        ],
      ),
    );
  }

  void showConfirmationDialog(LicenseSubscriptionDataItems item) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('confirm_subscription'.tr()),
        content: Text('${'are_you_sure_you_want_to_subscribe_to'.tr()} ${item.referenceName} ${'for'.tr()} ${item.price}?'),
        actions: <Widget>[
          CupertinoDialogAction(
            isDestructiveAction: true,
            child: Text('cancel'.tr(),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontSize: 16,
                color: Colors.red,
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          CupertinoDialogAction(
            child: Text('dialog_btn_confirm'.tr(),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontSize: 16,
                color: Colors.blue,
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
              callPaymentSubscriptionSdk(item.productId!);
              setState(() => selectedProductid = item.productId);
            },
          ),
        ],
      ),
    );
  }
  Widget _customHeader(BuildContext context) {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          SizedBox(
            child: TextButton(
              onPressed: () {
                if(isChangePlan){
                  context.pop(numberOfUser);
                }else{
                  context.pop();
                }

              },
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  Positioned(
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
                      'org_setting_arr_plan_usage'.tr(),
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildItem(
      BuildContext context, {
        required String title,
        VoidCallback? onTap,
      }) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return Column(
      children: [
        const SizedBox(height: 2),
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            color: isLightMode
                ? HexColor.fromHex("#F0F0F0")
                : HexColor.fromHex("#202020"),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: HexColor.fromHex("#8E8E93"),
                    fontSize: 16,
                    fontFamily: "SF Ui Text",
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down,
                  size: 22,
                  color: Theme.of(context).iconTheme.color,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void callPaymentSubscriptionSdk(String subscriptionId){
    Set<String> prod = {subscriptionId};
    print("product--->${prod.first}");
    context.read<PlanAndUsageLicensesBloc>().add(LicensesLoadSubscriptions(prod));
  }

  void subscriptionPlan(String planId){
    context.read<PlanAndUsageLicensesBloc>().add(GetLicensesPaymentIntentEvent(planId));
  }
}



class CustomDropdown<T> extends StatefulWidget {
  final String title;
  final String? selectedValue;
  final List<LicenseSubscriptionDataItems> items;
  final ValueChanged<String> onSelected;

  const CustomDropdown({
    super.key,
    required this.title,
    required this.items,
    required this.onSelected,
    this.selectedValue,
  });

  @override
  State<CustomDropdown<T>> createState() => _CustomDropdownState<T>();
}

class _CustomDropdownState<T> extends State<CustomDropdown<T>> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  double _lastScrollOffset = 0.0;
  ScrollController? _scrollController;

  void _toggleDropdown() {
    _overlayEntry == null ? _showDropdown() : _hideDropdown();
  }

  void _showDropdown() {
    _scrollController = ScrollController(initialScrollOffset: _lastScrollOffset);
    _scrollController?.addListener(() {
      _lastScrollOffset = _scrollController?.offset ?? 0.0;
    });
    _overlayEntry = _createOverlay();
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _hideDropdown() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    _scrollController?.dispose();
    _scrollController = null;
  }

  OverlayEntry _createOverlay() {
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;

    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return OverlayEntry(
      builder: (_) => Positioned(
        width: size.width,
        child: CompositedTransformFollower(
          link: _layerLink,
          offset: Offset(0, size.height + 4),
          showWhenUnlinked: false,
          child: Material(
            color: Colors.transparent,
            child: Container(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.45,
              ),
              decoration: BoxDecoration(
                color: isLightMode
                    ? HexColor.fromHex("#F0F0F0")
                    : HexColor.fromHex("#202020"),
                border: Border.all(color: Colors.grey.shade400),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ListView.separated(
                controller: _scrollController,
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: widget.items.length,
                separatorBuilder: (_, __) =>
                    Divider(height: 1, color: Colors.grey.shade300),
                itemBuilder: (context, index) {
                  final item = widget.items[index];
                  final isSelected = item.productId?.toLowerCase() == widget.selectedValue?.toLowerCase();

                  return InkWell(
                    onTap: () {
                      widget.onSelected(item.productId!);
                      _hideDropdown();
                    },
                    child: Container(
                      height: 55,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: 70,
                            child: Text(
                              "${item.referenceName} ",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                color: isSelected
                                    ? (isLightMode ? Colors.black : Colors.white)
                                    : HexColor.fromHex("#8E8E93"),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 20,
                            child: Text("",
                                style: TextStyle(
                                  fontSize: 15,
                                  color:
                                  isLightMode ? Colors.black : Colors.white,
                                )),
                          ),
                          Expanded(
                            child: Text(
                             item.price!,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                color: isSelected
                                    ? (isLightMode ? Colors.black : Colors.white)
                                    : HexColor.fromHex("#8E8E93"),
                              ),
                            ),
                          ),
                          if (isSelected)
                            Icon(Icons.check, color: Colors.blue, size: 20),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _hideDropdown();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    final theme = Theme.of(context);

    final selectedItem = widget.items
        .where((e) => e.productId == widget.selectedValue)
        .cast<LicenseSubscriptionDataItems?>()
        .firstOrNull;

    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: _toggleDropdown,
        behavior: HitTestBehavior.opaque,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          color: isLightMode
              ? HexColor.fromHex("#F0F0F0")
              : HexColor.fromHex("#202020"),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                selectedItem == null
                    ? widget.title
                    : "${selectedItem.referenceName} ",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: selectedItem != null ? FontWeight.bold : FontWeight.normal,
                  color: selectedItem != null
                      ? (isLightMode ? Colors.black : Colors.white)
                      : HexColor.fromHex("#8E8E93"),
                ),
              ),
              Icon(Icons.keyboard_arrow_down, color: theme.iconTheme.color),
            ],
          ),
        ),
      ),
    );
  }





}

