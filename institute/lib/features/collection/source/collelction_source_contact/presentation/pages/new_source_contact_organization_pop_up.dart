import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/SourceContactDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/create_source_contact_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/presentation/bloc/source_contact_bloc.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/presentation/bloc/source_contact_event.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/presentation/bloc/source_contact_state.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/SourceContactEntityDataItems.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/presentation/bloc/source_contact_entity_bloc.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/presentation/pages/source_contact_entity_screen.dart';
import 'package:tmo_institution/widgets/collection/collection_common_builditem.dart';
import 'package:tmo_institution/widgets/intl_phone_field/countries.dart';
import 'package:tmo_institution/widgets/intl_phone_field/country_picker_dialog.dart';
import 'package:world_zipcode_validator/world_zipcode_validator.dart';

import '../../../../../../core/error/failures.dart';
import '../../../../../../core/util/show_snackbar.dart';

class NewSourcContactViewPopUp extends StatefulWidget {
  const NewSourcContactViewPopUp({super.key, this.editObj});
  final SourceContactDataItems? editObj;
  @override
  State<NewSourcContactViewPopUp> createState() => _NewLocationViewPopUpState();
}

class _NewLocationViewPopUpState extends State<NewSourcContactViewPopUp> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController typeController = TextEditingController();
  TextEditingController address1Controller = TextEditingController();
  TextEditingController address2Controller = TextEditingController();
  TextEditingController address3Controller = TextEditingController();
  TextEditingController townController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController provinceController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController postcodeController = TextEditingController();
  TextEditingController contactController = TextEditingController();

  String countryAlphaCode = 'us';
  String countryAlphaNumber = "";
  int contactMinLength = 2;
  int contactMaxLength = 15;
