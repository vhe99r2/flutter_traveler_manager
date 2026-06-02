import 'dart:ffi';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/constant/colors.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/featuers/email_verification/presentation/pages/email_verification_screen.dart';
import 'package:tmo/featuers/signup/data/models/sitePreference/SitePreferenceData.dart';
import 'package:tmo/widgets/input_password_text_form_field.dart';
import 'package:tmo/widgets/intl_phone_field/intl_phone_field.dart';

import '../../../../core/constant/images.dart';
import '../../../../core/error/failures.dart';
import '../../../../config/router/app_router.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../core/util/validation_password_email.dart';
import '../../../../featuers/signup/domain/use_cases/consumer_sign_up_usecase.dart';
import '../../../../widgets/input_form_button.dart';
import '../../../../widgets/input_text_form_field.dart';
import '../../../verifyOtp/presentation/pages/verify_otp_screen.dart';
import '../../data/models/Language/lang_model.dart';
import '../bloc/signup_bloc.dart';
import 'package:tmo/widgets/intl_phone_field/countries.dart';
import 'package:tmo/widgets/intl_phone_field/country_picker_dialog.dart';
import 'package:tmo/core/extension/color_code_extension.dart';
class SignUpScreen extends StatefulWidget {
  static const String name = "Signup";

  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =TextEditingController();
  final TextEditingController contactNumberController = TextEditingController();
  final TextEditingController countryCodeController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController languageController = TextEditingController();
  final TextEditingController sitePreferenceController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  TextEditingController searchController = TextEditingController();
  final List<SitePreferenceData> sitePreferenceList = [];
  SitePreferenceData? selectedSitePreferenceData = null;
  List<LanguageDataItems> languages = [];
  LanguageDataItems? selectedLanguage;
  String countryAlphaCode = 'US';
  String countryAlphaNumber = "+1";
  int contactMinLength = 2;
  int contactMaxLength = 15;

