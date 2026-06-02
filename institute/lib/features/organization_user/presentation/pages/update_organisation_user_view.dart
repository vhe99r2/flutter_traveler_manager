// import 'dart:io';
// import 'dart:math';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:flutter_image_compress/flutter_image_compress.dart';
// import 'package:go_router/go_router.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:intl/intl.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:tmo_institution/core/error/failures.dart';
// import 'package:tmo_institution/core/extension/color_code_extension.dart';
// import 'package:tmo_institution/core/util/date_utils.dart';
// import 'package:tmo_institution/core/util/show_snackbar.dart';
// import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionDataItems.dart';
// import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleResponse.dart';
// import 'package:tmo_institution/features/organization_roles/presentation/pages/organization_role_screen.dart';
// import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserDataItems.dart';
// import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserDetailResponse.dart';
// import 'package:tmo_institution/features/organization_user/domain/use_cases/create_organization_user_usecase.dart';
// import 'package:tmo_institution/features/organization_user/presentation/bloc/createNewUser/organization_create_new_user_bloc.dart';
// import 'package:tmo_institution/features/organization_user/presentation/bloc/createNewUser/organization_create_new_user_event.dart';
// import 'package:tmo_institution/features/organization_user/presentation/bloc/createNewUser/organization_create_new_user_state.dart';
// import 'package:tmo_institution/widgets/intl_phone_field/intl_phone_field.dart';
// import 'package:tmo_institution/widgets/intl_phone_field/phone_number.dart';
// import 'package:path/path.dart' as path;
//
// import '../../../organization_permission_sets/presentation/pages/organization_permission_screen.dart';
//
// class UpdateOrganizationUserView extends StatefulWidget {
//   static const String name = "UpdateOrganizationUserView";
//   final OrganizationUserDataItems editObj;
//
//   const UpdateOrganizationUserView({super.key, required this.editObj});
//
//   @override
//   State<UpdateOrganizationUserView> createState() => _UpdateOrganizationUserState();
// }
//
// class _UpdateOrganizationUserState extends State<UpdateOrganizationUserView> {
//   final _formKey = GlobalKey<FormState>();
//   Map<String, Map<String, dynamic>> moduleUsers = {};
//   List<ModuleUser> editModuleUsers = [];
//   TextEditingController firstNameController = TextEditingController();
//   TextEditingController lastNameController = TextEditingController();
//   TextEditingController emailController = TextEditingController();
//   TextEditingController contactNumberController = TextEditingController();
//   TextEditingController contactCountryCodeController = TextEditingController();
//   TextEditingController organizationRoleController = TextEditingController();
//   TextEditingController userImageController = TextEditingController();
//   TextEditingController adminRoleController = TextEditingController();
//   TextEditingController startDateController = TextEditingController();
//   TextEditingController endDateController = TextEditingController();
//   DateTime startSelectedDate = DateTime.now();
//   DateTime endSelectedDate = DateTime.now();
//   OrganizationRoleItem? organizationRoleDataItems;
//   OrganizationPermissionDataItems? moduleUser;
//   final ImagePicker _picker = ImagePicker();
//   List<File> selectedImages = [];
//   final FocusNode _nameFocusNode = FocusNode();
//
//   @override
//   void initState() {
//     super.initState();
//     context.read<OrganizationCreateNewUserBloc>().editObj = widget.editObj;
//     context.read<OrganizationCreateNewUserBloc>().add(OrganizationUserDetailGetDataEvent());
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _nameFocusNode.requestFocus();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<OrganizationCreateNewUserBloc, OrganizationCreateNewUserState>(
//       builder: (context, state) {
//         if (state is OrganizationCreateNewUserLoading) {
//           EasyLoading.show(status: 'Loading...'.tr());
//         }
//         return mainUi();
//       },
//       listener: (context, state) {
//         EasyLoading.dismiss();
//         if (state is OrganizationCreateUserDetailSuccess) {
//           setEditData(state.response);
//         } else if (state is UpadteOrganizationUserSuccess) {
//           showSnackBar(context, "user_edited_successfully".tr());
//           context.pop(true);
//         } else if (state is OrganizationCreateNewUserFail) {
//           try {
//             if (state.failure is ExceptionFailure) {
//               showSnackBar(context, state.failure.props.first.toString());
//             } else if (state.failure is NetworkFailure) {
//               showSnackBarNoInternet(context);
//             } else if (state.failure is CacheFailure) {
//               print("CacheFailure no token");
//             }
//           } catch (e) {
//             print("Exception no token");
//           }
//         }
//       },
//     );
//   }
//
//   Widget mainUi() {
//     return SafeArea(
//       child: Form(
//         key: _formKey,
//         child: Container(
//           decoration: BoxDecoration(
//             color: Theme.of(context).appBarTheme.backgroundColor,
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               customHeader(),
//               Padding(
//                 padding: const EdgeInsets.only(left: 20, bottom: 20),
//                 child: Text(
//                   'edit_organization_user'.tr(),
//                   style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 22),
//                 ),
//               ),
//               Expanded(
//                 child: GestureDetector(
//                   onTap: () {
//                     FocusScope.of(context).unfocus();
//                   },
//                   behavior: HitTestBehavior.opaque,
//                   child: SingleChildScrollView(
//                     child: Column(
//                       children: [
//                         buildItem('lable_contact_firstName'.tr(), firstNameController),
//                         buildItem('lable_contact_lastName'.tr(), lastNameController),
//                         Container(
//                           color: Theme.of(context).brightness == Brightness.light
//                               ? HexColor.fromHex("#F0F0F0")
//                               : HexColor.fromHex("#202020"),
//                           padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
//                           child: Row(
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               ConstrainedBox(
//                                 constraints: const BoxConstraints(minWidth: 100),
//                                 child: Text(
//                                   'label_contact_number'.tr(),
//                                   style: TextStyle(
//                                     color: HexColor.fromHex("#8E8E93"),
//                                     fontSize: 15,
//                                     fontFamily: "SF Ui Text",
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 16),
//                               Expanded(
//                                 child: IntlPhoneField(
//                                   controller: contactNumberController,
//                                   decoration: InputDecoration(
//                                     isDense: true,
//                                     contentPadding: const EdgeInsets.only(top: 10),
//                                     fillColor: Colors.transparent,
//                                     filled: true,
//                                     hintText: "label_hint_enter_text_here".tr(),
//                                     hintStyle: TextStyle(
//                                       color: HexColor.fromHex("#8E8E93"),
//                                       fontSize: 16,
//                                       fontFamily: "SF Ui Text",
//                                     ),
//                                     border: InputBorder.none,
//                                     enabledBorder: InputBorder.none,
//                                     focusedBorder: InputBorder.none,
//                                     errorBorder: InputBorder.none,
//                                     disabledBorder: InputBorder.none,
//                                     counterText: '',
//                                   ),
//                                   style: TextStyle(
//                                     fontSize: 15,
//                                     fontFamily: "SF Ui Text",
//                                     color: Theme.of(context).brightness == Brightness.light
//                                         ? Colors.black
//                                         : Colors.white,
//                                   ),
//                                   initialCountryCode: 'IN',
//                                   flagsButtonPadding: const EdgeInsets.only(right: 0),
//                                   dropdownIconPosition: IconPosition.trailing,
//                                   flagsButtonMargin: const EdgeInsets.all(0),
//                                   showCountryFlag: true,
//                                   showDropdownIcon: true,
//                                   onChanged: (phone) {
//                                     if (phone != null) {
//                                       contactCountryCodeController.text = phone.countryCode ?? '';
//                                     }
//                                   },
//                                   validator: (PhoneNumber? phone) {
//                                     if (phone == null || phone.number.isEmpty) {
//                                       return 'validation_message_this_field_cannot_be_empty'.tr();
//                                     }
//                                     return null;
//                                   },
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         buildItem('lable_contact_email'.tr(), emailController),
//                         buildItem(
//                           'organization_roles'.tr(),
//                           organizationRoleController,
//                           isEditable: false,
//                           onTap: () async {
//                             var data = await context.pushNamed(
//                               OrganizationRoleScreen.name,
//                               extra: organizationRoleDataItems,
//                             );
//                             if (data != null) {
//                               organizationRoleDataItems = OrganizationRoleItem.fromJson(data);
//                               organizationRoleController.text = organizationRoleDataItems?.name ?? "";
//                               if (organizationRoleDataItems?.roleOfAdminPermissions != null &&
//                                   organizationRoleDataItems!.roleOfAdminPermissions!.isNotEmpty) {
//                                 final permission = organizationRoleDataItems!.roleOfAdminPermissions!.first;
//                                 moduleUser = OrganizationPermissionDataItems(
//                                   id: permission.organizationMemberRole.id,
//                                   name: permission.organizationMemberRole.name,
//                                 );
//                                 adminRoleController.text = moduleUser?.name ?? "";
//                               }
//                               setState(() {});
//                             }
//                           },
//                           rightArrow: true,
//                         ),
//                         buildItem(
//                           'application_role'.tr(),
//                           adminRoleController,
//                           isEditable: false,
//                           onTap: moduleUser == null
//                               ? () async {
//                             var data = await context.pushNamed(
//                               OrganizationPermissionScreen.name,
//                               extra: moduleUser,
//                             );
//                             if (data != null) {
//                               moduleUser = OrganizationPermissionDataItems.fromJson(data);
//                               adminRoleController.text = moduleUser?.name ?? "";
//                               setState(() {});
//                             }
//                           }
//                               : null,
//                           rightArrow: moduleUser == null,
//                         ),
//                         buildItem(
//                           'label_hint_start_date'.tr(),
//                           startDateController,
//                           isEditable: false,
//                           onTap: () async {
//                             _pickDate(context, startSelectedDate, DateTime(1500), DateTime(2100), (changeDate) {
//                               final DateFormat formatter = DateFormat("dd MMM yyyy");
//                               startDateController.text = formatter.format(changeDate);
//                               startSelectedDate = changeDate;
//                             });
//                           },
//                         ),
//                         buildItem(
//                           'label_hint_end_date'.tr(),
//                           endDateController,
//                           isEditable: false,
//                           isValidationCheck: false,
//                           onTap: () async {
//                             _pickDate(context, endSelectedDate, DateTime(1500), DateTime(2100), (changeDate) {
//                               final DateFormat formatter = DateFormat("dd MMM yyyy");
//                               endDateController.text = formatter.format(changeDate);
//                               endSelectedDate = changeDate;
//                             });
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget customHeader() {
//     return SizedBox(
//       height: 54,
//       child: Stack(
//         children: [
//           SizedBox(
//             width: 80,
//             child: TextButton(
//               onPressed: () {
//                 context.pop();
//               },
//               child: Stack(
//                 alignment: Alignment.centerLeft,
//                 children: [
//                   const Positioned(
//                     left: 0,
//                     child: Icon(
//                       Icons.arrow_back_ios,
//                       color: Colors.blue,
//                       size: 18,
//                     ),
//                   ),
//                   Positioned(
//                     left: 14,
//                     child: Text(
//                       'btn_text_back'.tr(),
//                       style: const TextStyle(
//                         color: Colors.blue,
//                         fontSize: 18,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Align(
//             alignment: Alignment.centerRight,
//             child: Padding(
//               padding: const EdgeInsets.only(right: 10),
//               child: TextButton(
//                 onPressed: () {
//                   if (_formKey.currentState!.validate()) {
//                     if (endDateController.text.isNotEmpty && endSelectedDate.isBefore(startSelectedDate)) {
//                       showSnackBar(context, "validation_message_end_date_greater_than_start_date".tr());
//                       return;
//                     }
//                     String formattedStartDate = DateFormat('dd-MM-yyyy').format(startSelectedDate);
//                     String? formattedEndDate;
//                     if (endDateController.text.isNotEmpty) {
//                       formattedEndDate = DateFormat('dd-MM-yyyy').format(endSelectedDate);
//                     }
//                     var updateOrganizationUserParams = CreateOrganizationUserParams(
//                       firstName: firstNameController.text,
//                       lastName: lastNameController.text,
//                       email: emailController.text,
//                       contactNumber: contactNumberController.text,
//                       contactCountryCode: contactCountryCodeController.text.replaceFirst('+', ''),
//                       startDate: formattedStartDate,
//                       endDate: formattedEndDate ?? "",
//                       roleOfAdmin: organizationRoleDataItems?.id ?? 0,
//                       organizationMemberRoleId: moduleUser?.id ?? 0,
//                       files: selectedImages,
//                     );
//                     context.read<OrganizationCreateNewUserBloc>().add(
//                       UpdateOrganizationUserEvent(
//                         updateOrganizationUserParams,
//                         widget.editObj.id?.toInt() ?? 0,
//                       ),
//                     );
//                   }
//                 },
//                 child: Text(
//                   'site_crt_btn_text_update'.tr(),
//                   style: TextStyle(
//                     color: Colors.blue,
//                     fontSize: Theme.of(context).textTheme.labelLarge?.fontSize,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget buildItem(String title, TextEditingController editingController,
//       {bool isEditable = true,
//         VoidCallback? onTap,
//         bool isValidationCheck = true,
//         bool showHintText = true,
//         int maxLines = 1,
//         int maxLength = 75,
//         bool rightArrow = false}) {
//     final bool isLightMode = Theme.of(context).brightness == Brightness.light;
//
//     return GestureDetector(
//       onTap: isEditable ? null : onTap,
//       behavior: HitTestBehavior.opaque,
//       child: Column(
//         children: [
//           const SizedBox(height: 2),
//           Container(
//             color: isLightMode
//                 ? HexColor.fromHex("#F0F0F0")
//                 : HexColor.fromHex("#202020"),
//             padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 ConstrainedBox(
//                   constraints: const BoxConstraints(minWidth: 100),
//                   child: Text(
//                     title,
//                     style: TextStyle(
//                       color: HexColor.fromHex("#8E8E93"),
//                       fontSize: 15,
//                       fontFamily: "SF Ui Text",
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: isEditable ? null : onTap,
//                     child: AbsorbPointer(
//                       absorbing: !isEditable,
//                       child: TextFormField(
//                         maxLines: maxLines,
//                         style: TextStyle(
//                           fontSize: 16,
//                           color: isLightMode ? Colors.black : Colors.white,
//                         ),
//                         controller: editingController,
//                         maxLength: isEditable ? maxLength : 150,
//                         autovalidateMode: AutovalidateMode.onUserInteraction,
//                         decoration: InputDecoration(
//                           contentPadding: const EdgeInsets.all(0.0),
//                           isDense: true,
//                           fillColor: Colors.transparent,
//                           filled: true,
//                           hintText: showHintText
//                               ? isEditable
//                               ? "label_hint_enter_text_here".tr()
//                               : "${"select".tr()} $title"
//                               : "",
//                           hintStyle: TextStyle(
//                             color: HexColor.fromHex("#8E8E93"),
//                             fontSize: 15,
//                             fontFamily: "SF Ui Text",
//                           ),
//                           border: InputBorder.none,
//                           enabledBorder: InputBorder.none,
//                           focusedBorder: InputBorder.none,
//                           errorBorder: InputBorder.none,
//                           disabledBorder: InputBorder.none,
//                           counterText: '',
//                         ),
//                         validator: (String? value) {
//                           if (isValidationCheck) {
//                             if (value == null || value.trim().isEmpty) {
//                               return 'validation_message_this_field_cannot_be_empty'.tr();
//                             }
//                           }
//                           return null;
//                         },
//                         onTapOutside: (PointerDownEvent event) {
//                           FocusManager.instance.primaryFocus?.unfocus();
//                         },
//                         readOnly: !isEditable,
//                       ),
//                     ),
//                   ),
//                 ),
//                 if (rightArrow)
//                   Icon(
//                     size: 18,
//                     Icons.arrow_forward_ios,
//                     color: Theme.of(context).iconTheme.color,
//                   )
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void setEditData(OrganizationUserDetaildata? response) {
//     firstNameController.text = response?.name?.split(' ').first ?? "";
//     lastNameController.text = response?.name?.split(' ').last ?? "";
//     emailController.text = response?.description ?? "";
//     editModuleUsers = response?.moduleUsers ?? [];
//   }
//
//   Future<DateTime?> _pickDate(
//       BuildContext context,
//       DateTime selectedDate,
//       DateTime firstDate,
//       DateTime lastDate,
//       ValueChanged<DateTime> onDateChanged) async {
//     var pickedDate = await DateUtil.showCustomDatePicker(
//       context,
//       initialDateStr: selectedDate.toString(),
//     );
//     if (pickedDate != null && pickedDate != selectedDate) {
//       onDateChanged(pickedDate);
//     }
//     return null;
//   }
//
//   Future<void> _pickFromGallery({limit = 1}) async {
//     List<XFile>? pickedFiles;
//     if (limit == 1) {
//       final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
//       if (pickedFile != null) {
//         pickedFiles = [pickedFile];
//       }
//     } else {
//       pickedFiles = await _picker.pickMultiImage(limit: limit);
//     }
//     if (pickedFiles == null || pickedFiles.isEmpty) {
//       return;
//     }
//     List<File> selectedAssets = pickedFiles.map((pickedFile) => File(pickedFile.path)).toList();
//     List<File> fileFutures = await Future.wait(
//       selectedAssets.map((asset) async {
//         return compressImage(filePath: asset.path);
//       }).toList(),
//     );
//     if (mounted) {
//       setState(() {
//         selectedImages = fileFutures;
//         userImageController.text = selectedImages.isEmpty ? "" : "1 ${"image".tr()}";
//       });
//     }
//   }
//
//   Future<void> _pickFromCamera() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       File image = File(pickedFile.path);
//       File compressedImage = await compressImage(filePath: image.path);
//       if (mounted) {
//         setState(() {
//           selectedImages = [compressedImage];
//           userImageController.text = selectedImages.isEmpty ? "" : "1 ${"image".tr()}";
//         });
//       }
//     }
//   }
//
//   Future<File> compressImage({
//     required String filePath,
//     int maxFileSizeMB = 2,
//     int initialQuality = 90,
//   }) async {
//     File file = File(filePath);
//     int quality = initialQuality;
//     File? compressedFile = file;
//     final dir = await getTemporaryDirectory();
//     final timestamp = DateTime.now().millisecondsSinceEpoch;
//     final randomString = Random().nextInt(10000);
//     final targetPath = path.join(dir.absolute.path, "temp_compressed_$timestamp$randomString.jpg");
//     while (compressedFile!.lengthSync() > maxFileSizeMB * 1024 * 1024 && quality > 0) {
//       compressedFile = File((await FlutterImageCompress.compressAndGetFile(
//         file.path,
//         targetPath,
//         quality: quality,
//       ))!.path);
//       quality -= 10;
//     }
//     return compressedFile;
//   }
//
//   Future<void> _pickFile() async {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['png', 'jpg', 'jpeg', 'gif', 'bmp', 'webp', 'tiff', 'heic'],
//     );
//     if (result != null) {
//       File file = await compressImage(filePath: result.files.single.path!);
//       if (mounted) {
//         setState(() {
//           selectedImages = [file];
//           userImageController.text = selectedImages.isEmpty ? "" : "1 ${"image".tr()}";
//         });
//       }
//     }
//   }
//
//   void _showActionSheet(BuildContext context) {
//     showCupertinoModalPopup(
//       context: context,
//       builder: (BuildContext context) => CupertinoActionSheet(
//         title: Text('alt_dlg_select_option'.tr()),
//         actions: <CupertinoActionSheetAction>[
//           CupertinoActionSheetAction(
//             onPressed: () {
//               Navigator.pop(context);
//               _pickFromGallery(limit: 1);
//             },
//             child: Text('alt_dlg_photo_library'.tr()),
//           ),
//           CupertinoActionSheetAction(
//             onPressed: () {
//               Navigator.pop(context);
//               _pickFromCamera();
//             },
//             child: Text('alt_dlg_take_a_photo'.tr()),
//           ),
//           CupertinoActionSheetAction(
//             onPressed: () {
//               Navigator.pop(context);
//               _pickFile();
//             },
//             child: Text('alt_dlg_select_file'.tr()),
//           ),
//         ],
//         cancelButton: CupertinoActionSheetAction(
//           isDefaultAction: true,
//           onPressed: () {
//             Navigator.pop(context);
//           },
//           child: Text('cancel'.tr()),
//         ),
//       ),
//     );
//   }
// }