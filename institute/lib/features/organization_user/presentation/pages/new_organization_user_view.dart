import 'dart:io';
import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/core/util/date_utils.dart';
import 'package:tmo_institution/core/util/show_snackbar.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionDataItems.dart';
import 'package:tmo_institution/features/organization_permission_sets/presentation/pages/organization_permission_screen.dart';
import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleResponse.dart';
import 'package:tmo_institution/features/organization_roles/data/models/new/OrganizationRoleDataItems.dart';
import 'package:tmo_institution/features/organization_roles/presentation/pages/organization_role_screen.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserDataItems.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserDetailResponse.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/create_organization_user_usecase.dart';
import 'package:path/path.dart' as path;
import '../../../../widgets/intl_phone_field/intl_phone_field.dart';
import '../../../../widgets/intl_phone_field/phone_number.dart';
import '../../data/models/OrganisationUserDataResponse.dart';
import '../../data/models/OrganizationUserResponse.dart';
import '../bloc/createNewUser/organization_create_new_user_bloc.dart';
import '../bloc/createNewUser/organization_create_new_user_event.dart';
import '../bloc/createNewUser/organization_create_new_user_state.dart';

class NewOrganizationUserView extends StatefulWidget {
  static const String name = "NewOrganizationUserView";
  const NewOrganizationUserView({super.key});

  @override
  State<NewOrganizationUserView> createState() => _NewOrganizationUserState();
}

class _NewOrganizationUserState extends State<NewOrganizationUserView> {
  // Form key to handle validation
  final _formKey = GlobalKey<FormState>();
  OrganizationUserItem? editObj;
  Map<String, Map<String, dynamic>> moduleUsers = {};
  List<ModuleUser> editModuleUsers = [];
  TextEditingController nameController = TextEditingController();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController contactNumberController = TextEditingController();
  TextEditingController contactCountryCodeController = TextEditingController();
  TextEditingController organizationRoleController = TextEditingController();
  TextEditingController userImageController = TextEditingController();
  TextEditingController adminRoleController = TextEditingController();

  TextEditingController startDateController = TextEditingController();
  DateTime startSelectedDate = DateTime.now();

