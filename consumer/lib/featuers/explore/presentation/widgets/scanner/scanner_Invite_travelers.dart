import 'package:dartz/dartz_unsafe.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/constant/images.dart';
import 'package:tmo/core/extension/number_extension.dart';
import 'package:tmo/core/util/show_snackbar.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_invite_enmail_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/get_invite_qr_use_case.dart';
import 'package:tmo/featuers/explore/presentation/widgets/scanner/scanner_check_invitations_direction.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../widgets/intl_phone_field/intl_phone_field.dart';
import '../../../../../widgets/intl_phone_field/phone_number.dart' as intl;
import '../../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../data/models/invite_site_contact/Invite_site_contact_data.dart';
import '../../../domain/use_cases/get_near_by_sites_use_case.dart';
import '../../bloc/bottom_sheet/traveller_dialog_bloc.dart';
import '../../bloc/explore_bloc.dart' as explore_bloc;
import 'common_segment_control.dart';

class ScannerInviteTravelers extends StatefulWidget {
  final TmoSiteNearByItems data;
  final List<Map<String, String>> otherData;
  final String? userEmail;

  const ScannerInviteTravelers(
      {super.key, required this.data, required this.otherData, this.userEmail});

  @override
  State<ScannerInviteTravelers> createState() => _ScannerInviteTravelersState();
}

class _ScannerInviteTravelersState extends State<ScannerInviteTravelers> {
  int _selectedSegment = 0;
  int adultNumberOfFields = 0;
  int childrenNumberOfFields = 0;
  late List<TextEditingController> adultTextControllers;
  late List<TextEditingController> childrenTextControllers;

  bool isInviteByPhoneOrEmail = false;
  final _formKey = GlobalKey<FormState>();
  var qrURl = "";
  var qrURlChild = "";
  int ticketId=0;
  
  Set<int> sentAdultInviteIndexes = <int>{};
  Set<int> sentChildInviteIndexes = <int>{};
  List<InviteSiteContactData> sentAdultInvitedUsers = [];
  List<InviteSiteContactData> sentChildInvitedUsers = [];

  String encriptedSiteId="";
  String siteName="";
  int _filledAdultFields = 0;
  int _filledChildFields = 0;
  num remainingAdults = 0;
  num remainingChildrens = 0;

  // Global phone number regex (7-15 digits, optional + prefix)
  final RegExp globalPhoneRegExp = RegExp(r'^\+?[0-9]{7,15}$');

  @override
  void initState() {
    super.initState();
    siteName = widget.data.photoAlbumName ?? "";
    adultNumberOfFields = int.tryParse(widget.otherData[0]['adult'] ?? '0') ?? 0;
    childrenNumberOfFields = int.tryParse(widget.otherData[1]['children'] ?? '0') ?? 0;

    adultTextControllers = List.generate(adultNumberOfFields, (index) {
      if (index == 0 && widget.userEmail != null) {
        return TextEditingController(text: widget.userEmail);
      }
      return TextEditingController();
    });

    childrenTextControllers = List.generate(
        childrenNumberOfFields, (index) => TextEditingController());
    
    updateFilledFieldsCount();
    ticketId = int.parse(widget.otherData[4]['ticketId'] ?? "0");
    
    context.read<TravellerDialogBloc>().add(GetInviteTmoQrEvent(InviteTmoQrParams(
      tmoSiteId: widget.data.tmoSiteId ?? 0,
      ticketId: ticketId,
    )));
  }

  @override
  void didUpdateWidget(ScannerInviteTravelers oldWidget) {
    super.didUpdateWidget(oldWidget);
    ensureSelfEmail();
  }

