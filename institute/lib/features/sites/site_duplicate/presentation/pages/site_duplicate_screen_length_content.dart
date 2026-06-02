import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/bloc/site_duplicate_bloc.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/bloc/site_duplicate_state.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/pages/site_duplicate_screen_language.dart';
import 'package:tmo_institution/widgets/common_class.dart';
import 'package:tmo_institution/widgets/site_create/site_create_bottom_dot.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';

class SiteDuplicateLengthContentViewScreen extends StatefulWidget {
  static const String name = "SiteDuplicateLengthContentViewScreen";

  const SiteDuplicateLengthContentViewScreen({super.key});

  @override
  _SiteDuplicateLengthContentViewScreenState createState() => _SiteDuplicateLengthContentViewScreenState();
}

class _SiteDuplicateLengthContentViewScreenState extends State<SiteDuplicateLengthContentViewScreen> {
  // bool isEditMode = false;
  // var itemList = ["standard".tr(), "quick".tr()];
  bool isEditMode = false;
  late List<String> itemList;
  late String contentType;
  late bool isChildSite;

  @override
  void initState() {
    super.initState();
    _initializeData();
    setEditData();
  }
  void _initializeData() {
    // Get the extra data passed from the previous screen
    final extraData = context.read<SiteDuplicateBloc>().otherData;

    // Find the contentType value from the extra data
    final contentTypeEntry = extraData.firstWhere(
          (element) => element.containsKey("content_type"),
      orElse: () => {},
    );

    // Find the isChildSite value from the extra data
    final isChildSiteEntry = extraData.firstWhere(
          (element) => element.containsKey("isChildSite"),
      orElse: () => {},
    );
    final prevSelectedEntry = extraData.firstWhere(
          (element) => element.containsKey("AdultsOrChildren"),
      orElse: () => {},
    );
    print("EXtra data $extraData");
    print("previous selected ${prevSelectedEntry}");
    contentType = contentTypeEntry["content_type"] ?? "";
    isChildSite = isChildSiteEntry["isChildSite"]?.toLowerCase() == "true";
    final prevSelected = prevSelectedEntry["AdultsOrChildren"] ?? "";
    print("is previous selecyted ${prevSelected}");
    // Set the itemList based on contentType and isChildSite values
    if (isChildSite) {
      // If it's a child site, show only the current content type
      if (contentType.toLowerCase() == "quick") {
        itemList = ["quick".tr()];
      } else {
        itemList = ["standard".tr()];
      }
    }
    // else {
    //   // If it's not a child site
    //   if (contentType.toLowerCase() == "quick") {
    //     itemList = ["quick".tr()]; // Show only Quick
    //   } else {
    //     itemList = ["standard".tr(), "quick".tr()]; // Show both options
    //   }
    else {
      // If it's not a child site
      if (contentType.toLowerCase() == "quick") {
        itemList = ["quick".tr()];
      } else {
        // ✅ Special case: contentType = standard, isChildSite = false, prevSelected = Children
        if (prevSelected.toLowerCase() == "children") {
          itemList = ["standard".tr()]; // Do NOT show quick option
        } else {
          itemList = ["standard".tr(), "quick".tr()];
        }
      }
    }
  }
  @override
  void dispose() {
    // context.read<SiteDuplicateViewBloc>().close(); // Dispose of the Bloc here
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SiteDuplicateBloc, SiteDuplicateState>(
      builder: (context, state) {
        print("State--->>");
        EasyLoading.dismiss();
        if (state is SiteDuplicatePopupLoading) {
          // Show a loading indicator
          EasyLoading.show(status: 'Loading...'.tr());
        }
        return Scaffold(
          body: SafeArea(
            child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).appBarTheme.backgroundColor,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      customHeader(),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 5, 16, 16),
                        child: Text("site_length_of_content".tr(),
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                      ),
                      const SizedBox(height: 15),
                      Expanded(
                        child: ListView.separated(
                          itemCount: itemList.length,
                          itemBuilder: (context, index) {
                            if (index < itemList.length) {
                              return GestureDetector(
                                onTap: () {
                                  context.read<SiteDuplicateBloc>().selectedItem = itemList[index];
                                  setState(() {});
                                },
                                child: Container(
                                    color: CommonClass.getColorForIndex(context, index),
                                    padding: const EdgeInsets.fromLTRB(25, 16, 25, 16),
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
                                            itemList[index],
                                            style: Theme.of(context).textTheme.labelLarge,
                                          ),
                                        ),
                                        // Check if this item is the selected one
                                        if (context.read<SiteDuplicateBloc>().selectedItem == itemList[index] && (itemList[index] != ""))
                                          const Icon(
                                            Icons.check, // The tick mark icon
                                            color: Colors.blue, // You can customize the color of the tick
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
                      SiteBottomDot(
                          currentIndex: 1,
                          totalCount: 3,
                          onBack: () {
                            context.pop();
                          },
                          onNext: () async {
                            if ((context.read<SiteDuplicateBloc>().selectedItem ?? "") == "") {
                              showSnackBar(context, "please_select_any_option".tr());
                              return;
                            }

                              context.read<SiteDuplicateBloc>().otherData.removeWhere(
                                  (element) => element.containsKey("StandardOrQuick"));

                            context.read<SiteDuplicateBloc>().otherData.add({
                              "StandardOrQuick": context.read<SiteDuplicateBloc>().selectedItem ?? ""
                            });
                            var callBackData = await context.pushNamed(
                                SiteDuplicateLanguageViewScreen.name,
                                extra: context.read<SiteDuplicateBloc>().otherData);
                          }),
                    ])),
          ),
        );
      },
      listener: (context, state) async {
        if (state is SiteDuplicateUpdateDataSuccess) {
        } else if (state is SiteDuplicatePopupFailure) {
          EasyLoading.dismiss();
          print("State--->> ${state.failure.props.first}");
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
            //EasyLoading.showError(state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context, "error_Duplicate_no_internet_available".tr());
          }
        } else if (state is SiteDuplicatePopupSuccess) {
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
          Center(
            child: Text("${"new_site_version".tr()} ",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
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
                style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 17),
              ),
              const SizedBox(height: 5),
              SizedBox(
                // color: kLightInputTextBorderColor,
                height: desHeight,
                child: TextFormField(
                  maxLines: 4,
                  maxLength: 125,
                  controller: controller,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 17),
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
                      return 'validation_Duplicate_this_field_cannot_be_empty'.tr();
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
    SiteDuplicateBloc editBloc = context.read<SiteDuplicateBloc>();

    if (itemList.length == 1) {
      editBloc.selectedItem = itemList[0];
    } else if (contentType.toLowerCase() == "quick") {
      editBloc.selectedItem = "quick".tr();
    } else {
      editBloc.selectedItem = "standard".tr();
    }
  }
}
