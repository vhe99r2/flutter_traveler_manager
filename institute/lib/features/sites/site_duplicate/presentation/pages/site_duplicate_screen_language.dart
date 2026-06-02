import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/features/sites/site_create/presentation/pages/site_create_screen.dart';
import 'package:tmo_institution/features/sites/site_duplicate/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_duplicate/data/models/site_message/site_message_detail_response.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/bloc/site_duplicate_bloc.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/bloc/site_duplicate_event.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/bloc/site_duplicate_state.dart';
import 'package:tmo_institution/widgets/common_class.dart';
import 'package:tmo_institution/widgets/site_create/site_create_bottom_dot.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../data/models/create_duplicate_site_data.dart';
import '../../data/models/language/language_data_items.dart';

class SiteDuplicateLanguageViewScreen extends StatefulWidget {
  static const String name = "SiteDuplicateLanguageViewScreen";

  const SiteDuplicateLanguageViewScreen({super.key});

  @override
  _SiteDuplicateLanguageViewScreenState createState() =>
      _SiteDuplicateLanguageViewScreenState();
}

class _SiteDuplicateLanguageViewScreenState
    extends State<SiteDuplicateLanguageViewScreen> {
  bool isEditMode = false;
  List<LanguageDataItems> itemList = [];

  @override
  void initState() {
    super.initState();
    context
        .read<SiteDuplicateBloc>()
        .add(GetSiteDuplicateLanguagesDetailEvent());
    setEditData();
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
                        child: Text("language".tr(),
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.w600)),
                      ),
                      const SizedBox(height: 15),
                      Expanded(
                        child: ListView.separated(
                          itemCount: itemList.length,
                          itemBuilder: (context, index) {
                            if (index < itemList.length) {
                              return GestureDetector(
                                onTap: () {
                                  context
                                      .read<SiteDuplicateBloc>()
                                      .selectedItem = itemList[index].id.toString();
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
                                            itemList[index].name??"",
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelLarge,
                                          ),
                                        ),
                                        // Check if this item is the selected one
                                        if (context
                                                    .read<SiteDuplicateBloc>()
                                                    .selectedItem ==
                                                itemList[index].id .toString()&&
                                            (itemList[index] != ""))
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
                      SiteBottomDot(
                        currentIndex: 2,
                        totalCount: 3,
                        onBack: () {
                          context.pop();
                        },
                        onNext: () async {
                          if ((context.read<SiteDuplicateBloc>().selectedItem ??
                                  "") ==
                              "") {
                            showSnackBar(
                                context, "please_select_any_option".tr());
                            return;
                          }
                          context.read<SiteDuplicateBloc>().otherData.removeWhere(
                                  (element) => element.containsKey("language"));
                          context.read<SiteDuplicateBloc>().otherData.add({
                            "language": context
                                    .read<SiteDuplicateBloc>()
                                    .selectedItem ??
                                ""
                          });

                          List<Map<String, String>> otherData=context.read<SiteDuplicateBloc>().otherData;
                          int? siteId = int.parse(otherData.firstWhere((element) => element["siteId"] != null)["siteId"]!) ;
                          String? contentType = otherData.firstWhere((element) => element["StandardOrQuick"] != null)["StandardOrQuick"] ;
                          String? adultsOrChild = otherData.firstWhere((element) => element["AdultsOrChildren"] != null)["AdultsOrChildren"];
                          print("contentType----> $contentType");
                          if(contentType!=null&&contentType=="Standard"){
                            contentType="standard";
                          }else{
                            contentType="shortened";
                          }
                          String language = context.read<SiteDuplicateBloc>().selectedItem ?? "";
                          context.read<SiteDuplicateBloc>().add(CreateSiteEvent(CreateDuplicateSiteParams(siteId: siteId,isChildSite: adultsOrChild=="Children"?true:false,contentType: contentType,language: int.tryParse(language))));
                        },
                        nextTitle: "done".tr(),
                      ),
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
          showPopupUpdateContant(state.createdSiteDataItems?.data?.id.toString() ?? "", state.createdSiteDataItems!.data!);
          // context.pushNamed(SiteCreateViewScreen.name,
          //    queryParameters:  {"siteId": state.createdSiteDataItems?.data?.id.toString()}, // Pass the siteId as a query parameter
          //     extra:state.createdSiteDataItems?.data);
        } else if (state is GetSiteCreateLanguagesDetailDataSuccess) {
          itemList = state.languageDatas;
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
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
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
    SiteDuplicateBloc editBloc = context.read<SiteDuplicateBloc>();
  }




  showPopupUpdateContant(String siteid, CreateDuplicateSiteData data){
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('dialog_duplicate_site_create'.tr()),
        content: Text('dialog_review_site_description'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
              child: Text('text_ok'.tr()),
              onPressed: (){
                Navigator.of(context).pop();
                navigateToNextScreen(siteid, data);
              })
        ]
      ),
    );
  }

  void  navigateToNextScreen(String siteid, CreateDuplicateSiteData data){
    context.pushNamed(SiteCreateViewScreen.name,
        queryParameters:  {"siteId": siteid}, // Pass the siteId as a query parameter
        extra:data);
  }

}