// FocusNode for the Name TextFormField
  final FocusNode _nameFocusNode = FocusNode();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.editObj != null) {
      setEditData();
    }
    // Request focus on the name text field when the popup opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _nameFocusNode.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SourceContactBloc, SourceContactState>(
        builder: (context, state) {
      if (state is SourceContactListLoading) {
        EasyLoading.show(status: 'Loading...'.tr());
      }
      return mainUi();
    }, listener: (context, state) {
      if (state is UpdateSourceContactSuccess) {
        EasyLoading.dismiss();
        context.pop();
        showSnackBar(
            context,
            "msg_update_source_owner_contact"
                .tr(args: [context.read<SourceContactBloc>().title]));

      } else  if (state is CreateSourceContactSuccess) {
        EasyLoading.dismiss();
        context.pop(state.response.data);
        showSnackBar(context, "message_condition_create_success".tr());
      }

      else if (state is SourceContactFail) {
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

  DraggableScrollableSheet mainUi() {
    return DraggableScrollableSheet(
        initialChildSize: 0.9, // Initial size when sheet is opened
        minChildSize: 0.25, // Minimum size when the sheet is draggable
        maxChildSize: 0.9, // Maximum size the sheet can expand to
        builder: (BuildContext context, ScrollController scrollController) {
          return Form(
              key: _formKey,
              child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).appBarTheme.backgroundColor,
                    borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12)), // Rounded corners at the top
                  ),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        customHeader(),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                          child: Text(
                              (widget.editObj == null)
                                  ? "new_contact".tr()
                                  : "edit_contact".tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w600)),
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            controller: scrollController,
                            child: Column(
                              children: [
                                CollectionCommonBuiltem(
                                    'hint_first_name'.tr(), firstNameController,
                                    focusNode: _nameFocusNode),
                                CollectionCommonBuiltem(
                                    'hint_last_name'.tr(), lastNameController),
                                // CollectionCommonBuiltem('Type', typeController),
                                buildItem(
                                  "lable_contact_type".tr(),
                                  typeController,
                                  isEditable: false,
                                  onTap: () async {
                                    var data = await context.pushNamed(
                                        SourceContactEntityScreen.name,
                                        extra: [typeController.text, true]);
                                    if (data != null) {
                                      // context.read<SourceBloc>().selectedEntityItem =
                                      //     SourceEntityDataItems.fromJson(data);
                                      typeController.text =
                                          (data as String) ?? "";

                                      // context.read<SourceBloc>().selectedContactItem = null;
                                      // _personController.text = "";
                                    }
                                  },
                                ),
                                CollectionCommonBuiltem(
                                    'lable_contact_address_one'.tr(),
                                    address1Controller),
                                CollectionCommonBuiltem(
                                    'address_two_optional'.tr(),
                                    address2Controller,isOptional: true,),
                                CollectionCommonBuiltem(
                                    'address_three_optional'.tr(),
                                    address3Controller,isOptional: true),
                                // CollectionCommonBuiltem(
                                //     'label_add_entity_town'.tr(),
                                //     townController),
                                CollectionCommonBuiltem(
                                    '${'label_add_entity_town'.tr()} / ${'label_location_city'.tr()} / ${'label_locality'.tr()}',
                                    cityController),
                                CollectionCommonBuiltem(
                                  'label_location_country'.tr(),
                                  countryController,
                                  isEditable: false,
                                  onTap: () async {
                                    await showDialog(
                                      context: context,
                                      useRootNavigator: false,
                                      builder: (context) => StatefulBuilder(
                                          builder: (ctx, setState) =>
                                              CountryPickerDialog(
                                                  languageCode: 'US',
                                                  searchText: "",
                                                  countryList: countries,
                                                  selectedCountry: countries.firstWhere(
                                                          (country) => 'US'.startsWith(country.fullCountryCode),
                                                          orElse: () => countries.first),
                                                  onCountryChanged: (Country country) {
                                                    countryDataSet(country);
                                                  },
                                                  filteredCountries: countries)),
                                    );
                                  },
                                ),
                                // CollectionCommonBuiltem(
                                //     'label_location_province'.tr(),
                                //     provinceController),
                                CollectionCommonBuiltem(
                                    "${'label_location_state'.tr()} / ${'label_location_province'.tr()} / ${'label_region'.tr()}",
                                    stateController),
                                CollectionCommonBuiltem(
                                  'label_location_postcode'.tr(),
                                  postcodeController,
                                  hintTitle: "enter_postal_code_here".tr(),
                                  keyboardType: TextInputType.text,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'validation_message_this_field_cannot_be_empty'.tr();
                                    } else if (!(WorldZipcodeValidator.isValid(
                                        countryAlphaCode,
                                        value ?? postcodeController.text))) {
                                      return 'validation_message_enter_correct_postal_code'.tr();
                                    }
                                    return null;
                                  },
                                ),
                                CollectionCommonBuiltem(
                                  'lable_contact_phone'.tr(),
                                  contactController,
                                  hintTitle: "hint_contact_phone".tr(),
                                  keyboardType: TextInputType.number,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'validation_message_this_field_cannot_be_empty'.tr();
                                    } else if (value.length >= contactMinLength && value.length <= contactMaxLength) {
                                      return null;
                                    }
                                    return 'please_enter_correct_phone_number'.tr();
                                  },
                                  widgetPrefix: countryAlphaNumber.isNotEmpty
                                      ? Text(
                                          "$countryAlphaNumber  ",
                                          style: TextStyle(
                                            color: HexColor.fromHex("#8E8E93"),
                                            fontSize: 15,
                                            fontFamily: "SF Ui Text",
                                          ),
                                        )
                                      : null,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ])));
        });
  }

  countryDataSet(Country country) {
    setState(() {
      countryController.text = country.name;
      countryAlphaCode = country.code;
      countryAlphaNumber = country.dialCode;
      contactMinLength = country.minLength;
      contactMaxLength = country.maxLength;
    });
  }

  Widget customHeader() {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context)
            .bottomSheetTheme
            .backgroundColor, //Theme.of(context).appBarTheme.backgroundColor,
        borderRadius: const BorderRadius.vertical(
            top: Radius.circular(12)), // Rounded corners at the top
      ),
      child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey[400], // Handle color
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            // Custom Header Bar
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 8.0), // Adds some padding
              child: Row(
                mainAxisAlignment: MainAxisAlignment
                    .spaceBetween, // Aligns "Cancel" and "Done"
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text('cancel'.tr(),
                        style: TextStyle(
                            color: Colors.blue,
                            fontSize: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.fontSize)),
                  ),
                  // Text('New Location',
                  //     style: Theme.of(context).textTheme.labelLarge),
                  TextButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        var objParam = CreateSourceContactParams(
                          firstName: firstNameController.text.toString(),
                          lastName: lastNameController.text.toString(),
                          type: typeController.text.toString(),
                          address1: address1Controller.text.toString(),
                          address2: address2Controller.text.toString(),
                          address3: address3Controller.text.toString(),
                          town: townController.text.toString(),
                          city: cityController.text.toString(),
                          county: "Orange County",
                          province: provinceController.text.toString(),
                          state: stateController.text.toString(),
                          postcode: postcodeController.text.toString(),
                          country: countryController.text.toString(),
                          contact: contactController.text.toString(),
                        );

                        if (widget.editObj == null) {
                          context
                              .read<SourceContactBloc>()
                              .add(CreateSourceContactEvent(objParam));
                        } else {
                          context.read<SourceContactBloc>().add(
                              UpdateSourceContactEvent(
                                  objParam, (widget.editObj?.id ?? 0).toInt()));
                        }
                      }
                    },
                    child: Text(
                        (widget.editObj == null)
                            ? 'btn_save'.tr()
                            : 'site_crt_btn_text_update'.tr(),
                        style: TextStyle(
                            color: Colors.blue,
                            fontSize: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.fontSize)),
                  ),
                ],
              ),
            )
          ]),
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
          const Divider(height: 1),
          const SizedBox(height: 2),
          Container(
            // color: isLightMode
            //     ? HexColor.fromHex("#F0F0F0")
            //     : HexColor.fromHex("#202020"),
            padding: const EdgeInsets.fromLTRB(25, 15, 25, 15),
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
                        maxLength: 150,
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

  setEditData() {
    firstNameController.text = widget.editObj?.firstName ?? "";
    lastNameController.text = widget.editObj?.lastName ?? "";
    typeController.text = widget.editObj?.type ?? "";
    address1Controller.text = widget.editObj?.address1 ?? "";
    address2Controller.text = widget.editObj?.address2 ?? "";
    address3Controller.text = widget.editObj?.address3 ?? "";
    townController.text = widget.editObj?.town ?? "";
    cityController.text = widget.editObj?.city ?? "";
    countryController.text = widget.editObj?.country ?? "";
    provinceController.text = widget.editObj?.province ?? "";
    stateController.text = widget.editObj?.state ?? "";
    postcodeController.text = widget.editObj?.postcode.toString() ?? "";
    contactController.text = widget.editObj?.contact ?? "";

    if (countryController.text != "") {
      var country = countries.firstWhere(
          (country) => countryController.text.contains(country.name),
          orElse: () => countries.first);
      countryDataSet(country);
    }
  }
}
