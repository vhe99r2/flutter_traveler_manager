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
import 'package:tmo/featuers/explore/domain/use_cases/share_site_enmail_use_case.dart';
import 'package:tmo/featuers/explore/domain/use_cases/sms_notification_share_invite_use_case.dart';
import 'package:tmo/featuers/explore/presentation/widgets/scanner/scanner_check_invitations_direction.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../widgets/intl_phone_field/countries.dart';
import '../../../../../widgets/intl_phone_field/country_picker_dialog.dart';
import '../../../../../widgets/intl_phone_field/intl_phone_field.dart';
import '../../../../../widgets/intl_phone_field/phone_number.dart' as intl;
import '../../../../dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import '../../../domain/use_cases/get_near_by_sites_use_case.dart';
import '../../bloc/bottom_sheet/traveller_dialog_bloc.dart';
import '../../bloc/explore_bloc.dart' as explore_bloc;
import '../site_item_custom_widget.dart';

class SiteShareTravelers extends StatefulWidget {
  final TmoSiteNearByItems data;

  const SiteShareTravelers(
      {super.key, required this.data});

  @override
  State<SiteShareTravelers> createState() => _SiteShareTravelersState();
}
class _SiteShareTravelersState extends State<SiteShareTravelers> {
  late List<TextEditingController> adultTextControllers=[];
  final TextEditingController countryCodeController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String countryAlphaCode = 'US';
  String countryAlphaNumber = "1";
  String encriptedSiteId="";
  int contactMinLength = 2;
  int contactMaxLength = 15;
  int _selectedSegment = 0;
  final TextEditingController contactNumberController = TextEditingController();

  // Global phone number regex (7-15 digits, optional + prefix)
  final RegExp globalPhoneRegExp = RegExp(r'^\+?[0-9]\d{6,14}$');

  @override
  void initState() {
    super.initState();
    countryController.text = 'United States';
    countryCodeController.text = '+1';
    adultTextControllers.add(TextEditingController());
    getEncriptedSiteId();
  }

  void getEncriptedSiteId(){
    context.read<TravellerDialogBloc>().add(GetEncriptedSiteIdEvent(widget.data.tmoSiteId??0));
  }

  bool _isValidEmailOrPhone(String value) {
    if (value.isEmpty) return false;
    final text = value.trim();

    // Check Email
    if (EmailValidator.validate(text)) return true;

    // Check Global Phone (Digits and optional leading +)
    if (globalPhoneRegExp.hasMatch(text)) {
      // If it has a +, validate via project's PhoneNumber logic
      if (text.startsWith('+')) {
        return intl.PhoneNumber.fromCompleteNumber(completeNumber: text).isValidNumber();
      }
      return true; // Simple digit match
    }

    return false;
  }

