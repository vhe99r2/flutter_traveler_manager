import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/features/collection/collection_location/data/models/CollectionLocationItems.dart';
import 'package:tmo_institution/features/collection/collection_location/domain/usecases/create_location_usecase.dart';
import 'package:tmo_institution/features/collection/collection_location/presentation/bloc/location_bloc.dart';
import 'package:tmo_institution/widgets/collection/collection_common_builditem.dart';
import 'package:tmo_institution/widgets/intl_phone_field/countries.dart';
import 'package:tmo_institution/widgets/intl_phone_field/country_picker_dialog.dart';
import 'package:world_zipcode_validator/world_zipcode_validator.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/util/show_snackbar.dart';
import '../../../../../widgets/input_collection_form_field.dart';

class NewLocationViewPopUp extends StatefulWidget {
  const NewLocationViewPopUp(this.editObj, {super.key});
  final CollectionLocationItems? editObj;

  @override
  State<NewLocationViewPopUp> createState() => _NewLocationViewPopUpState();
}

class _NewLocationViewPopUpState extends State<NewLocationViewPopUp> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController townController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController provinceController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController postcodeController = TextEditingController();

  String countryAlphaCode = 'us';
  int contactMinLength = 2;
  int contactMaxLength = 15;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.editObj != null) {
      setEditData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LocationBloc, LocationState>(builder: (context, state) {
      if (state is CollectionLocationLoading) {
        EasyLoading.show(status: 'Loading...'.tr());
      } else if (state is CreateCollectionLocationSuccess) {}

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
                          top: Radius.circular(
                              12)), // Rounded corners at the top
                    ),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          customHeader(),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                            child: Text(
                                (widget.editObj == null)
                                    ? "label_header_location".tr()
                                    : "label_header_edit_location".tr(),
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
                                      'label_location_name'.tr(),
                                      nameController),

                                  CollectionCommonBuiltem(
                                      'label_location_street'.tr(),
                                      townController),
                                  // InputCollectionFormField(
                                  //   title: 'Street',
                                  //   textInputAction: TextInputAction.next,
                                  //   controller: townController,
                                  //   validation: (String? value) {
                                  //     if (value == null ||
                                  //         value.trim().isEmpty) {
                                  //       return 'This field cannot be empty';
                                  //     }
                                  //     return null;
                                  //   },
                                  // ),
                                  CollectionCommonBuiltem(
                                      'label_location_city'.tr(),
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
                                                    selectedCountry:
                                                        countries.firstWhere(
                                                            (country) => 'US'
                                                                .startsWith(country
                                                                    .fullCountryCode),
                                                            orElse: () =>
                                                                countries
                                                                    .first),
                                                    onCountryChanged:
                                                        (Country country) {
                                                      countryController.text =
                                                          country.name;
                                                      countryAlphaCode =
                                                          country.code;
                                                      contactMinLength =
                                                          country.minLength;
                                                      contactMaxLength =
                                                          country.maxLength;
                                                      setState(() {});
                                                    },
                                                    filteredCountries:
                                                        countries)),
                                      );
                                    },
                                  ),
                                  CollectionCommonBuiltem(
                                      'label_location_province'.tr(),
                                      provinceController),
                                  CollectionCommonBuiltem(
                                      'label_location_state'.tr(),
                                      stateController),

                                  CollectionCommonBuiltem(
                                    'label_location_postcode'.tr(),
                                    postcodeController,
                                    keyboardType: TextInputType.text,
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'validation_message_this_field_cannot_be_empty'
                                            .tr();
                                      } else if (!(WorldZipcodeValidator
                                          .isValid(
                                              countryAlphaCode,
                                              value ??
                                                  postcodeController.text))) {
                                        return 'validation_message_enter_correct_postal_code'
                                            .tr();
                                      }
                                      return null;
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ])));
          });
    }, listener: (context, state) {
      if (state is CreateCollectionLocationSuccess) {
        EasyLoading.dismiss();
        Navigator.of(context).pop(state.createdData);
        showSnackBar(context, "message_location_create_successful".tr());
      } else if (state is UpdateCollectionLocationSuccess) {
        EasyLoading.dismiss();
        Navigator.of(context).pop();
        showSnackBar(context, "message_location_update_successful".tr());
      } else if (state is CollectionLocationFail) {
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
                      // Action for "Done"
                      if (_formKey.currentState!.validate()) {
                        var objParam = CreateCollectionLocationParams(
                          locationName: nameController.text.toString(),
                          street: townController.text.toString(),
                          city: cityController.text.toString(),
                          province: provinceController.text.toString(),
                          state: stateController.text.toString(),
                          postalCode: postcodeController.text.toString(),
                          mainLocation: true,
                          country: countryController.text.toString(),
                        );

                        if (widget.editObj == null) {
                          context
                              .read<LocationBloc>()
                              .add(CreateCollectionLocationEvent(objParam));
                        } else {
                          context.read<LocationBloc>().add(
                              UpdateCollectionLocationEvent(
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

  setEditData() {
    nameController.text = widget.editObj?.locationName ?? "";

    townController.text = widget.editObj?.street ?? "";
    cityController.text = widget.editObj?.city ?? "";
    countryController.text = widget.editObj?.country ?? "";
    provinceController.text = widget.editObj?.province ?? "";
    stateController.text = widget.editObj?.state ?? "";
    postcodeController.text = widget.editObj?.postalCode.toString() ?? "";

    if (countryController.text != "") {
      var country = countries.firstWhere(
          (country) => countryController.text.contains(country.name),
          orElse: () => countries.first);
      countryController.text = country.name;
      countryAlphaCode = country.code;
      contactMinLength = country.minLength;
      contactMaxLength = country.maxLength;
    }
  }
}
