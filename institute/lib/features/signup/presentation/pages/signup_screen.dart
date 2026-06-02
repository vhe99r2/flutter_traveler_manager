import 'dart:ffi';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/constant/colors.dart';
import 'package:tmo_institution/features/Email_verification/presentation/pages/email_verification_screen.dart';
import 'package:tmo_institution/features/signup/data/models/organizationTypes/organization_type_data_items.dart';
import 'package:tmo_institution/features/signup/data/models/primaryUseOfApp/primary_use_of_app_data.dart';
import 'package:validators/validators.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/input_form_button.dart';
import '../../../../widgets/input_password_text_form_field.dart';
import '../../../../widgets/input_text_form_field.dart';
import '../../../../widgets/intl_phone_field/intl_phone_field.dart';
import '../../../../widgets/intl_phone_field/phone_number.dart';
import '../../../explore/presentation/pages/explore_screen.dart';
import '../../data/models/collectionSize/CollectionSizeItems.dart';
import '../../data/models/companySize/CompanySizeItems.dart';
import '../../data/models/yourRole/your_role_items.dart';
import '../../domain/use_cases/institution_sign_up_usecase.dart';
import '../bloc/signup_bloc.dart';

class SignUpScreen extends StatefulWidget {
  static const String name = "Signup";
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController contactNumberController = TextEditingController();
  final TextEditingController countryCodeController = TextEditingController();
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController organizationWebsiteController =
      TextEditingController();
  final TextEditingController companySizeController = TextEditingController();
  final TextEditingController organizationCollectionSizeController =
      TextEditingController();
  final TextEditingController primaryUseOfAppController =
      TextEditingController();
  final TextEditingController organizationTypeController =
  TextEditingController();
  final TextEditingController yourRoleController = TextEditingController();
  int contactMinLength = 2;
  int contactMaxLength = 15;
  final List<PrimaryUseOfAppData> primaryUseOfApp = [];
  final List<CompanySizeItems> organizationSize = [];
  final List<CollectionSizeItems> collectionSize = [];
  final List<OrganizationTypeDataItems> organizationTypes = [];
  final List<YourRoleItems> yourRole = [];
  YourRoleItems? selectedRoleItems;
  CollectionSizeItems? selectedCollectionItems;
  CompanySizeItems? selectedCompanyItems;
  PrimaryUseOfAppData? selectePrimaryUseItems;

  final _formKey = GlobalKey<FormState>();
  String? validateEmail(String? value) {
    const pattern = r"(?:[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'"
        r'*+/=?^_`{|}~-]+)*|"(?:[\x01-\x08\x0b\x0c\x0e-\x1f\x21\x23-\x5b\x5d-'
        r'\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])*")@(?:(?:[a-z0-9](?:[a-z0-9-]*'
        r'[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?|\[(?:(?:(2(5[0-5]|[0-4]'
        r'[0-9])|1[0-9][0-9]|[1-9]?[0-9]))\.){3}(?:(2(5[0-5]|[0-4][0-9])|1[0-9]'
        r'[0-9]|[1-9]?[0-9])|[a-z0-9-]*[a-z0-9]:(?:[\x01-\x08\x0b\x0c\x0e-\x1f\'
        r'x21-\x5a\x53-\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])+)\])';
    final regex = RegExp(pattern);

    return value!.isEmpty || !regex.hasMatch(value)
        ? 'validation_msg_email'.tr()
        : null;
  }

  String? validateWebsite(String? url) {
    String pattern = r'((http|https):\/\/)?(www\.)?'
        r'[a-z0-9@:%._\+~#?&//=]'
        r'{2,256}\.[a-z]'
        r'{2,6}\b([-a-z0-9@:%'
        r'._\+~#?&//=]*)';
    RegExp regExp = RegExp(pattern);
    return url!.isEmpty || !regExp.hasMatch(url)
        ? 'valid_msg_web_link'.tr()
        : null;
  }

