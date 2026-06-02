import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/update_city_country_usecase.dart';
import 'package:tmo_institution/features/organization_settings/presentation/bloc/organization_setting_bloc.dart';
import 'package:tmo_institution/features/signup/data/models/primaryUseOfApp/primary_use_of_app_data.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../core/util/validation_password_email.dart';
import '../../../../widgets/input_text_form_field.dart';
import '../../../../widgets/intl_phone_field/countries.dart';
import '../../../../widgets/intl_phone_field/country_picker_dialog.dart';
import '../../../../widgets/intl_phone_field/intl_phone_field.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../signup/data/models/collectionSize/CollectionSizeItems.dart';
import '../../../signup/data/models/companySize/CompanySizeItems.dart';
import '../../../signup/data/models/yourRole/your_role_items.dart';

class OrganizationInformationScreen extends StatefulWidget {
  static const String name = "OrganizationInformationScreen";

  const OrganizationInformationScreen({super.key});

  @override
  State<OrganizationInformationScreen> createState() =>
      _OrganizationInformationScreenState();
}

class _OrganizationInformationScreenState
    extends State<OrganizationInformationScreen> {
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController organizationTypeController =
      TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final List<CompanySizeItems> organizationSize = [];
  final List<CollectionSizeItems> collectionSize = [];
  final List<PrimaryUseOfAppData> yourRole = [];

  PrimaryUseOfAppData? selectedRoleItems;
  CollectionSizeItems? selectedCollectionItems;
  CompanySizeItems? selectedCompanyItems;
  bool isAnyThingUpdate = false;
  String countryAlphaCode = 'US';
  String countryAlphaNumber = "+1";



  @override
  void initState() {
    super.initState();
    context.read<OrganizationSettingsBloc>().add(GetOrganizationDataEvent());
  }

  @override
  void dispose() {
    super.dispose();
    EasyLoading.dismiss();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, Object? result) async {
          if (didPop) {
            return;
          }
          if (isAnyThingUpdate) {
            EditBackPopUp(context, () {
              context.read<BottomNavigationBloc>().isPageCollectionAddEdit =
                  false;
              context.pop();
            });
          } else {
            context.pop();
            context.read<BottomNavigationBloc>().isPageCollectionAddEdit =
                false;
          }
        },
        child:
            BlocConsumer<OrganizationSettingsBloc, OrganizationSettingsState>(
                listener: (context, state) {
                  if (state is GetProfileDataState) {
                    EasyLoading.dismiss();
                    organizationTypeController.text =
                    state.details.organisationDetail!.organizationType!.name!;
                    companyNameController.text =
                    state.details.organisationDetail!.companyName!;
                    cityController.text=state.details.organisationDetail?.city??"";
                    countryController.text=state.details.organisationDetail?.country??"";

                  }else if (state is OrganizationSettingFail) {
            EasyLoading.dismiss();
            print("data-->${state.failure.props.single}");
          }else if(state is UpdateCityCountryDataSuccessState){
                    EasyLoading.dismiss();
                    showSnackBar(context, state.response.message??"");
                  }
        }, builder: (context, state) {
          if (state is OrganizationSettingLoading) {
            return _buildSkeletonView(context);
          }
          else {}

          return Scaffold(
              body: SafeArea(
            child: Column(
              children: [
                customHeader(),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          buildItem(
                              'label_hint_name'.tr(), companyNameController,
                              isEditable: false,
                              isValidationCheck: false,
                              showHintText: false),
                          const SizedBox(
                            height: 10,
                          ),
                          buildItem(
                              'hint_org_type'.tr(), organizationTypeController,
                              isEditable: false,
                              isValidationCheck: false,
                              showHintText: false),
                          const SizedBox(
                            height: 10,
                          ),
                          buildItem(
                              'label_location_city'.tr(), cityController,
                              isEditable: true,
                              isValidationCheck: true,
                              showHintText: false),
                          const SizedBox(
                            height: 10,
                          ),
                          buildItem(
                            'label_location_country'.tr(),
                            countryController,
                            isValidationCheck: false,
                            isEditable: false,
                            onTap: () async {
                            await  showDialog(
                                context: context,
                                useRootNavigator: false,
                                builder: (context) => StatefulBuilder(
                                  builder: (ctx, setState) => CountryPickerDialog(
                                    languageCode: 'US',
                                    searchText: "",
                                    countryList: countries,
                                    selectedCountry: countries.firstWhere(
                                          (country) => country.name.toLowerCase()==countryController.text.toLowerCase(),
                                      orElse: () => countries.first,
                                    ),
                                    onCountryChanged: (Country country) {
                                      _countryDataSet(country);
                                    },
                                    filteredCountries: countries,
                                  ),
                                ),
                              );
                            },
                          ),



                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ));
        }));
  }

  void _countryDataSet(Country country) {
    setState(() {
      countryController.text = country.name;
    });
  }

  Widget _buildSkeletonView(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 10, right: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Skeletonizer(
                        child: Container(
                      height: 30,
                      width: 20,
                      color: Colors.white,
                    )),
                    5.widthBox,
                    Skeletonizer(
                        child: Text(
                      "Back",
                      style: TextStyle(fontSize: 18),
                    )),
                  ],
                ),
                Align(
                  alignment: Alignment.center,
                  child: Skeletonizer(
                      child: Text(
                    "Organization Information",
                    style: TextStyle(fontSize: 22),
                  )),
                ),
              ],
            ),
          ),
          40.heightBox,
          Column(
            children: [
              Center(
                child: Skeletonizer(
                    child: Container(
                  height: 55,
                  width: double.infinity,
                  color: Colors.white,
                )),
              ),
              SizedBox(height: 10,),
              Center(
                child: Skeletonizer(
                    child: Container(
                  height: 55,
                  width: double.infinity,
                  color: Colors.white,
                )),
              ),
            ],
          ),
        ],
      )),
    );
  }

  Widget buildDropDown(String title, Widget value) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return Column(
      children: [
        const SizedBox(height: 2),
        Container(
          color: isLightMode
              ? HexColor.fromHex("#F0F0F0")
              : HexColor.fromHex("#202020"),
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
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
                      fontFamily: "SF Ui Text"),
                ),
              ),
              const SizedBox(width: 16),
              value
            ],
          ),
        ),
      ],
    );
  }

  Widget buildItem(String title, TextEditingController editingController,
      {bool isEditable = true,
      VoidCallback? onTap,
      bool isValidationCheck = true,
      bool showHintText = true}) {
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
                        style: TextStyle(
                          fontSize: 16,
                          color: isLightMode ? Colors.black : Colors.white,
                        ),
                        controller: editingController,
                        maxLength: isEditable ? 75 : 150,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(0.0),
                          isDense: true,
                          fillColor: Colors.transparent,
                          filled: true,
                          hintText: showHintText
                              ? isEditable
                                  ? "label_hint_enter_text_here".tr()
                                  : "label_hint_select".tr(args: [title])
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
                        onChanged: (String? value) {
                          isAnyThingUpdate = true;
                          context
                              .read<BottomNavigationBloc>()
                              .isPageCollectionAddEdit = true;
                        },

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
          Center(
            child: Text("org_setting_arr_org_info".tr()),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton(
                  onPressed: () {
                    context.read<OrganizationSettingsBloc>().add(UpdateCityCountryDataEvent(UpdateCityCountryParams(city: cityController.text.trim().toString(), country: countryController.text.trim().toString())));
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero, // Remove padding
                    minimumSize: const Size(
                        0, 0), // Set the minimum size to match the icon size
                  ),
                  child: Text(
                   "site_crt_btn_text_update".tr(),
                    style: const TextStyle(
                      color: Colors.blue,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  )),
            ),
          ),
        ],
      ),
    );
  }

}