  @override
  void initState() {
    super.initState();
    countryController.text = 'United States';
    countryCodeController.text = '+1';
    context.read<SignupBloc>().add(GetSitePreferenceEvent());
  }
  Widget _buildCountryField() {
    return GestureDetector(
      onTap: () async {
        await showDialog(
          context: context,
          useRootNavigator: false,
          builder: (context) => StatefulBuilder(
            builder: (ctx, setState) => CountryPickerDialog(
              languageCode: 'US',
              searchText: "",
              countryList: countries,
              selectedCountry: countries.firstWhere(
                    (country) => country.code.toUpperCase() == countryAlphaCode,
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
      child: AbsorbPointer(
        child: TextFormField(
          controller: countryController,
          decoration: InputDecoration(
            filled: true,
            hintText: "hint_country".tr(),
            hintStyle: Theme.of(context).inputDecorationTheme.hintStyle,
            suffixIcon: Padding(
              padding: const EdgeInsets.only(right: 16.0), // Match DropdownButtonFormField2 padding
              child: SizedBox(
                width: 18, // Exact size for icon
                height: 18,
                child: SvgPicture.asset(
                  kDropdownIcome,
                  color: Theme.of(context).iconTheme.color,
                  semanticsLabel: 'dropdown',
                  fit: BoxFit.contain, // Ensure SVG scales within 18x18
                ),
              ),
            ),
            suffixIconConstraints: const BoxConstraints(
              minWidth: 34,
              minHeight: 18,
              maxWidth: 34,
              maxHeight: 18,
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'valid_msg_select_country'.tr();
            }
            return null;
          },
        ),
      ),
    );
  }
  // Add this method to handle country selection
  // void _countryDataSet(Country country) {
  //   setState(() {
  //     countryController.text = country.name;
  //     countryAlphaCode = country.code;
  //     countryAlphaNumber = country.dialCode;
  //     contactMinLength = country.minLength;
  //     contactMaxLength = country.maxLength;
  //   });
  // }

  void _countryDataSet(Country country) {
    setState(() {
      countryController.text = country.name;
      countryAlphaCode = country.code.toUpperCase(); // Ensure code is uppercase for IntlPhoneField
      countryAlphaNumber = country.dialCode;
      contactMinLength = country.minLength;
      contactMaxLength = country.maxLength;
      contactNumberController.clear(); // Clear phone number to avoid format issues
      countryCodeController.text = country.dialCode; // Update country code
    });
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignupBloc, SignupState>(
      builder: (context, state) {
        if (state is GetSitePreferenceSuccess) {
          if (languages.isEmpty) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.read<SignupBloc>().add(GetLanguagesEvent());
            });
          }
          sitePreferenceList.clear();
          sitePreferenceList.addAll(state.response);
          selectedSitePreferenceData = null;
        } else if (state is GetLanguagesSuccess) {
          languages = state.languages;
          if (selectedLanguage == null && languages.isNotEmpty) {
            // Optionally preselect a language (e.g., English)
            selectedLanguage = languages.firstWhere(
                  (lang) => lang.code == 'en',
              orElse: () => languages.first,
            );
          }
        }
        return Scaffold(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            body: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(
                          height: 50,
                        ),
                        Text(
                          "label_create_account".tr(),
                          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              fontWeight: FontWeight.bold, fontSize: 28),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(
                          height: 40,
                        ),
                        InputTextFormField(
                          controller: firstNameController,
                          hint: 'hint_first_name'.tr(),
                          textInputAction: TextInputAction.next,
                          validation: (String? val) {
                            if (val == null || val.isEmpty) {
                              return 'valid_msg_field_empty'.tr();
                            }
                            return null;
                          },
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        InputTextFormField(
                          controller: lastNameController,
                          hint: 'hint_last_name'.tr(),
                          textInputAction: TextInputAction.next,
                          validation: (String? val) {
                            if (val == null || val.isEmpty) {
                              return 'valid_msg_field_empty'.tr();
                            }
                            return null;
                          },
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        InputTextFormField(
                          controller: userNameController,
                          hint: 'hint_user_name'.tr(),
                          textInputAction: TextInputAction.next,
                          validation: (String? val) {
                            if (val == null || val.isEmpty) {
                              return 'valid_msg_field_empty'.tr();
                            }

                            // final usernamePattern = RegExp(r'^[a-zA-Z0-9@._-]{3,20}$');
                            // if (!usernamePattern.hasMatch(val)) {
                            //   return 'valid_msg_username_pattern'.tr();
                            // }
                            return null;
                          },
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        // DropdownButtonFormField2<String>(
                        //   isExpanded: true,
                        //   decoration: InputDecoration(
                        //       filled: true,
                        //       hintText: "hint_country".tr(),
                        //       hintStyle: Theme.of(context)
                        //           .inputDecorationTheme
                        //           .hintStyle),
                        //   items: countryList.map((item) {
                        //     return DropdownMenuItem<String>(
                        //       value: item,
                        //       child: Text(
                        //         item!,
                        //         style: Theme.of(context)
                        //             .textTheme
                        //             .bodyMedium
                        //             ?.copyWith(
                        //               fontWeight: FontWeight.w500,
                        //               fontSize: 18,
                        //             ),
                        //       ),
                        //     );
                        //   }).toList(),
                        //   validator: (value) {
                        //     if (value == null) {
                        //       return 'valid_msg_select_country'.tr();
                        //     }
                        //     return null;
                        //   },
                        //   onChanged: (value) {
                        //     //Do something when selected item is changed.
                        //     countryController.text = value!;
                        //     searchController.text = "";
                        //   },
                        //   onSaved: (value) {
                        //     countryController.text = value!;
                        //     searchController.text = "";
                        //   },
                        //   autovalidateMode: AutovalidateMode.onUserInteraction,
                        //   buttonStyleData: const ButtonStyleData(
                        //     padding: EdgeInsets.only(right: 8),
                        //   ),
                        //   iconStyleData: IconStyleData(
                        //     icon: SvgPicture.asset(kDropdownIcome,
                        //         color: Theme.of(context).iconTheme.color,
                        //         semanticsLabel: 'dropdown'),
                        //     iconSize: 18,
                        //   ),
                        //   dropdownStyleData: DropdownStyleData(
                        //     decoration: BoxDecoration(
                        //       borderRadius: BorderRadius.circular(15),
                        //     ),
                        //   ),
                        //   menuItemStyleData: const MenuItemStyleData(
                        //     padding: EdgeInsets.symmetric(horizontal: 4),
                        //   ),
                        //   dropdownSearchData: DropdownSearchData(
                        //     searchController: searchController,
                        //     searchInnerWidgetHeight: 50,
                        //     searchInnerWidget: Container(
                        //       height: 50,
                        //       padding: const EdgeInsets.only(
                        //         top: 8,
                        //         bottom: 4,
                        //         right: 8,
                        //         left: 8,
                        //       ),
                        //       child: TextFormField(
                        //         expands: true,
                        //         maxLines: null,
                        //         controller: searchController,
                        //         decoration: InputDecoration(
                        //           isDense: true,
                        //           contentPadding: const EdgeInsets.symmetric(
                        //             horizontal: 10,
                        //             vertical: 8,
                        //           ),
                        //           hintText: 'hint_txt_search'.tr(),
                        //           hintStyle: Theme.of(context)
                        //               .inputDecorationTheme
                        //               .hintStyle,
                        //           border: OutlineInputBorder(
                        //             borderRadius: BorderRadius.circular(8),
                        //           ),
                        //         ),
                        //       ),
                        //     ),
                        //     searchMatchFn: (item, searchValue) {
                        //       return item.value.toString().toLowerCase().contains(searchValue.toLowerCase());
                        //     },
                        //   ),
                        // ),
                        _buildCountryField(),
                        const SizedBox(
                          height: 12,
                        ),
                        DropdownButtonFormField2<LanguageDataItems>(
                          isExpanded: true,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          decoration: InputDecoration(
                              filled: true,
                              hintText: "hint_language".tr(),
                              hintStyle: Theme.of(context).inputDecorationTheme.hintStyle),
                          value: selectedLanguage,
                          items: languages.map((language) => DropdownMenuItem<LanguageDataItems>(
                            value: language,
                            child: Text(
                              language.name ?? '',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 18),
                            ),
                          )).toList(),
                          validator: (LanguageDataItems? value) {
                            if (value == null) {
                              return 'valid_msg_select_language'.tr();
                            }
                            return null;
                          },
                          onChanged: (LanguageDataItems? value) {
                            setState(() {
                              selectedLanguage = value;
                            });
                          },
                          onSaved: (LanguageDataItems? value) {
                            if (value != null) {
                              languageController.text = value.name ?? '';
                            }
                          },
                          buttonStyleData: const ButtonStyleData(
                            padding: EdgeInsets.only(right: 8),
                          ),
                          iconStyleData: IconStyleData(
                            icon: SvgPicture.asset(kDropdownIcome,
                                color: Theme.of(context).iconTheme.color,
                                semanticsLabel: 'dropdown'),
                            iconSize: 18,
                          ),
                          dropdownStyleData: DropdownStyleData(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          menuItemStyleData: const MenuItemStyleData(
                            padding: EdgeInsets.symmetric(horizontal: 4),
                          ),
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        DropdownButtonFormField2<SitePreferenceData>(
                          isExpanded: true,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          decoration: InputDecoration(
                              filled: true,
                              hintText: "label_site_preference".tr(),
                              hintStyle: Theme.of(context).inputDecorationTheme.hintStyle),
                          items: sitePreferenceList.map((item) =>
                              DropdownMenuItem<SitePreferenceData>(
                                value: item,
                                child: Text(
                                  item.name!,
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 20),
                                ),
                              )).toList(),
                          validator: (value) {
                            if (value == null) {
                              return 'valid_msg_select_site_preference'.tr();
                            }
                            return null;
                          },
                          onChanged: (value) {
                            selectedSitePreferenceData = value;
                            //Do something when selected item is changed.
                            sitePreferenceController.text = value!.id.toString();
                            //_formKey.currentState!.validate();
                          },
                          onSaved: (value) {
                            // selectedValue = value.toString();
                            selectedSitePreferenceData = value;
                            sitePreferenceController.text = value!.id.toString();
                          },
                          buttonStyleData: const ButtonStyleData(
                            padding: EdgeInsets.only(right: 8),
                          ),
                          iconStyleData: IconStyleData(
                            icon: SvgPicture.asset(kDropdownIcome,
                                color: Theme.of(context).iconTheme.color,
                                semanticsLabel: 'dropdown'),
                            iconSize: 18,
                          ),
                          dropdownStyleData: DropdownStyleData(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          menuItemStyleData: const MenuItemStyleData(
                            padding: EdgeInsets.symmetric(horizontal: 16),
                          ),
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        InputTextFormField(
                          controller: emailController,
                          hint: 'label_profile_email'.tr(),
                          textInputAction: TextInputAction.next,
                          validation: (value) => EmailValidator.validate(value!)
                              ? null
                              : "valid_msg_email".tr(),
                        ),
                        const SizedBox(
                          height: 12,
                        ),

                        IntlPhoneField(
                          key: ValueKey(countryAlphaCode), // Force rebuild when countryAlphaCode changes
                          controller: contactNumberController,
                          decoration: InputDecoration(
                            label: Text(
                              'hint_phone_number'.tr(),
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                            border: const OutlineInputBorder(
                              borderSide: BorderSide(),
                            ),
                          ),
                          initialCountryCode: countryAlphaCode, // Use dynamic country code
                          onChanged: (phone) {
                            countryCodeController.text = phone.countryCode;
                            contactNumberController.text = phone.number;
                            print(phone.completeNumber);
                          },
                          invalidNumberMessage: 'valid_msg_invalid_phone'.tr(),
                          validator: (phone) {
                            if (phone == null || phone.number.isEmpty) {
                              return 'valid_msg_field_empty'.tr();
                            }
                            final phoneRegex = RegExp(r'^\d{7,15}$');
                            if (!phoneRegex.hasMatch(phone.number) || !phone.isValidNumber()) {
                              return 'valid_msg_invalid_phone'.tr();
                            }
                            if (!phone.isValidNumber()) {
                              return 'valid_msg_invalid_phone'.tr();
                            }
                            return null;
                          },
                        ),
                        InputPasswordTextFormField(
                          controller: passwordController,
                          hint: 'hint_password'.tr(),
                          textInputAction: TextInputAction.next,
                          isSecureField: true,
                          validation: validatePassword,
                          onValidation: true,
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        InputPasswordTextFormField(
                          controller: confirmPasswordController,
                          hint: 'hint_confirm_password'.tr(),
                          isSecureField: true,
                          textInputAction: TextInputAction.go,
                          validation: validatePassword,
                          onFieldSubmitted: (_) {
                            if (_formKey.currentState!.validate()) {
                              if (passwordController.text !=
                                  confirmPasswordController.text) {
                              } else {
                                context
                                    .read<SignupBloc>()
                                    .add(SignUpUser(SignUpParams(
                                  firstName: firstNameController.text,
                                  lastName: lastNameController.text,
                                  userName: userNameController.text,
                                  email: emailController.text,
                                  password: passwordController.text,
                                  contactNumber:
                                  contactNumberController.text,
                                  contactCountryCode: int.parse(
                                      countryCodeController.text
                                          .toString()),
                                  countryName: countryController.text,
                                  language: selectedLanguage?.id ?? 1,
                                  primaryUseofApp: int.parse(sitePreferenceController.text.toString()),
                                )));
                              }
                            }
                          },
                        ),
                        const SizedBox(
                          height: 40,
                        ),
                        InputFormButton(
                          color: kLightPrimaryColor,
                          onClick: () {
                            print("LIne 459");
                            print(countryController.text);
                            if (_formKey.currentState!.validate()) {
                              if (passwordController.text !=
                                  confirmPasswordController.text) {
                                showSnackBar(
                                    context, "valid_msg_password_confirm_match".tr());
                              } else {
                                context
                                    .read<SignupBloc>()
                                    .add(SignUpUser(SignUpParams(
                                  firstName: firstNameController.text,
                                  lastName: lastNameController.text,
                                  userName: userNameController.text,
                                  email: emailController.text,
                                  password: passwordController.text,
                                  contactNumber:
                                  contactNumberController.text,
                                  contactCountryCode: int.parse(
                                      countryCodeController.text
                                          .toString()),
                                  countryName: countryController.text,
                                  language: selectedLanguage?.id ?? 1,
                                  primaryUseofApp: int.parse(
                                      sitePreferenceController.text
                                          .toString()),
                                )));
                              }
                            }
                          },
                          titleText: 'btn_sign_up'.tr(),
                        ),
                        const SizedBox(
                          height: 40,
                        ),
                        Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'label_you_already_have_account'.tr(),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(fontSize: 16),
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              InkWell(
                                onTap: () {
                                  context.pop();
                                },
                                child: Text(
                                  'label_sign_in'.tr(),
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: kLightPrimaryColor,
                                      fontWeight: FontWeight.w600,
                                      decoration: TextDecoration.underline,
                                      decorationColor: kLightPrimaryColor),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ));
      },
      listener: (context, state) {
        EasyLoading.dismiss();
        if (state is SignupLoading) {
          EasyLoading.show(status: 'Loading...');
        } else if (state is UserCreate) {
          //EasyLoading.showSuccess(state.user.message!);
          showSnackBar(context, state.user.message!);
          context.replaceNamed(VerifyOtpScreen.name,queryParameters: {'email':emailController.text,'password':passwordController.text, 'isFRomSignUpPage': 'true'});

          // context.replaceNamed(EmailVerificationScreen.name,
          //     queryParameters: {'email': emailController.text});
        } else if (state is SignupCreateFail) {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBarNoInternet(context);
          }
        }
      },
    );
  }
}