  TextEditingController endDateController = TextEditingController();
  DateTime endSelectedDate = DateTime.now();
  String? endDateIsoValue;
  String? startDateIsoValue;
  TextEditingController loginEmailController = TextEditingController();
  final FocusNode _phoneFocusNode = FocusNode();
  OrganizationRoleDataItems? organizationRoleDataItems;
  OrganizationPermissionDataItems? moduleUser;
  final ImagePicker _picker = ImagePicker();
  List<File> selectedImages = [];
  int roleOfAdminId = 0;

// FocusNode for the Name TextFormField
  final FocusNode _nameFocusNode = FocusNode();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    editObj = context.read<OrganizationCreateNewUserBloc>().editObj;
    print("User id----${editObj?.id}   ${editObj?.firstName}");
    if (editObj != null) {
     // _populateFormFields(editObj!);
      context.read<OrganizationCreateNewUserBloc>().add(OrganizationUserDetailGetDataEvent());
    }
    // Request focus on the name text field when the popup opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _nameFocusNode.requestFocus();
    });
  }


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationCreateNewUserBloc,
        OrganizationCreateNewUserState>(builder: (context, state) {
      if (state is OrganizationCreateNewUserLoading) {
        EasyLoading.show(status: 'Loading...'.tr());
      }
      return mainUi();
    }, listener: (context, state) {
      EasyLoading.dismiss();
      if (state is OrganizationCreateUserDetailSuccess) {
        setEditData(state.response);
      } else if (state is CreateOrganizationUserSuccess) {
        // Show success message from server

        showSnackBar(context, "Created successfully");
        // Pop back with the created data
        // context.pop(state.createdData);
        goBack();
      } else if (state is UpadteOrganizationUserSuccess) {
        // EasyLoading.dismiss();
        print("Undert the UpadteOrganizationUserSuccess in code");
        showSnackBar(context, "Updated Successfully");
        goBack();
      } else if(state is ResendOrgUserLoginEmailSuccess){
        showSnackBar(context, "Email sent successfully");
        goBack();
      }


      else if (state is OrganizationCreateNewUserFail) {
        EasyLoading.dismiss();
        print(state.failure.toString());
        print(state.failure.props.first.toString());
        if(state.failure.props.first.toString().contains("Something went wrong.")){
          showSnackBar(context, "Updated Successfully");
          goBack();
        }
        try {
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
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

  goBack() {
    context.pop(true);
  }

  mainUi() {
    final bool isEditMode = editObj != null;
    return SafeArea(
      child: Form(
        key: _formKey,
        child: Container(
          decoration: BoxDecoration(
              color: Theme.of(context).appBarTheme.backgroundColor),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            customHeader(),
            Padding(
              padding: const EdgeInsets.only(left: 20, bottom: 20),
              child: Text(
                  (editObj == null)
                      ? 'new_organization_user'.tr()
                      : 'edit_organization_user'.tr(),
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontSize: 22)),
            ),
            Expanded(
                child: GestureDetector(
              onTap: () {
                // This will dismiss the keyboard when tapping outside
                FocusScope.of(context).unfocus();
              },
              behavior: HitTestBehavior.opaque,
              child: SingleChildScrollView(
                child: Column(children: [
                  Column(
                    children: [
                      buildItem(
                          'lable_contact_firstName'.tr(), firstNameController, isEditMode: isEditMode),
                      buildItem(
                          'lable_contact_lastName'.tr(), lastNameController, isEditMode: isEditMode),
                      SizedBox(
                        height: 2,
                      ),
                      Container(
                        color: Theme.of(context).brightness == Brightness.light
                            ? HexColor.fromHex("#F0F0F0")
                            : HexColor.fromHex("#202020"),
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ConstrainedBox(
                              constraints: const BoxConstraints(minWidth: 100),
                              child: Text(
                                'label_contact_number'.tr(),
                                style: TextStyle(
                                  color: HexColor.fromHex("#8E8E93"),
                                  fontSize: 15,
                                  fontFamily: "SF Ui Text",
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: AbsorbPointer(
                              absorbing: isEditMode,
                              child: IntlPhoneField(
                                controller: contactNumberController,
                                decoration: InputDecoration(
                                  isDense: true,
                                  contentPadding: const EdgeInsets.only(
                                      top: 10), // Padding only from top
                                  fillColor: Colors.transparent,
                                  filled: true,
                                  hintText: "label_hint_enter_text_here".tr(),
                                  hintStyle: TextStyle(
                                    color: HexColor.fromHex("#8E8E93"),
                                    fontSize: 16,
                                    fontFamily: "SF Ui Text",
                                  ),
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  errorBorder: InputBorder.none,
                                  disabledBorder: InputBorder.none,
                                  counterText: '',
                                ),
                                style: TextStyle(
                                  fontSize: 15,
                                  fontFamily: "SF Ui Text",
                                  color: Theme.of(context).brightness ==
                                          Brightness.light
                                      ? Colors.black
                                      : Colors.white,
                                ),
                                initialCountryCode: 'US',
                                flagsButtonPadding:
                                    const EdgeInsets.only(right: 0),
                                dropdownIconPosition: IconPosition.trailing,
                                flagsButtonMargin: const EdgeInsets.all(0),
                                showCountryFlag: true,
                                showDropdownIcon: true,
                                onChanged: (phone) {
                                  if (phone != null) {
                                    contactCountryCodeController.text = phone.countryCode ?? '';
                                    print(phone.completeNumber);
                                  }
                                },
                                validator: (PhoneNumber? phone) {
                                  if (phone == null || phone.number.isEmpty) {
                                    return 'validation_message_this_field_cannot_be_empty'.tr();
                                  }
                                  return null;
                                },
                              ),
                            )
                            )
                          ],
                        ),
                      ),

                      buildItem('lable_contact_email'.tr(), emailController, isEditMode: isEditMode),
                      buildItem(
                          'organization_roles'.tr(), organizationRoleController,
                          isEditMode: isEditMode,
                          isEditable: false, onTap: () async {
                        var data = await context.pushNamed(
                            OrganizationRoleScreen.name,
                            extra: organizationRoleDataItems);

                        if (data != null) {
                          organizationRoleDataItems = OrganizationRoleDataItems.fromJson(data);
                          organizationRoleController.text =
                              organizationRoleDataItems?.name ?? "";

                          if (organizationRoleDataItems
                                      ?.roleOfAdminPermissions !=
                                  null &&
                              organizationRoleDataItems!
                                  .roleOfAdminPermissions!.isNotEmpty) {
                            final permission = organizationRoleDataItems!
                                .roleOfAdminPermissions!.first;
                            adminRoleController.text =permission.organizationMemberRoles?.name ?? "";
                          roleOfAdminId=permission.organizationMemberRoles?.id?.toInt()??0;
                           }

                          setState(() {});
                        }
                      }, rightArrow: true),
                      buildItem(
                        'application_role'.tr(),
                        adminRoleController,
                        isEditMode: isEditMode,
                        isEditable: false, // Always non-editable
                        onTap: moduleUser == null
                            ? () async {
                                var data = await context.pushNamed(
                                  OrganizationPermissionScreen.name,
                                  extra: moduleUser,
                                );
                                if (data != null) {
                                  moduleUser =
                                      OrganizationPermissionDataItems.fromJson(
                                          data);
                                  adminRoleController.text = moduleUser?.name ?? "";
                                  setState(() {});
                                }
                              }
                            : null, // Disable tap if moduleUser is already set
                        rightArrow: moduleUser ==
                            null, // Show arrow only if no moduleUser is set
                      ),
                      buildItem(
                        'label_hint_start_date'.tr(),
                        startDateController,
                        isEditMode: isEditMode,
                        isEditable: false,
                        onTap: () async {
                          _pickDate(context, startSelectedDate, DateTime(1500),
                              DateTime(2100), (changeDate) {
                            // UI display format
                            final displayFormatter = DateFormat("dd MMM yyyy");
                            startDateController.text = displayFormatter.format(changeDate);

                            // ISO 8601 format: "2025-07-30T00:00:00.000"
                            final isoDate = DateTime(
                                  changeDate.year,
                                  changeDate.month,
                                  changeDate.day,
                                  0, 0, 0, 0,
                                ).toIso8601String() +
                                'Z';

                            startSelectedDate = changeDate;
                            startDateIsoValue = isoDate;
                          });
                        },
                      ),
                      buildItem(
                        'label_hint_end_date'.tr(),
                        endDateController,
                        isEditMode: isEditMode,
                        isEditable: false,
                        isValidationCheck: false,
                        onTap: () async {
                          _pickDate(context, endSelectedDate, DateTime(1500),
                              DateTime(2100), (changeDate) {
                            // UI display format
                            final displayFormatter = DateFormat("dd MMM yyyy");
                            endDateController.text = displayFormatter.format(changeDate);

                            // ISO 8601 format: "2025-07-30T00:00:00.000"
                            final isoDate = DateTime(
                                  changeDate.year,
                                  changeDate.month,
                                  changeDate.day,
                                  0, 0, 0, 0,
                                ).toIso8601String() +
                                'Z';

                            endSelectedDate = changeDate;
                            endDateIsoValue = isoDate;
                          });
                        },
                      ),
                     if(editObj!=null)
                       buildItemWithResend('Login Email', loginEmailController,onResendTap:(){
                         resendEmail(editObj?.user?.id??0);
                      } ),
                    ],
                  ),
                ]),
              ),
            ))
          ]),
        ),
      ),
    );
  }

  Widget customHeader() {
    return SizedBox(
      height: 54,
      child: Stack(
        // Aligns "Cancel" and "Done"
        children: [
          SizedBox(
            width: 80,
            child: TextButton(
                onPressed: () {
                  context.pop(); // Pop the current view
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
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: TextButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    if (endDateController.text.isNotEmpty && endSelectedDate.isBefore(startSelectedDate)) {
                      showSnackBar(
                          context,
                          "validation_message_end_date_greater_than_start_date".tr());
                      return;
                    }
                    String formattedStartDate = DateFormat('dd-MM-yyyy').format(startSelectedDate);
                    // String formattedEndDate =
                    // DateFormat('dd-MM-yyyy').format(endSelectedDate);
                    String? formattedEndDate;
                    if (endDateController.text.isNotEmpty) {
                      formattedEndDate = DateFormat('dd-MM-yyyy').format(endSelectedDate);
                    }
                    var createOrganizationUserParams =
                        CreateOrganizationUserParams(
                            firstName: firstNameController.text,
                            lastName: lastNameController.text,
                            email: emailController.text,
                            contactNumber: contactNumberController.text,
                            contactCountryCode: contactCountryCodeController.text.replaceFirst('+', ''),
                            // startDate: formattedStartDate,
                            // endDate: formattedEndDate ?? "",
                            startDate: startDateIsoValue ?? "",
                            endDate: endDateIsoValue ?? "",
                            roleOfAdmin: organizationRoleDataItems?.id?.toInt()??0,
                            organizationMemberRoleId:roleOfAdminId,
                            files: selectedImages);
                    if (editObj == null) {
                      context.read<OrganizationCreateNewUserBloc>().add(CreateOrganizationUserEvent(createOrganizationUserParams));
                    } else {
                      context.read<OrganizationCreateNewUserBloc>().add(
                          UpdateOrganizationUserEvent(
                              createOrganizationUserParams,
                              editObj!.id?.toInt() ?? 0));
                    }
                  }
                },
                child: Text(
                    (editObj == null)
                        ? 'btn_save'.tr()
                        : 'site_crt_btn_text_update'.tr(),
                    style: TextStyle(
                        color: Colors.blue,
                        fontSize: Theme.of(context).textTheme.labelLarge?.fontSize)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildItem(String title, TextEditingController editingController,
      {bool isEditable = true,
        bool isEditMode = false,  // Add this parameter
        VoidCallback? onTap,
        bool isValidationCheck = true,
        bool showHintText = true,
        int maxLines = 1,
        int maxLength = 75,
        bool rightArrow = false}) {

    // Determine if the field should be editable
    final bool shouldBeEditable = !isEditMode ||
        title == 'lable_contact_firstName'.tr() ||
        title == 'lable_contact_lastName'.tr() ||
        title == 'organization_roles'.tr() ||
        title == 'label_hint_start_date'.tr() ||
        title == 'label_hint_end_date'.tr();

    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return GestureDetector(
      onTap: shouldBeEditable ? (isEditable ? null : onTap) : null,
      behavior: HitTestBehavior.opaque,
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
                  constraints: const BoxConstraints(minWidth: 100),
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
                    onTap: shouldBeEditable ? (isEditable ? null : onTap) : null,
                    child: AbsorbPointer(
                      absorbing: !shouldBeEditable || !isEditable,
                      child: TextFormField(
                        maxLines: maxLines,
                        style: TextStyle(
                          fontSize: 16,
                          color: isLightMode ? Colors.black : Colors.white,
                        ),
                        controller: editingController,
                        maxLength: isEditable ? maxLength : 150,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(0.0),
                          isDense: true,
                          fillColor: Colors.transparent,
                          filled: true,
                          hintText: showHintText
                              ? isEditable
                              ? "label_hint_enter_text_here".tr()
                              : "${"select".tr()} $title"
                              : "",
                          hintStyle: TextStyle(
                            color: HexColor.fromHex("#8E8E93"),
                            fontSize: 15,
                            fontFamily: "SF Ui Text",
                          ),
                          border: InputBorder.none,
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
                        readOnly: !shouldBeEditable || !isEditable,
                      ),
                    ),
                  ),
                ),
                if (rightArrow && shouldBeEditable)
                  Icon(
                    size: 18,
                    Icons.arrow_forward_ios,
                    color: Theme.of(context).iconTheme.color,
                  )
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget buildItemWithResend(
      String title,
      TextEditingController editingController, {
        bool showHintText = true,
        VoidCallback? onResendTap,
      }) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    final String value = editingController.text;
    final bool hasText = value.trim().isNotEmpty;

    return Column(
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
              // Left label
              ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 100),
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

              // Center text (replacing TextFormField)
              Expanded(
                child: Text(
                  hasText
                      ? value
                      : (showHintText ? "label_hint_enter_text_here".tr() : ""),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    color: hasText
                        ? (isLightMode ? Colors.black : Colors.white)
                        : HexColor.fromHex("#8E8E93"),
                  ),
                ),
              ),

              // Right side "Resend" (clickable)
              if (onResendTap != null)
                GestureDetector(
                  onTap: onResendTap,
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text(
                      "resend".tr(), // or "Resend".tr()
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }


  setEditData(SingleOrganizationUserResponse? response) {
    firstNameController.text = response?.data.firstName ?? "";
    lastNameController.text = response?.data?.lastName ?? "";
    emailController.text = response?.data?.user?.email ?? '';
    contactNumberController.text = response?.data?.contactNumber ?? '';
    contactCountryCodeController.text =
        response?.data.contactCountryCode ?? '';
    if(response?.data.lastEmailSent != null){
      String dateSentEmail=DateUtil.formatDateWithYYYYMMDD(response?.data.lastEmailSent??"");
      loginEmailController.text="Sent $dateSentEmail";
    }else{
      loginEmailController.text="Sent 20XX-xx-xx";
    }


    // Parse dates if they exist
    if (response?.data?.startDate != null) {
      startSelectedDate = DateTime.parse(response!.data.startDate!);
      startDateController.text = DateFormat("dd MMM yyyy").format(startSelectedDate);
      startDateIsoValue = DateTime(
        startSelectedDate.year,
        startSelectedDate.month,
        startSelectedDate.day,
        0, 0, 0, 0,
      ).toIso8601String() + 'Z';
    }

    if (response?.data?.endDate != null) {
      endSelectedDate = DateTime.parse(response!.data.endDate!);
      endDateController.text = DateFormat("dd MMM yyyy").format(endSelectedDate);
      endDateIsoValue = DateTime(
        endSelectedDate.year,
        endSelectedDate.month,
        endSelectedDate.day,
        0, 0, 0, 0,
      ).toIso8601String() + 'Z';
    }

    // Set organization role if exists
    if (response?.data?.organizationMemberRoles != null) {
      organizationRoleDataItems = response?.data?.organizationMemberRoles;
      organizationRoleController.text =
          response?.data?.organizationMemberRoles!.name ?? '';
      // Optionally set moduleUser as well if needed
      var orgData=response?.data?.organizationMemberRoles?.roleOfAdminPermissions?.first;
      adminRoleController.text = orgData?.organizationMemberRoles?.name ?? '';
      roleOfAdminId=orgData?.organizationMemberRoles?.id?.toInt()??0;
    }
  }

  Future<DateTime?> _pickDate(
      BuildContext context,
      DateTime selectedDate,
      DateTime firstDate,
      DateTime lastDate,
      ValueChanged<DateTime> onDateChanged) async {
    var pickedDate = await DateUtil.showCustomDatePicker(context,
        initialDateStr:
            (selectedDate == null) ? null : selectedDate.toString());
    if (pickedDate != null && pickedDate != selectedDate) {
      onDateChanged(pickedDate); // Notify parent of the new date
    }
    return null;
  }

  // Function to pick images from gallery
  Future<void> _pickFromGallery({limit = 1}) async {
    List<XFile>? pickedFiles;

    if (limit == 1) {
      // Single image picker
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        pickedFiles = [pickedFile]; // Convert to list for uniformity
      }
    } else {
      // Multi-image picker
      pickedFiles = await _picker.pickMultiImage(limit: limit);
    }

    if (pickedFiles == null || pickedFiles.isEmpty) {
      return; // User cancelled or no image selected
    }

    List<File> selectedAssets =
        pickedFiles.map((pickedFile) => File(pickedFile.path)).toList();

    List<File> fileFutures = await Future.wait(
      selectedAssets.map((asset) async {
        return compressImage(filePath: asset.path);
      }).toList(),
    );

    if (mounted) {
      setState(() {});

      selectedImages = fileFutures;
      userImageController.text =
          selectedImages.isEmpty ? "" : "1 ${"image".tr()}";
    }
  }

  // Function to take a photo using the camera
  Future<void> _pickFromCamera() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      File image = File(pickedFile.path);
      File compressedImage = await compressImage(filePath: image.path);

      if (mounted) {
        setState(() {});

        selectedImages = [compressedImage];
        userImageController.text =
            selectedImages.isEmpty ? "" : "1 ${"image".tr()}";
      }
    }
  }

  Future<File> compressImage({
    required String filePath,
    int maxFileSizeMB = 2,
    int initialQuality = 90,
  }) async {
    File file = File(filePath);

    // Start compression with initial quality
    int quality = initialQuality;
    File? compressedFile = file;

    // Create a temporary file path for the compressed image with a unique name
    final dir = await getTemporaryDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch; // Unique timestamp
    final randomString = Random().nextInt(10000); // Optional randomness
    final targetPath = path.join(
        dir.absolute.path, "temp_compressed_$timestamp$randomString.jpg");

    // Compress until the file is less than the max file size or quality is too low
    while (compressedFile!.lengthSync() > maxFileSizeMB * 1024 * 1024 &&
        quality > 0) {
      compressedFile = File((await FlutterImageCompress.compressAndGetFile(
        file.path,
        targetPath,
        quality: quality,
      ))!
          .path);
      // Decrease quality for next attempt if needed
      quality -= 10;
    }

    return compressedFile;
  }

  // Function to pick a file
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom, // Restrict to custom file types
      allowedExtensions: [
        'png',
        'jpg',
        'jpeg',
        'gif',
        'bmp',
        'webp',
        'tiff',
        'heic'
      ], // Allow only PDF files
    );

    if (result != null) {
      File file = await compressImage(filePath: result.files.single.path!);
      if (mounted) {
        setState(() {});

        selectedImages = [file];
        userImageController.text =
            selectedImages.isEmpty ? "" : "1 ${"image".tr()}";
      }
    }
  }

  void resendEmail(int staffId){
    context.read<OrganizationCreateNewUserBloc>().add(ResendOrgUserLoginEmailEvent(staffId));
  }
}
