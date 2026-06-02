import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/featuers/profile/domian/use_case/consumer_profile_update_usecase.dart';
import '../../../../core/constant/images.dart';
import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../widgets/input_text_form_field.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../signup/data/models/Language/lang_model.dart';
import '../../../signup/data/models/sitePreference/SitePreferenceData.dart';
import '../bloc/profile_bloc.dart';

class PersonalInformationScreen extends StatefulWidget {
  static const String name = "PersonalInformationScreen";

  const PersonalInformationScreen({super.key});

  @override
  State<PersonalInformationScreen> createState() => _PersonalInformationScreenState();
}

class _PersonalInformationScreenState extends State<PersonalInformationScreen> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController languageController = TextEditingController();
  final TextEditingController sitePreferenceController = TextEditingController();

  final TextEditingController searchController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController userNameController = TextEditingController();
  List<LanguageDataItems> languages = [];
  LanguageDataItems? selectedLanguage;
  final List<SitePreferenceData> sitePreferenceList=[];
  final List<String> languagesList=[];
  final List<String> lengthContent=[''];
  String? language="English";
  bool _languagesLoaded = false;
  bool _sitePreferencesLoaded = false;

  String? country="India";
  SitePreferenceData? selectedSitePreferenceData=null;
  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    languagesList.addAll(languageList);
    final profileBloc = context.read<ProfileBloc>();
    profileBloc.add(GetLanguagesEvent()); // Get languages first
   // profileBloc.add(GetSitePreferenceEvent()); // Then site preferences
  }

  @override
  void dispose() {
    super.dispose();
    EasyLoading.dismiss();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {

          if (state is GetProfileDataState) {
            EasyLoading.dismiss();
            final userInfo = state.details.userInfo;
            final consumerDetails = userInfo?.consumerDetails;

            firstNameController.text = consumerDetails?.firstName ?? "";
            lastNameController.text = consumerDetails?.lastName ?? "";
            userNameController.text = userInfo?.username ?? "";

            final profileLanguage = consumerDetails?.language;
            if (profileLanguage != null && languages.isNotEmpty) {
              selectedLanguage = languages.firstWhere(
                    (lang) => lang.id == profileLanguage,
                orElse: () => languages.first,
              );
              languageController.text = selectedLanguage?.name ?? '';
            }

            country = consumerDetails?.countryName ?? country;
            countryController.text = country!;

            final siteName = consumerDetails?.consumerPrimaryUse?.name;
            for (var item in sitePreferenceList) {
              if (item.name == siteName) {
                selectedSitePreferenceData = item;
                sitePreferenceController.text = item.id.toString();
              }
            }
          } else if (state is ChangePasswordProgress) {
            EasyLoading.show(status: 'Loading...');
          }else if(state is ProfileLoadingState){
            EasyLoading.show(status: 'Loading...');
          } if (state is GetLanguagesSuccess) {
            print("Line 79 /////////////////////////////////////////////////");

            languages = state.languages;
            print("Line 82 /////////////////////////////////////////////////");

            print('Dispatching GetOrganizationDataEvent');

            print("Line 86 /////////////////////////////////////////////////");

            // Trigger profile load after languages are ready
            context.read<ProfileBloc>().add(GetOrganizationDataEvent());
          } else if (state is ProfileUpdateSuccessState) {
            EasyLoading.dismiss();
            context.read<BottomNavigationBloc>().isUpdateProfileHomeRefresh = true;
            context.read<BottomNavigationBloc>().isUpdateProfileMeRefresh = true;
            showSnackBar(context, "msg_profile_update_success".tr());
            context.pop();
          } else if (state is ChangePasswordFailureState) {
            EasyLoading.dismiss();
            if (state.failure is ExceptionFailure) {
              showSnackBar(context, state.failure.props.first.toString());
            } else if (state.failure is NetworkFailure) {
              showSnackBarNoInternet(context);
            }
          }
        },
        builder: (context, state) {
          print('Current state: $state');
          print("Line 77 /////////////////////////////////////////////////");

          if (state is GetSitePreferenceSuccess) {
            sitePreferenceList.clear();
            sitePreferenceList.addAll(state.response);
          }

          return Scaffold(
              appBar: AppBar(
                backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
                leading: IconButton(
                  icon:  Icon(Icons.arrow_back_ios, color: Colors.blue, size: 18),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
                title: Text(
                  'label_header_personal_information'.tr(), // Replace with your actual screen name
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                actions: [ TextButton(
                  onPressed: () {
                    if(_formKey.currentState!.validate()){
                      print("click  validate--> ${firstNameController.text}" );
                      context.read<ProfileBloc>().add(UpdateProfileDetailEvent(
                          ProfileUpdateParams(
                            filesBanner: null,
                            filesProfile:null,
                            firstName: firstNameController.text,
                            lastName: lastNameController.text,
                            userName: userNameController.text,
                            countryName: countryController.text,
                            language: selectedLanguage?.id ?? 1,
                          )
                      ));
                    }

                    print("click-->");
                  },
                  child: Text( 'site_crt_btn_text_update'.tr(),
                      style: TextStyle(
                          color: Colors.blue,
                          fontSize: Theme.of(context).textTheme.labelLarge?.fontSize)),
                )],
                elevation: 4,
                centerTitle: true,
              ),
              body: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: 20, horizontal: 12.0),
                  child: SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          InputTextFormField(
                            controller: firstNameController,
                            hint:  'hint_first_name'.tr(),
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
                            enable: false,
                            hint: 'hint_user_name'.tr(),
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

                          const SizedBox(
                            height: 12,
                          ),
                          DropdownButtonFormField2<String>(
                            isExpanded: true,
                            value: countryList.contains(country) ? country : null,
                            decoration: InputDecoration(
                                filled: true,
                                hintText: "hint_country".tr(),
                                hintStyle: Theme.of(context).inputDecorationTheme.hintStyle),
                            items: countryList.map((item) {
                              return DropdownMenuItem<String>(
                                value: item,
                                child: Text(
                                  item,
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 18,
                                  ),
                                ),
                              );
                            }).toList(),
                            validator: (value) {
                              if (value == null) {
                                return 'valid_msg_select_country'.tr();
                              }
                              return null;
                            },
                            onChanged: (value) {
                              countryController.text = value!;
                              country = value;
                              searchController.text = "";
                            },
                            onSaved: (value) {
                              countryController.text = value!;
                              country = value;
                              searchController.text = "";
                            },
                            autovalidateMode: AutovalidateMode.onUserInteraction,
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
                            dropdownSearchData: DropdownSearchData(
                              searchController: searchController,
                              searchInnerWidgetHeight: 50,
                              searchInnerWidget: Container(
                                height: 50,
                                padding: const EdgeInsets.only(
                                  top: 8,
                                  bottom: 4,
                                  right: 8,
                                  left: 8,
                                ),
                                child: TextFormField(
                                  expands: true,
                                  maxLines: null,
                                  controller: searchController,
                                  decoration: InputDecoration(
                                    isDense: true,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 8,
                                    ),
                                    hintText: 'hint_txt_search'.tr(),
                                    hintStyle: Theme.of(context).inputDecorationTheme.hintStyle,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                ),
                              ),
                              searchMatchFn: (item, searchValue) {
                                return item.value.toString().toLowerCase().contains(searchValue.toLowerCase());
                              },
                            ),
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          if (languages.isNotEmpty)
                            DropdownButtonFormField2<LanguageDataItems>(
                              isExpanded: true,
                              // value: languagesList.contains(language) ? language : "English",
                              autovalidateMode: AutovalidateMode.onUserInteraction,
                              decoration: InputDecoration(
                                  filled: true,
                                  hintText: "hint_language".tr(),
                                  hintStyle: Theme.of(context).inputDecorationTheme.hintStyle),
                              value: selectedLanguage,
                              items: languages.map((language) => DropdownMenuItem<LanguageDataItems>(
                                value: language,
                                child: Text(
                                  language.name?? "",
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 18),
                                ),
                              )).toList(),
                              validator: (value) {
                                if (value == null) {
                                  return 'valid_msg_select_language'.tr();
                                }
                                return null;
                              },
                              onChanged: (LanguageDataItems? value) {
                                // languageController.text = value!;
                                // language = value;
                                setState(() {
                                  selectedLanguage = value;
                                  languageController.text = value?.name ?? '';
                                });
                              },
                              // onSaved: (value) {
                              //   languageController.text = value!;
                              //   language = value;
                              // },
                              onSaved: (LanguageDataItems? value) {
                                if (value != null) {
                                  selectedLanguage=value;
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

                          const SizedBox(
                            height: 12,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ));
        });
  }
}