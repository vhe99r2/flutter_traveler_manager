import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/signup/data/models/primaryUseOfApp/primary_use_of_app_data.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/extension/color_code_extension.dart';
import '../../../../core/util/show_snackbar.dart';
import '../../../../core/util/validation_password_email.dart';
import '../../../../widgets/input_text_form_field.dart';
import '../../../../widgets/intl_phone_field/intl_phone_field.dart';
import '../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../signup/data/models/collectionSize/CollectionSizeItems.dart';
import '../../../signup/data/models/companySize/CompanySizeItems.dart';
import '../../../signup/data/models/yourRole/your_role_items.dart';
import '../../domian/use_case/institute_profile_update_usecase.dart';
import '../bloc/profile_bloc.dart';

class PersonalInformationScreen extends StatefulWidget {
  static const String name = "PersonalInformationScreen";

  const PersonalInformationScreen({super.key});

  @override
  State<PersonalInformationScreen> createState() =>
      _PersonalInformationScreenState();
}

class _PersonalInformationScreenState extends State<PersonalInformationScreen> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController organizationWebsiteController =
      TextEditingController();
  final TextEditingController companySizeController = TextEditingController();
  final TextEditingController organizationCollectionSizeController =
      TextEditingController();
  final TextEditingController primaryUseOfAppController =
      TextEditingController();
  final TextEditingController yourRoleController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final List<CompanySizeItems> organizationSize = [];
  final List<CollectionSizeItems> collectionSize = [];
  final List<PrimaryUseOfAppData> yourRole = [];

  PrimaryUseOfAppData? selectedRoleItems;
  CollectionSizeItems? selectedCollectionItems;
  CompanySizeItems? selectedCompanyItems;
  bool isAnyThingUpdate = false;

  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(GetPrimaryUseOfApp());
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
            BlocConsumer<ProfileBloc, ProfileState>(listener: (context, state) {
          // if (state is ChangePasswordProgress) {
          //   EasyLoading.show(status: "Loading...".tr());
          // }
          if (state is ChangePasswordFailureState) {
            EasyLoading.dismiss();
            print("data-->${state.failure.props.single}");
          } else if (state is UpdateCuratorProfileDetailSuccess) {
            EasyLoading.dismiss();
            context.read<BottomNavigationBloc>().isPageCollectionAddEdit =
                false;
            context.read<BottomNavigationBloc>().isUpdateProfileHomeRefresh =
                true;
            context.read<BottomNavigationBloc>().isUpdateProfileMeRefresh =
                true;
            showSnackBar(context, "msg_profile_update_success".tr());
            context.pop();
          }
        }, builder: (context, state) {
          if (state is ChangePasswordProgress && yourRole.isEmpty) {
            EasyLoading.show(status: 'Loading...'.tr());
          } else if (state is GetPrimaryUseOfAppSuccess) {
            state.primaryUseOfAppResponse.data?.forEach((element) {
              yourRole.add(element);
            });
            context.read<ProfileBloc>().add(GetOrganizationSize());
          } else if (state is GetOrganizationSizeSuccess) {
            organizationSize.addAll(state.companySizeData.items!);
            context.read<ProfileBloc>().add(GetOrganizationCollectionSize());
          } else if (state is GetOrganizationCollectionSizeSuccess) {
            collectionSize.addAll(state.collectionSizeData.items!);
            context.read<ProfileBloc>().add(GetOrganizationDataEvent());
          } else if (state is GetProfileDataState) {
            EasyLoading.dismiss();
            firstNameController.text =
                state.details.organisationDetail!.firstName!;
            lastNameController.text =
                state.details.organisationDetail!.lastName!;
            organizationWebsiteController.text =
                state.details.organisationDetail!.companyWebsite!;
            companyNameController.text =
                state.details.organisationDetail!.companyName!;
            primaryUseOfAppController.text = state
                .details.organisationDetail!.primaryUseOfApp!.id
                .toString();
            for (var element in yourRole) {
              if (element.id ==
                  state.details.organisationDetail!.primaryUseOfApp?.id) {
                selectedRoleItems = element;
                primaryUseOfAppController.text =
                    selectedRoleItems!.id.toString();
              }
            }
            //  selectedRoleItems= state.details.organisationDetail!.primaryUseOfApp;
            companySizeController.text =
                state.details.organisationDetail!.companySize!.id.toString();
            for (var element in organizationSize) {
              if (element.id ==
                  state.details.organisationDetail!.companySize?.id) {
                selectedCompanyItems = element;
              }
            }
            // selectedCompanyItems= state.details.organisationDetail!.companySize;
            organizationCollectionSizeController.text =
                state.details.organisationDetail!.collectionSize!.id.toString();
            for (var element in collectionSize) {
              if (element.id ==
                  state.details.organisationDetail!.collectionSize?.id) {
                selectedCollectionItems = element;
              }
            }
            // selectedCollectionItems= state.details.organisationDetail!.collectionSize;
          } else if (state is ChangePasswordFailureState) {
            if (state.failure is ExceptionFailure) {
              // Handle the failure case
              showSnackBar(context, state.failure.props.first.toString());
            } else if (state.failure is NetworkFailure) {
              showSnackBarNoInternet(context);
            } else {
              showSnackBar(context, state.failure.props.first.toString());
            }
          } else {}

          return Scaffold(
              appBar: AppBar(
                backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
                leading: IconButton(
                  icon: Icon(Icons.arrow_back,
                      color: Theme.of(context).iconTheme.color),
                  onPressed: () {
                    if (isAnyThingUpdate) {
                      EditBackPopUp(context, () {
                        context
                            .read<BottomNavigationBloc>()
                            .isPageCollectionAddEdit = false;
                        context.pop();
                      });
                    } else {
                      context.pop();
                      context
                          .read<BottomNavigationBloc>()
                          .isPageCollectionAddEdit = false;
                    }
                  },
                ),
                title: Text(
                  'label_header_personal_information'
                      .tr(), // Replace with your actual screen name
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      // if(_formKey.currentState!.validate()){
                      print(
                          "click  validate--> ${primaryUseOfAppController.text}");
                      context
                          .read<ProfileBloc>()
                          .add(UpdateCuratorProfile(ProfileUpdateParams(
                            filesBanner: null,
                            filesProfile: null,
                            firstName: firstNameController.text,
                            lastName: lastNameController.text,
                            website: organizationWebsiteController.text,
                            industry: "",
                            companyName: companyNameController.text,
                            companySize: int.parse(
                                companySizeController.text.toString()),
                            organizationCollectionSize: int.parse(
                                organizationCollectionSizeController.text
                                    .toString()),
                            primaryUseOfApp: int.parse(
                                primaryUseOfAppController.text.toString()),
                            roleOfAdmin: 1,
                          )));
                      //}
                    },
                    child: Text('site_crt_btn_text_update'.tr(),
                        style: TextStyle(
                            color: Colors.blue,
                            fontSize: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.fontSize)),
                  )
                ],
                elevation: 0,
                centerTitle: true,
              ),
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 20, horizontal: 12.0),
                  child: SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          InputTextFormField(
                            controller: firstNameController,
                            hint: 'lable_contact_firstName'.tr(),
                            textInputAction: TextInputAction.next,
                            onChange: (String? value) {
                              if (value != null && value.isNotEmpty) {
                                isAnyThingUpdate = true;
                                context
                                    .read<BottomNavigationBloc>()
                                    .isPageCollectionAddEdit = false;
                              }
                            },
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
                            onChange: (String? value) {
                              if (value != null && value.isNotEmpty) {
                                isAnyThingUpdate = true;
                                context
                                    .read<BottomNavigationBloc>()
                                    .isPageCollectionAddEdit = false;
                              }
                            },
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
                            onChange: (String? value) {
                              if (value != null && value.isNotEmpty) {
                                isAnyThingUpdate = true;
                                context
                                    .read<BottomNavigationBloc>()
                                    .isPageCollectionAddEdit = false;
                              }
                            },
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
                              controller: organizationWebsiteController,
                              hint: 'hint_org_website'.tr(),
                              textInputAction: TextInputAction.go,
                              onChange: (String? value) {
                                if (value != null && value.isNotEmpty) {
                                  isAnyThingUpdate = true;
                                  context
                                      .read<BottomNavigationBloc>()
                                      .isPageCollectionAddEdit = false;
                                }
                              },
                              validation: validateWebsite),
                          const SizedBox(
                            height: 12,
                          ),
                          DropdownButtonFormField2<CompanySizeItems>(
                            isExpanded: true,
                            value: selectedCompanyItems,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            decoration: InputDecoration(
                                filled: true,
                                hintText: "hint_org_size".tr(),
                                hintStyle: Theme.of(context)
                                    .inputDecorationTheme
                                    .hintStyle),
                            items: organizationSize
                                .map((item) =>
                                    DropdownMenuItem<CompanySizeItems>(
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
                              isAnyThingUpdate = true;
                              context
                                  .read<BottomNavigationBloc>()
                                  .isPageCollectionAddEdit = true;
                              //Do something when selected item is changed.
                              companySizeController.text = value!.id.toString();
                              // _formKey.currentState!.validate();
                            },
                            onSaved: (value) {
                              isAnyThingUpdate = true;
                              context
                                  .read<BottomNavigationBloc>()
                                  .isPageCollectionAddEdit = true;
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
                          DropdownButtonFormField2<CollectionSizeItems>(
                            isExpanded: true,
                            value: selectedCollectionItems,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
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
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0),
                                        child: Text(
                                          item.name!,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 20),
                                        ),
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
                              isAnyThingUpdate = true;
                              context
                                  .read<BottomNavigationBloc>()
                                  .isPageCollectionAddEdit = true;
                              selectedCollectionItems = value;
                              //Do something when selected item is changed.
                              organizationCollectionSizeController.text =
                                  value!.id.toString();
                              //_formKey.currentState!.validate();
                            },
                            onSaved: (value) {
                              isAnyThingUpdate = true;
                              context
                                  .read<BottomNavigationBloc>()
                                  .isPageCollectionAddEdit = true;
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
                          DropdownButtonFormField2<PrimaryUseOfAppData>(
                            isExpanded: true,
                            value: selectedRoleItems,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            decoration: InputDecoration(
                                filled: true,
                                hintText: "hint_primary_use_app".tr(),
                                hintStyle: Theme.of(context)
                                    .inputDecorationTheme
                                    .hintStyle),
                            items: yourRole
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
                                return 'valid_msg_select_your_role'.tr();
                              }
                              return null;
                            },
                            onChanged: (value) {
                              //Do something when selected item is changed.
                              primaryUseOfAppController.text =
                                  value!.id.toString();
                              selectedRoleItems = value;
                              isAnyThingUpdate = true;
                              context
                                  .read<BottomNavigationBloc>()
                                  .isPageCollectionAddEdit = true;
                            },
                            onSaved: (value) {
                              selectedRoleItems = value!;
                              primaryUseOfAppController.text =
                                  value.id.toString();
                              isAnyThingUpdate = true;
                              context
                                  .read<BottomNavigationBloc>()
                                  .isPageCollectionAddEdit = true;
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
                        ],
                      ),
                    ),
                  ),
                ),
              ));
        }));
  }

  // Widget _buildSkeletonView(BuildContext context) {
  //   return SafeArea(
  //     child: SingleChildScrollView(
  //         child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Padding(
  //           padding: EdgeInsets.only(left: 10, right: 10),
  //           child: Row(
  //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //             children: [
  //               Align(
  //                 alignment: Alignment.centerLeft,
  //                 child: Skeletonizer(
  //                     child: Container(
  //                   height: 30,
  //                   width: 20,
  //                   color: Colors.white,
  //                 )),
  //               ),
  //               Align(
  //                 alignment: Alignment.center,
  //                 child: Skeletonizer(
  //                     child: Text(
  //                   "Personal Information",
  //                   style: TextStyle(fontSize: 22),
  //                 )),
  //               ),
  //               Align(
  //                 alignment: Alignment.centerRight,
  //                 child: Skeletonizer(
  //                     child: Text(
  //                   "Update",
  //                   style: TextStyle(fontSize: 22),
  //                 )),
  //               ),
  //             ],
  //           ),
  //         ),
  //         30.heightBox,
  //         Column(
  //           children: [
  //             Skeletonizer(
  //               child: ListView.builder(
  //                 shrinkWrap: true,
  //                 physics: const NeverScrollableScrollPhysics(),
  //                 itemCount: 8,
  //                 itemBuilder: (context, index) => Column(
  //                   children: [
  //                     Container(
  //                       height: 55,
  //                       width: MediaQuery.of(context).size.width * 0.95,
  //                       color: Colors.white,
  //                     ),
  //                     const SizedBox(height: 10),
  //                   ],
  //                 ),
  //               ),
  //             )
  //           ],
  //         ),
  //       ],
  //     )),
  //   );
  // }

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
}
