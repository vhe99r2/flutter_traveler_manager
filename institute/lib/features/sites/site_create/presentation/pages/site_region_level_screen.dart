import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/region_level/region_level_data_items.dart';
import 'package:tmo_institution/features/sites/site_create/presentation/bloc/site_create_bloc.dart';
import 'package:tmo_institution/features/sites/site_create/presentation/bloc/site_create_state.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/bloc/site_duplicate_bloc.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/bloc/site_duplicate_state.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/pages/site_duplicate_screen_language.dart';
import 'package:tmo_institution/widgets/common_class.dart';
import 'package:tmo_institution/widgets/site_create/site_create_bottom_dot.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../bloc/site_create_event.dart';

class SiteRegionLevelScreen extends StatefulWidget {
  static const String name = "SiteRegionLevelScreen";
  SiteRegionLevelScreen({super.key});

  @override
  _SiteRegionLevelScreenState createState() => _SiteRegionLevelScreenState();
}

class _SiteRegionLevelScreenState extends State<SiteRegionLevelScreen> {
  bool isEditMode = false;
  bool isLoadingMore = false;
  var itemList = [
    "label_location_country".tr(),
    "state_province_region".tr(),
    "ward_district_area".tr(),
    "city_town".tr(),
    "neighborhood_suburb".tr(),
    "colony_borough".tr()
  ];
  final List<RegionLevelDataItems> regionLevelList = <RegionLevelDataItems>[];

  @override
  void initState() {
    super.initState();
   // setEditData();
    context.read<SiteCreateBloc>().add(GetRegionLevelEvent());
  }

  @override
  void dispose() {
    // context.read<SiteCreateViewBloc>().close(); // Dispose of the Bloc here
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SiteCreateBloc, SiteCreateState>(
      builder: (context, state) {
        print("State--->>");
        EasyLoading.dismiss();
        if (state is SiteCreatePopupLoading) {
          // Show a loading indicator
          EasyLoading.show(status: 'Loading...'.tr());
        }else if (state is GetRegionLevelSuccess) {
          if (context.read<SiteCreateBloc>().currentPage == 1) {
            regionLevelList.clear();
          }
          if ((regionLevelList.length + state.regionLevel.items!.length) > 10) {
            isLoadingMore = false;
          }
          regionLevelList.addAll(state.regionLevel.items!);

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
                      customHeader(),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
                        child: Text("region_level".tr(),
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.w600)),
                      ),
                      const SizedBox(height: 15),
                      Expanded(
                        child: ListView.separated(
                          itemCount: regionLevelList.length,
                          itemBuilder: (context, index) {
                            if (index < regionLevelList.length) {
                              return GestureDetector(
                                onTap: () {
                                  context.pop(regionLevelList[index]);
                                  setState(() {});
                                },
                                child: Container(
                                    color: CommonClass.getColorForIndex(
                                        context, index),
                                    padding: const EdgeInsets.fromLTRB(
                                        25, 16, 25, 16),
                                    child: Row(
                                      children: [
                                        Text(
                                          (index + 1).toString(),
                                          style: TextStyle(
                                            fontSize: 15,
                                            color: HexColor.fromHex("#8E8E93"),
                                          ),
                                        ),
                                        const SizedBox(width: 20),
                                        Expanded(
                                          child: Text(
                                            regionLevelList[index].name??"",
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelLarge,
                                          ),
                                        ),
                                        // Check if this item is the selected one
                                        if (context
                                                .read<SiteCreateBloc>()
                                                .regionLevelStr ==
                                            regionLevelList[index].name)
                                          const Icon(
                                            Icons.check, // The tick mark icon
                                            color: Colors
                                                .blue, // You can customize the color of the tick
                                            size: 25,
                                          ),
                                      ],
                                    )),
                              );
                            } else {
                              return const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }
                          },
                          separatorBuilder: (context, index) {
                            return const Divider(
                              height: 2,
                              color: Colors.transparent,
                            );
                          },
                        ),
                      ),
                    ])),
          ),
        );
      },
      listener: (context, state) async {
        if (state is SiteCreateUpdateDataSuccess) {
        } else if (state is SiteCreatePopupFailure) {
          EasyLoading.dismiss();
          print("State--->> ${state.failure.props.first}");
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
            //EasyLoading.showError(state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context, "error_Duplicate_no_internet_available".tr());
          }
        } else if (state is SiteCreatePopupSuccess) {
          EasyLoading.dismiss();
          // Hide the loading indicator and show success Duplicate
          context.pop("Duplicated");
        } else if (state is CreatedSiteDataSuccess) {
        } else if (state is GetSiteCreateLanguagesDetailDataSuccess) {
          EasyLoading.dismiss();
        }
      },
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

  Widget buildDescription(
      String title, TextEditingController controller, double desHeight) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(fontSize: 17),
              ),
              const SizedBox(height: 5),
              SizedBox(
                // color: kLightInputTextBorderColor,
                height: desHeight,
                child: TextFormField(
                  maxLines: 4,
                  maxLength: 125,
                  controller: controller,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontSize: 17),
                  onChanged: (value) {},
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  decoration: InputDecoration(
                      contentPadding: const EdgeInsets.all(15),
                      hintText: 'hint_enter_text'.tr(),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      counterText: ""),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'validation_Duplicate_this_field_cannot_be_empty'
                          .tr();
                    }
                    return null;
                  },
                  onTapOutside: (PointerDownEvent event) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  setEditData() {
    SiteCreateBloc editBloc = context.read<SiteCreateBloc>();
  }
}
