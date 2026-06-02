import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/bloc/organization_plan_and_usage_bloc.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/bloc/organization_plan_and_usage_state.dart';
import 'package:validators/sanitizers.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../bloc/organization_plan_and_usage_event.dart';

class OrganizationUsageDetailScreen extends StatefulWidget {
  static const String name = "OrganizationUsageDetailScreen";

  const OrganizationUsageDetailScreen({super.key});

  @override
  State<OrganizationUsageDetailScreen> createState() =>
      _OrganizationUsageDetailViewScreenState();
}

class _OrganizationUsageDetailViewScreenState
    extends State<OrganizationUsageDetailScreen> {
   num? totalStorage; // Total storage in GB
   num? usedStorage; // Used storage in GB

   List<Map<String, dynamic>> storageCategories = [
    {
      'label': 'Collection',
      'size': 0.0,
      'color': Colors.yellow,
    },
    {
      'label': 'Sites',
      'size': 0.0,
      'color': Colors.green,
    },
    {
      'label': 'Other Data',
      'size': 0.0,
      'color': Colors.orange,
    },
    {
      'label': 'Available Space',
      'size': 0.0,
      'color': Colors.grey[300],
    },
  ];

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    context
        .read<OrganizationPlanAndUsageBloc>()
        .add(OrganizationDataUsageDetailGetDataEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationPlanAndUsageBloc,
        OrganizationPlanAndUsageState>(builder: (context, state) {
      EasyLoading.dismiss();
      if (state is OrganizationPlanAndUsageLoading) {
        EasyLoading.show(status: 'Loading...'.tr());
      } else if (state is OrganizationGetDataUsageSuccess) {

        if (state.response != null) {
          totalStorage=state.response?.data?.totalSize;
          usedStorage=state.response?.data?.usedSize;
          for (int i = 0; i < storageCategories.length; i++) {
            if(storageCategories[i]['label']=="Collection"){
              storageCategories[i]['size'] =state.response?.data?.collectionSize?.toDouble()??0.0;
            }else if(storageCategories[i]['label']=="Sites"){
              storageCategories[i]['size'] =state.response?.data?.sitesSize?.toDouble()??0.0;
            }else if(storageCategories[i]['label']=="Other Data"){
              storageCategories[i]['size'] =state.response?.data?.otherDataSize?.toDouble()??0.0;
            }else if(storageCategories[i]['label']=="Available Space"){
              storageCategories[i]['size'] =state.response?.data?.freeSize?.toDouble()??0.0;
            }
          }
        }
      } else if (state is DeleteOrganizationPlanAndUsageSuccess) {}
      return mainUi(context);
    }, listener: (context, state) {
      if (state is CreateOrganizationPlanAndUsageSuccess) {

        // EasyLoading.dismiss();
      }  else if (state is UpadteOrganizationPlanAndUsageSuccess) {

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
    return SafeArea(
      child: Container(
          color: Theme.of(context).appBarTheme.backgroundColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              customHeader(),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 5, 16, 16),
                          child: Text("usage".tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w600)),
                        ),
                        // Title and usage text
                        Center(
                          child: RichText(
                            text: TextSpan(
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontSize: 16),
                              children: [
                                TextSpan(
                                  text: '${usedStorage} GB ',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                                TextSpan(text: 'out_of'.tr()),
                                TextSpan(
                                  text:
                                      ' ${totalStorage?.toStringAsFixed(0)} GB ',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                                TextSpan(text: 'used'.tr()),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),

                        // Horizontal bar with colors
                        Row(
                          children: storageCategories
                              .map((category) => Expanded(
                                    flex: (category['size'] as double).toInt(),
                                    child: Container(
                                      height: 20,
                                      color: category['color'] as Color,
                                    ),
                                  ))
                              .toList(),
                        ),
                        const SizedBox(height: 16),

                        // Legend
                        Column(
                          children: storageCategories.map((category) {
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 4.0),
                              child: buildLegendItem(
                                color: category['color'] as Color,
                                label: category['label'] as String,
                                size: '${category['size']} GB',
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          )),
    );
  }

  Widget buildLegendItem({
    required Color color,
    required String label,
    required String size,
  }) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          color: color,
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontSize: 14)),
            Text(size,
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontSize: 14, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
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
                child:  Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    Positioned(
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
                        style: TextStyle(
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




  // Helper method for RadioListTile
  Widget buildRadioListTile(
      String title, String groupValue, ValueChanged<String?>? onChanged) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return GestureDetector(
      onTap: () {
        onChanged?.call(title);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 1),
        height: 60,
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
                title,
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(fontSize: 17),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