  String? validatePassword(String? value) {
    String pattern = r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*#?&.])[A-Za-z\d@$!%*#?&.]{8,}$';
    RegExp regExp = RegExp(pattern);
    if (value == null || value.isEmpty) {
      return 'valid_msg_password_required'.tr();
    } else if (!regExp.hasMatch(value)) {
      return 'valid_msg_password_min_length_special_char'.tr();
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    context.read<SignupBloc>().add(GetPrimaryUseOfApp());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignupBloc, SignupState>(
      builder: (context, state) {
        if (state is GetPrimaryUseOfAppSuccess) {
          state.primaryUseOfAppResponse.data?.forEach((element) {
            primaryUseOfApp.add(element);
          });
          context.read<SignupBloc>().add(GetOrganizationSize());
        } else if (state is GetOrganizationSizeSuccess) {
          organizationSize.addAll(state.companySizeData.items!);
          context.read<SignupBloc>().add(GetOrganizationCollectionSize());
        } else if (state is GetOrganizationCollectionSizeSuccess) {
          collectionSize.addAll(state.collectionSizeData.items!);
          context.read<SignupBloc>().add(GetYourRole());
        } else if (state is GetYourRoleSuccess) {
          yourRole.addAll(state.yourRoleData.items!);
          context.read<SignupBloc>().add(GetOrganizationTypes());
        }else if(state is GetOrganizationTypeSuccess){
          print("Organization Types:${state.yourRoleData.items?.length}");
          organizationTypes.addAll(state.yourRoleData.items!);
        } else if (state is SignupInitial) {
          EasyLoading.dismiss();
        } else if (state is SignupCreateFail) {
          EasyLoading.dismiss();

        } else if (state is SignupLoading) {
          EasyLoading.instance
            ..backgroundColor = Theme.of(context).dialogBackgroundColor
            ..progressColor =
                Theme.of(context).dialogTheme.contentTextStyle?.color
            ..indicatorColor =
                Theme.of(context).dialogTheme.contentTextStyle?.color
            ..textColor = Theme.of(context).dialogTheme.contentTextStyle?.color;
          EasyLoading.show(status: 'Loading...'.tr());
        }

        return Scaffold(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            appBar: AppBar(
              iconTheme: Theme.of(context).iconTheme,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  context.pop();
                },
              ),
            ),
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
                          style: Theme.of(context)
                              .textTheme
                              .displayLarge
                              ?.copyWith(
                                  fontWeight: FontWeight.bold, fontSize: 28),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(
                          height: 40,
                        ),
                        InputTextFormField(
                          controller: firstNameController,
                          hint: 'lable_contact_firstName'.tr(),
                          textInputAction: TextInputAction.next,
                          validation: (String? val) {
                            if (val == null || val.isEmpty) {
                              return 'validation_message_this_field_cannot_be_empty'
                                  .tr();
                            }
                            return null;
                          },
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        InputTextFormField(
                          controller: lastNameController,
                          hint: 'lable_contact_lastName'.tr(),
                          textInputAction: TextInputAction.next,
                          validation: (String? val) {
                            if (val == null || val.isEmpty) {
                              return 'validation_message_this_field_cannot_be_empty'
                                  .tr();
                            }
                            return null;
                          },
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        InputTextFormField(
                          controller: companyNameController,
                          hint: 'hint_org_name'.tr(),
                          textInputAction: TextInputAction.go,
                          validation: (String? val) {
                            if (val == null || val.isEmpty) {
                              return 'validation_message_this_field_cannot_be_empty'
                                  .tr();
                            }
                            return null;
                          },
                        ),
                        const SizedBox(
                          height: 12,
                        ),  DropdownButtonFormField2<OrganizationTypeDataItems>(
                          isExpanded: true,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          decoration: InputDecoration(
                              filled: true,
                              hintText: "hint_org_type".tr(),
                              hintStyle: Theme.of(context)
                                  .inputDecorationTheme
                                  .hintStyle),
                          items: organizationTypes
                              .map((item) => DropdownMenuItem<OrganizationTypeDataItems>(
                            value: item,
                            child: Text(
                              item.name!,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 20),
                            ),
                          ))
                              .toList(),
                          validator: (value) {
                            if (value == null) {
                              return 'valid_msg_select_org_type'.tr();
                            }
                            return null;
                          },
                          onChanged: (value) {
                            //Do something when selected item is changed.
                            organizationTypeController.text = value!.id.toString();
                            // _formKey.currentState!.validate();
                          },
                          onSaved: (value) {
                            organizationTypeController.text = value!.id.toString();
                          },
                          buttonStyleData: const ButtonStyleData(
                            padding: EdgeInsets.only(right: 8),
                          ),
                          iconStyleData: IconStyleData(
                            icon: Icon(
                              Icons.arrow_drop_down,
                              color: Theme.of(context).iconTheme.color,
                            ),
                            iconSize: 24,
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
                            controller: organizationWebsiteController,
                            hint: 'hint_org_website'.tr(),
                            textInputAction: TextInputAction.go,
                            validation: validateWebsite),
                        const SizedBox(
                          height: 12,
                        ),
                        DropdownButtonFormField2<CompanySizeItems>(
                          isExpanded: true,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          decoration: InputDecoration(
                              filled: true,
                              hintText: "hint_org_size".tr(),
                              hintStyle: Theme.of(context)
                                  .inputDecorationTheme
                                  .hintStyle),
                          items: organizationSize
                              .map((item) => DropdownMenuItem<CompanySizeItems>(
                                    value: item,
                                    child: Text(
                                      item.name!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 20),
                                    ),
                                  ))
                              .toList(),
                          validator: (value) {
                            if (value == null) {
                              return 'valid_msg_select_org_size'.tr();
                            }
                            return null;
                          },
                          onChanged: (value) {
                            //Do something when selected item is changed.
                            companySizeController.text = value!.id.toString();
                            // _formKey.currentState!.validate();
                          },
                          onSaved: (value) {
                            companySizeController.text = value!.id.toString();
                          },
                          buttonStyleData: const ButtonStyleData(
                            padding: EdgeInsets.only(right: 8),
                          ),
                          iconStyleData: IconStyleData(
                            icon: Icon(
                              Icons.arrow_drop_down,
                              color: Theme.of(context).iconTheme.color,
                            ),
                            iconSize: 24,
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
                        DropdownButtonFormField2<PrimaryUseOfAppData>(
                          isExpanded: true,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          decoration: InputDecoration(
                              filled: true,
                              hintText: "hint_primary_use_app".tr(),
                              hintStyle: Theme.of(context)
                                  .inputDecorationTheme
                                  .hintStyle),
                          items: primaryUseOfApp
                              .map((item) =>
                                  DropdownMenuItem<PrimaryUseOfAppData>(
                                    value: item,
                                    child: Text(
                                      item.name!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 20),
                                    ),
                                  ))
                              .toList(),
                          validator: (value) {
                            if (value == null) {
                              return 'please_select_primary_use_of_app'.tr();
                            }
                            return null;
                          },
                          onChanged: (value) {
                            //Do something when selected item is changed.
                            primaryUseOfAppController.text =
                                value!.id.toString();
                            //  _formKey.currentState!.validate();
                          },
                          onSaved: (value) {
                            primaryUseOfAppController.text =
                                value!.id.toString();
                          },
                          buttonStyleData: const ButtonStyleData(
                            padding: EdgeInsets.only(right: 8),
                          ),
                          iconStyleData: IconStyleData(
                            icon: Icon(
                              Icons.arrow_drop_down,
                              color: Theme.of(context).iconTheme.color,
                            ),
                            iconSize: 24,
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
                        DropdownButtonFormField2<CollectionSizeItems>(
                          isExpanded: true,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          value: selectedCollectionItems,
                          decoration: InputDecoration(
                              filled: true,
                              hintText: "hint_collection_size".tr(),
                              hintStyle: Theme.of(context)
                                  .inputDecorationTheme
                                  .hintStyle),
                          items: collectionSize
                              .map((item) =>
                                  DropdownMenuItem<CollectionSizeItems>(
                                    value: item,
                                    child: Text(
                                      item.name!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 20),
                                    ),
                                  ))
                              .toList(),
                          validator: (value) {
                            if (value == null) {
                                return 'valid_msg_select_collection_size'.tr();
                            }
                            return null;
                          },
                          onChanged: (value) {
                            selectedCollectionItems = value;
                            //Do something when selected item is changed.
                            organizationCollectionSizeController.text =
                                value!.id.toString();
                            //_formKey.currentState!.validate();
                          },
                          onSaved: (value) {
                            // selectedValue = value.toString();
                            selectedCollectionItems = value;
                            organizationCollectionSizeController.text =
                                value!.id.toString();
                          },
                          buttonStyleData: const ButtonStyleData(
                            padding: EdgeInsets.only(right: 8),
                          ),
                          iconStyleData: IconStyleData(
                            icon: Icon(
                              Icons.arrow_drop_down,
                              color: Theme.of(context).iconTheme.color,
                            ),
                            iconSize: 24,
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
                        DropdownButtonFormField2<YourRoleItems>(
                          isExpanded: true,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          value: selectedRoleItems,
                          decoration: InputDecoration(
                              filled: true,
                              hintText: "your_role".tr(),
                              hintStyle: Theme.of(context)
                                  .inputDecorationTheme
                                  .hintStyle),
                          items: yourRole
                              .map((item) => DropdownMenuItem<YourRoleItems>(
                                    value: item,
                                    child: Text(
                                      item.name!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 20),
                                    ),
                                  ))
                              .toList(),
                          validator: (value) {
                            if (value == null) {
                              return 'please_select_your'.tr();
                            }
                            return null;
                          },
                          onChanged: (value) {
                            //Do something when selected item is changed.
                            yourRoleController.text = value!.id.toString();
                            selectedRoleItems = value;
                          },
                          onSaved: (value) {
                            selectedRoleItems = value!;
                            yourRoleController.text = value.id.toString();
                          },
                          buttonStyleData: const ButtonStyleData(
                            padding: EdgeInsets.only(right: 8),
                          ),
                          iconStyleData: IconStyleData(
                            icon: Icon(
                              Icons.arrow_drop_down,
                              color: Theme.of(context).iconTheme.color,
                            ),
                            iconSize: 24,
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
                        IntlPhoneField(
                          controller: contactNumberController,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          validator: (PhoneNumber? value) {
                            if (value?.number.isEmpty == null ) {
                              return 'validation_message_this_field_cannot_be_empty'.tr();
                            } else if (value?.number!=null&& value!.number.length >= contactMinLength && value.number.length <= contactMaxLength) {
                              return null;
                            }else if(value?.number==null){
                              return 'please_enter_phone_number'.tr();
                            }
                            return 'please_enter_correct_phone_number'.tr();
                          },
                          decoration: InputDecoration(
                            label: Text(
                              'label_contact_phone_number'.tr(),
                            ),
                            labelStyle: Theme.of(context).inputDecorationTheme.hintStyle,
                            border: const OutlineInputBorder(
                              borderSide: BorderSide(),
                            ),
                          ),
                          initialCountryCode: 'IN',
                          onChanged: (phone) {
                            countryCodeController.text = phone.countryCode;
                            print(phone.completeNumber);
                          },
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        InputTextFormField(
                          controller: emailController,
                          hint: 'label_org_email'.tr(),
                          textInputAction: TextInputAction.next,
                          validation: (value) => EmailValidator.validate(value!) ? null : "validation_msg_email".tr(),
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        InputPasswordTextFormField(
                          controller: passwordController,
                          textInputAction: TextInputAction.go,
                          hint: 'label_profile_password'.tr(),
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
                              if (passwordController.text != confirmPasswordController.text) {
                                showSnackBar(context, "password_is_miss_matched".tr());
                              }else if(contactNumberController.text.trim().isEmpty){
                                showSnackBar(context, 'please_enter_phone_number'.tr());
                              } else {
                                context.read<SignupBloc>().add(SignUpUser(SignUpParams(
                                    companyName: companyNameController.text,
                                    companyWebsite: organizationWebsiteController.text.toLowerCase(),
                                    companySize: int.parse(
                                        companySizeController.text.toString()),
                                    primaryUseOfApp: int.parse(
                                        primaryUseOfAppController.text.toString()),
                                    roleOfAdmin: int.parse(
                                        yourRoleController.text.toString()),
                                    organizationCollectionSize: int.parse(
                                        organizationCollectionSizeController
                                            .text
                                            .toString()),
                                    firstName: firstNameController.text,
                                    lastName: lastNameController.text,
                                    email: emailController.text,
                                    password: passwordController.text,
                                    contactNumber: contactNumberController.text,
                                    contactCountryCode: int.parse(
                                        countryCodeController.text.toString()), 
                                    organizationTpyes: int.parse(
                                    organizationTypeController.text
                                        .toString()))));
                              }
                            }
                          },
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        const SizedBox(
                          height: 40,
                        ),
                        InputFormButton(
                          color: kLightPrimaryColor,
                          onClick: () {
                            if (_formKey.currentState!.validate()) {
                              if (passwordController.text != confirmPasswordController.text) {
                                showSnackBar(context, "password_is_miss_matched".tr());
                              } else if(contactNumberController.text.trim().isEmpty){
                                showSnackBar(context, 'please_enter_phone_number'.tr());
                              } else {
                                context.read<SignupBloc>().add(SignUpUser(SignUpParams(
                                    companyName: companyNameController.text,
                                    companyWebsite: organizationWebsiteController.text.toLowerCase(),
                                    companySize: int.parse(companySizeController.text.toString()),
                                    primaryUseOfApp: int.parse(primaryUseOfAppController.text.toString()),
                                    roleOfAdmin: int.parse(yourRoleController.text.toString()),
                                    organizationCollectionSize: 1,
                                    firstName: firstNameController.text,
                                    lastName: lastNameController.text,
                                    email: emailController.text,
                                    password: passwordController.text,
                                    contactNumber: contactNumberController.text,
                                    contactCountryCode: int.parse(countryCodeController.text.toString()),
                                    organizationTpyes: int.parse(
                                    organizationTypeController.text.toString()))));
                              }
                            }
                          },
                          titleText: 'sign_up'.tr(),
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                        IntrinsicHeight(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(2),
                                      color: kLightCommonInputHintText),
                                  height: 1,
                                  margin:
                                      const EdgeInsets.fromLTRB(28, 0, 8, 0),
                                ),
                              ),
                              Text(
                                "label_or".tr(),
                                style: TextStyle(
                                    color: kLightCommonInputHintText,
                                    fontSize: 16),
                                //#99999D
                              ),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(2),
                                      color: kLightCommonInputHintText),
                                  height: 1,
                                  margin:
                                      const EdgeInsets.fromLTRB(8, 0, 28, 0),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'label_you_already_have_account'.tr(),
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 16),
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
        } else if (state is UserCreate) {
          context.goNamed(EmailVerificationScreen.name,
              queryParameters: {'email': emailController.text});
        } else if (state is SignupCreateFail) {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          }else if(state.failure is NetworkFailure){
            showSnackBarNoInternet(context);
          } else {
            // EasyLoading.showError("Error");
            showSnackBar(context, state.failure.props.first.toString());
          }
        }
      },
    );
  }

  void showCustomDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Theme.of(context).dialogBackgroundColor,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "label_email_verification".tr(),
                ),
                const SizedBox(height: 16.0),
                Text(tr('label_alt_dlg_email_sent_to_continue', args: ['${emailController.text}']),
                  style: const TextStyle(fontSize: 16.0),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        context.pop("/"); // Close the dialog
                      },
                      child: Text(
                        "text_ok".tr(),
                      ),
                    ),
                    const SizedBox(width: 8.0),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