  @override
  Widget build(BuildContext context) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return BlocConsumer<TravellerDialogBloc, TravellerDialogState>(
      listener: (context, state) async {
        EasyLoading.dismiss();
        if (state is LoadingDialogState) {
          if (!EasyLoading.isShow) EasyLoading.show(status: 'Loading...');
        } else if (state is GetInviteTmoQrState) {
          qrURl = state.inviteTmoQrParams?.data?.qrCode ?? "";
          qrURlChild = state.inviteTmoQrParams?.data?.qrCodeChild ?? "";
          encriptedSiteId = state.inviteTmoQrParams?.data?.encodedSiteId ?? "";
          remainingAdults = state.inviteTmoQrParams?.data?.remainingAdults ?? 0;
          remainingChildrens = state.inviteTmoQrParams?.data?.remainingChildrens ?? 0;
          
          sentAdultInviteIndexes.clear();
          sentAdultInvitedUsers.clear();
          sentAdultInvitedUsers.addAll(state.inviteTmoQrParams?.data?.invitesAdults ?? []);
          
          for (int i = 0; i < sentAdultInvitedUsers.length; i++) {
            var invite = sentAdultInvitedUsers[i];
            // Adult field index is i+1 because index 0 is self
            int fieldIndex = i + 1;
            if (fieldIndex < adultTextControllers.length) {
              if (invite.source?.toLowerCase() == "qr") {
                adultTextControllers[fieldIndex].text = "Registered with QR";
              } else {
                adultTextControllers[fieldIndex].text = invite.inviteeContact ?? "";
              }
              sentAdultInviteIndexes.add(fieldIndex);
            }
          }

          sentChildInviteIndexes.clear();
          sentChildInvitedUsers.clear();
          sentChildInvitedUsers.addAll(state.inviteTmoQrParams?.data?.invitesChildren ?? []);
          for (int i = 0; i < sentChildInvitedUsers.length; i++) {
            var invite = sentChildInvitedUsers[i];
            if (i < childrenTextControllers.length) {
              if (invite.source?.toLowerCase() == "qr") {
                childrenTextControllers[i].text = "Registered with QR";
              } else {
                childrenTextControllers[i].text = invite.inviteeContact ?? "";
              }
              sentChildInviteIndexes.add(i);
            }
          }
          updateFilledFieldsCount();
        } else if (state is GetInviteTmoEmailState) {
          context.read<TravellerDialogBloc>().add(GetInviteTmoQrEvent(InviteTmoQrParams(
            tmoSiteId: widget.data.tmoSiteId ?? 0,
            ticketId: ticketId,
          )));
          showSnackBar(context, state.inviteTmoEmailParams?.message ?? "");
        }
      },
      builder: (context, state) => mainView(context, isLightMode),
    );
  }

  void ensureSelfEmail() {
    if (widget.userEmail != null && adultTextControllers.isNotEmpty) {
      if (adultTextControllers[0].text.isEmpty ||
          adultTextControllers[0].text != widget.userEmail) {
        adultTextControllers[0].text = widget.userEmail!;
      }
    }
  }

  bool _isValidEmailOrPhone(String value) {
    if (value.isEmpty) return false;
    final text = value.trim();

    // Check Email
    if (EmailValidator.validate(text)) return true;

    // Check Global Phone
    if (globalPhoneRegExp.hasMatch(text)) {
      if (text.startsWith('+')) {
        try {
          return intl.PhoneNumber.fromCompleteNumber(completeNumber: text).isValidNumber();
        } catch (e) {
          return true; // Fallback to basic format if parsing fails
        }
      }
      return true; // Simple valid digit format
    }

    return false;
  }

  Form mainView(BuildContext context, bool isLightMode) {
    return Form(
      key: _formKey,
      child: AnimatedPadding(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).bottomSheetTheme.backgroundColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    Container(
                      height: 6,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Theme.of(context).bottomSheetTheme.dragHandleColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {
                            while (Navigator.of(context, rootNavigator: true).canPop()) {
                              Navigator.of(context, rootNavigator: true).pop();
                            }
                          },
                          child: Text(
                            "btn_text_back".tr(),
                            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                              fontWeight: FontWeight.w900,
                              color: Colors.blue.shade800,
                            ),
                          ),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () {
                            while (Navigator.of(context, rootNavigator: true).canPop()) {
                              Navigator.of(context, rootNavigator: true).pop();
                            }
                            showCustomModalBottomSheet(
                              context,
                              BlocProvider<TravellerDialogBloc>(
                                create: (context) => GetIt.instance.get(),
                                child: ScannerCheckInvitationsDirection(
                                  data: widget.data,
                                  otherData: widget.otherData,
                                  userEmail: widget.userEmail ?? "",
                                ),
                              ),
                            );
                          },
                          child: Text(
                            "site_crt_btn_text_next".tr(),
                            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                              fontWeight: FontWeight.w900,
                              color: Colors.blue.shade800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          Text(
                            "label_invite_travelers".tr(),
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          if(!isInviteByPhoneOrEmail)
                          25.heightBox,
                          if(!isInviteByPhoneOrEmail)
                          Text(
                            "label_invite_travelers_by_having_qr_code".tr(),
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 18),
                            textAlign: TextAlign.center,
                          ),
                          30.heightBox,
                          CommonSegmentControl(
                            titles: [
                              'label_adults'.tr(),
                              'label_child'.tr(),
                            ],
                            counts: [
                              remainingAdults.toInt(),
                              remainingChildrens.toInt()
                            ],
                            selectedIndex: _selectedSegment,
                            onChanged: (index) {
                              setState(() {
                                _selectedSegment = index;
                              });
                            },
                          ),
                          15.heightBox,
                          Text(
                            "label_invitations_remaining".tr(
                              args: [
                                "${_selectedSegment == 0 ? remainingAdults : remainingChildrens}",
                              ],
                            ),
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          30.heightBox,
                          if (isInviteByPhoneOrEmail) phoneAndEmailView(),
                          if (!isInviteByPhoneOrEmail && qrURl.isNotEmpty && _selectedSegment == 0)
                            Image.network(
                              qrURl,
                              width: 150,
                              height: 150,
                            ),
                          if (!isInviteByPhoneOrEmail && _selectedSegment == 1 && qrURlChild.isNotEmpty)
                             Image.network(
                               qrURlChild,
                               width: 150,
                               height: 150,
                             ),
                          20.heightBox,
                          TextButton(
                            onPressed: () {
                              setState(() {
                                isInviteByPhoneOrEmail = !isInviteByPhoneOrEmail;
                              });
                            },
                            child: Text(
                              isInviteByPhoneOrEmail
                                  ? "label_invite_by_qr_code".tr()
                                  : "label_invite_by_email_phone".tr(),
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                fontSize: 20,
                                color: Colors.blue,
                              ),
                            ),
                          ),
                          40.heightBox,
                        ],
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void showCustomModalBottomSheet(BuildContext context, Widget child) {
    showGeneralDialog(
      context: context,
      barrierLabel: "label_barrier".tr(),
      barrierDismissible: false,
      useRootNavigator: true,
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Material(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
              ),
            ),
            child: child,
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return SlideTransition(
          position: Tween(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(anim1),
          child: child,
        );
      },
    );
  }

  phoneAndEmailView() {
    var numberOfFields = _selectedSegment == 0 ? adultNumberOfFields : childrenNumberOfFields;
    bool showSendButton = false;
    if (_selectedSegment == 0) {
      showSendButton = sentAdultInviteIndexes.length < adultNumberOfFields;
    } else {
      showSendButton = sentChildInviteIndexes.length < childrenNumberOfFields;
    }

    return Column(
      children: [
        Container(
            height: (200 < numberOfFields * 45.0) ? 200 : (numberOfFields * 45.0 + 20),
            decoration: BoxDecoration(
              color: Theme.of(context).bottomSheetTheme.dragHandleColor?.withAlpha(10),
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(
                color: Theme.of(context).bottomSheetTheme.dragHandleColor?.withAlpha(50) ?? Colors.white,
                width: 2.0,
              ),
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  children: List.generate(numberOfFields, (index) {
                    return buildDescription(
                      index,
                      (_selectedSegment == 0) ? adultTextControllers[index] : childrenTextControllers[index],
                      45.0,
                    );
                  }),
                ),
              ),
            )),
        if (showSendButton)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  List<Email> emailsToSend = getUnsentEmails();
                  if (emailsToSend.isEmpty) {
                    showSnackBar(context, 'hint_enter_email_or_phone'.tr());
                    return;
                  }

                  context.read<TravellerDialogBloc>().add(
                      GetInviteTmoEmailEvent(InviteTmoEmailParams(
                          tmoSiteId: widget.data.tmoSiteId ?? 0,
                          ticketId: ticketId,
                          emails: emailsToSend)));
                } else {
                  showSnackBar(context, 'valid_msg_email_phone_number'.tr());
                }
              },
              child: Text("label_send".tr(), style: const TextStyle(fontSize: 17, color: Colors.blue)),
            ),
          ),
      ],
    );
  }

  List<Email> getUnsentEmails() {
    var emailOfFields = _selectedSegment == 0 ? adultTextControllers : childrenTextControllers;
    var sentInviteIndexes = _selectedSegment == 0 ? sentAdultInviteIndexes : sentChildInviteIndexes;

    List<Email> emails = [];

    for (int i = 0; i < emailOfFields.length; i++) {
      final bool isSelfSlot = _selectedSegment == 0 && i == 0;

      if (!sentInviteIndexes.contains(i) &&
          !isSelfSlot &&
          emailOfFields[i].text.trim().isNotEmpty &&
          _isValidEmailOrPhone(emailOfFields[i].text)) {
        emails.add(Email(email: emailOfFields[i].text.trim(), userType: (_selectedSegment == 0) ? 'adult' : 'child'));
      }
    }
    return emails;
  }

  void updateFilledFieldsCount() {
    _filledAdultFields = 0;
    for (int i = 1; i < adultTextControllers.length; i++) {
      if (sentAdultInviteIndexes.contains(i) ||
          (adultTextControllers[i].text.isNotEmpty && _isValidEmailOrPhone(adultTextControllers[i].text))) {
        _filledAdultFields++;
      }
    }

    _filledChildFields = 0;
    for (int i = 0; i < childrenTextControllers.length; i++) {
      if (sentChildInviteIndexes.contains(i) ||
          (childrenTextControllers[i].text.isNotEmpty && _isValidEmailOrPhone(childrenTextControllers[i].text))) {
        _filledChildFields++;
      }
    }

    if (mounted) setState(() {});
  }

  Widget buildDescription(int index, TextEditingController controller, double desHeight, {int maxLines = 1, int maxLength = 100}) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    final bool isSelfSlot = _selectedSegment == 0 && index == 0;

    InviteSiteContactData? inviteData;
    if (_selectedSegment == 0) {
      if (index != 0) {
        if (index - 1 < sentAdultInvitedUsers.length) {
          inviteData = sentAdultInvitedUsers[index - 1];
        }
      }
    } else {
      if (index < sentChildInvitedUsers.length) {
        inviteData = sentChildInvitedUsers[index];
      }
    }

    bool isPending = inviteData?.status?.toLowerCase() == "pending";
    bool isAccepted = inviteData?.status?.toLowerCase() == "accepted";
    bool isQr = inviteData?.source?.toLowerCase() == "qr";

    bool isReadOnly = isAccepted || isQr || isSelfSlot;

    return Container(
      padding: const EdgeInsets.only(left: 16, right: 4),
      height: desHeight,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              (index + 1).toString().padLeft(2, '0'),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          20.widthBox,
          Expanded(
            child: TextFormField(
              cursorColor: isLightMode ? Colors.black : Colors.white,
              maxLines: maxLines,
              maxLength: maxLength,
              controller: controller,
              readOnly: isReadOnly,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontSize: 17,
                    color: isReadOnly ? (isLightMode ? Colors.grey.shade600 : Colors.grey.shade400) : null,
                  ),
              onChanged: (value) {
                updateFilledFieldsCount();
                if (isSelfSlot && value != widget.userEmail) {
                  controller.text = widget.userEmail ?? "";
                }
              },
              decoration: InputDecoration(
                fillColor: Colors.transparent,
                contentPadding: EdgeInsets.zero,
                hintText: isQr
                    ? "Registered with QR"
                    : isAccepted
                        ? "invite_sent".tr()
                        : isSelfSlot
                            ? "your_email".tr()
                            : 'hint_enter_email_or_phone'.tr(),
                counterText: '',
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
              ),
              validator: (value) {
                final bool isSent = _selectedSegment == 0 
                    ? sentAdultInviteIndexes.contains(index) 
                    : sentChildInviteIndexes.contains(index);

                if (isSelfSlot || isSent) return null;
                if (value == null || value.trim().isEmpty) return null;
                
                if (_isValidEmailOrPhone(value)) return null;
                
                return 'valid_msg_email_phone_number'.tr();
              },
              onTapOutside: (PointerDownEvent event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
            ),
          ),
          if ((isAccepted || isQr) && !isSelfSlot)
            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 20,
            ),
          if (!isSelfSlot && isPending && !isQr && controller.text.trim().isNotEmpty)
            TextButton(
              onPressed: () {
                final value = controller.text.trim();
                if (value.isNotEmpty) {
                  if (_isValidEmailOrPhone(value)) {
                    if (globalPhoneRegExp.hasMatch(value) && !EmailValidator.validate(value)) {
                       sendSmsIOS(value);
                    } else {
                      context.read<TravellerDialogBloc>().add(GetInviteTmoEmailEvent(InviteTmoEmailParams(
                          tmoSiteId: widget.data.tmoSiteId ?? 0,
                          ticketId: ticketId,
                          emails: [Email(email: value, userType: _selectedSegment == 0 ? 'adult' : 'child')])));
                    }
                  } else {
                    showSnackBar(context, 'valid_msg_email_phone_number'.tr());
                  }
                }
              },
              child: Text("btn_resend".tr(), style: const TextStyle(fontSize: 15, color: Colors.blue)),
            ),
        ],
      ),
    );
  }

  Future<void> sendSmsIOS(String number) async {
    String userType = _selectedSegment == 0 ? "adult" : "child";
    String siteUrl = "https://time-site.com/site/preview/$encriptedSiteId/$ticketId/number/$userType";
    String message = "We are happy to inform you that your booking for $siteName is confirmed! Get ready to create unforgettable memories. \n  $siteUrl ";
    final Uri smsUri = Uri.parse(
      'sms:$number?body=${Uri.encodeComponent(message)}',
    );

    if (await canLaunchUrl(smsUri)) {
      await launchUrl(smsUri, mode: LaunchMode.externalApplication);
      if (mounted) context.pop();
    } else {
      throw 'Could not open SMS app';
    }
  }
}