  @override
  Widget build(BuildContext context) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return BlocConsumer<TravellerDialogBloc, TravellerDialogState>(
      listener: (context, state) async {
        EasyLoading.dismiss();
        if (state is LoadingDialogState) {
          if (!EasyLoading.isShow) EasyLoading.show(status: 'Loading...');
        } else if (state is GetInviteTmoEmailState) {
          showSnackBar(context, state.inviteTmoEmailParams?.message ?? "");
        }else if(state is GetEncriptedSiteIdSuccessState){
          encriptedSiteId=state.response.data?.encriptedSiteId??"";
        }
        else if (state is ShareSiteSuccessState) {
          Navigator.of(context).pop();
          showSharedSuccessDialog();
        }else if (state is DataFetchDialogFail) {
          EasyLoading.dismiss();
          if (state.failure is ExceptionFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          } else if (state.failure is NetworkFailure) {
            showSnackBar(context, "No Internet Available, Please check your internet connection");
          } else if (state.failure is CacheFailure) {
            showSnackBar(context, state.failure.props.first.toString());
          }
        }
      },
      builder: (context, state) => mainView(context, isLightMode),
    );
  }

  List<Email> getUnsentEmails() {
    var emailOfFields =  adultTextControllers;
    List<Email> emails = [];

    for (int i = 0; i < emailOfFields.length; i++) {
      String text = emailOfFields[i].text.trim();
      if (_isValidEmailOrPhone(text)) {
        emails.add(Email(
            email: text,
            userType:  'adult' ,
            countryCode: "+$countryAlphaNumber"));
      }
    }
    return emails;
  }
  void showSharedSuccessDialog() {

    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('Site Shared'.tr()),
        content: Text('This site has been shared.'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('OK'.tr(),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontSize: 16,
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }

  Future<void> sendSmsIOS(String number) async {

    String siteUrl="https://time-site.com/site/preview/${encriptedSiteId}";
    String message="I found this using the Time Site Traveler app. \n  $siteUrl ";

    final Uri smsUri = Uri.parse(
      'sms:$number?body=${Uri.encodeComponent(message)}',
    );

    if (await canLaunchUrl(smsUri)) {
       await launchUrl(smsUri, mode: LaunchMode.externalApplication);
       if(mounted) context.pop();
    } else {
      throw 'Could not open SMS app';
    }
  }
  Widget mainView(BuildContext context, bool isLightMode) {
    return Form(
      key: _formKey,
      child: AnimatedPadding(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.9,
          ),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              // Drag handle
              Container(
                height: 5,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.grey.withAlpha(50),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 8),
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(
                          "Cancel",
                          style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            fontWeight: FontWeight.w900,
                            color: Colors.blue.shade800,
                          ),
                        ),
                      ),
                    ),
                     Text(
                      "Share this site",
                      style:Theme
                          .of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(
                          fontSize: 24, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Site Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SiteItemCustomWidget(
                  imageLink: widget.data.imageLink!,
                  siteName: "${widget.data.photoAlbumName}",
                  siteLocation: "${widget.data.createdByOrg}",
                  distance: widget.data.distance ?? "",
                  isAudio: widget.data.audioLink != null,
                  isDoc: false,
                  isQr: false,
                  showDistance: false,
                  albumlocation: widget.data.albumLocation??0,
                ),
              ),
              const SizedBox(height: 25),
              CupertinoSlidingSegmentedControl(
                thumbColor: isLightMode
                    ? Colors.white
                    : Colors.grey.shade700,
                children: {
                  0: Text('Email'.tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w500)),
                  1: Text('Text / SMS'.tr(),
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w500)),
                },
                groupValue: _selectedSegment,
                onValueChanged: (newValue) {
                  setState(() {
                    _selectedSegment = newValue!;
                  });
                },
              ),
              const SizedBox(height: 40),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isLightMode ? Colors.grey.withAlpha(25) : Colors.grey.withAlpha(40),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        if (_selectedSegment == 0)
                        ...List.generate(adultTextControllers.length, (index) {
                          return Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: TextFormField(
                                  controller: adultTextControllers[index],
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 18),
                                  decoration: InputDecoration(
                                    hintText: "enter user email",
                                    hintStyle: TextStyle(
                                      color: isLightMode ? Colors.grey.shade700 : Colors.grey.shade400,
                                      fontSize: 18,
                                    ),
                                    border: InputBorder.none,
                                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                                  ),
                                  keyboardType: TextInputType.emailAddress,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return null;
                                      }
                                      if (_isValidEmailOrPhone(value)) {
                                        return null;
                                      }
                                      return 'valid_msg_email_phone_number'.tr();
                                    },
                                  ),
                              ),
                              if (index < adultTextControllers.length - 1)
                                Divider(
                                  height: 1,
                                  thickness: 0.5,
                                  color: Colors.grey.withAlpha(50),
                                  indent: 16,
                                  endIndent: 16,
                                ),
                            ],
                          );
                        })
                        else
                          IntlPhoneField(
                            key: ValueKey(countryAlphaCode), // Force rebuild when countryAlphaCode changes
                            controller: contactNumberController,
                            decoration: InputDecoration(
                              label: Text(
                                'enter user number '.tr(),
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
                              countryAlphaNumber=phone.countryCode.replaceAll('+', '');
                              countryAlphaCode=phone.countryISOCode;
                              print("country code-->  $countryAlphaNumber");
                            },
                            invalidNumberMessage: 'valid_msg_invalid_phone'.tr(),
                            validator: (phone) {
                              if (phone == null || phone.number.isEmpty) {
                                return 'valid_msg_field_empty'.tr();
                              }
                              if (!phone.isValidNumber()) {
                                return 'valid_msg_invalid_phone'.tr();
                              }
                              return null;
                            },
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Footer Buttons
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                   _selectedSegment==0? TextButton(
                      onPressed: () {
                        if(adultTextControllers.length<20) {
                          setState(() {
                          adultTextControllers.add(TextEditingController());
                        });
                        }
                      },
                      child: Text(
                        "Add another recipient",
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          fontWeight: FontWeight.w900,
                          color: Colors.blue.shade800,
                        ),
                      ),
                    ):SizedBox(width: 2),
                    TextButton(
                      onPressed: () {
                        if(_formKey.currentState!.validate()){
                          if(_selectedSegment==0) {
                            List<Email> emailsToSend = getUnsentEmails();
                            if (emailsToSend.isNotEmpty) {
                              context.read<TravellerDialogBloc>().add(
                                  ShareSiteEvent(ShareSiteEmailParams(
                                      tmoSiteId: widget.data.tmoSiteId ?? 0,
                                      emails: emailsToSend)
                                  )
                              );
                            } else {
                              showSnackBar(
                                  context, 'valid_msg_email_phone_number'.tr());
                            }
                          }else{
                            context.read<TravellerDialogBloc>().add(smsNotificationShareInviteSiteEvent(SmsNotificationShareInviteParam(tmoSiteId:  widget.data.tmoSiteId ?? 0, receiverPhone: contactNumberController.text.toString(), type: 'share')));
                            sendSmsIOS("+$countryAlphaNumber${contactNumberController.text}");
                          }
                        }
                      },
                      child: Text(
                        "Send",
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          fontWeight: FontWeight.w900,
                          color: Colors.blue.shade800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

 }
