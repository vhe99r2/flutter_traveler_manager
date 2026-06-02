import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' as htmlParser;
import 'package:tmo_institution/features/organization_settings/presentation/bloc/organization_setting_bloc.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/show_snackbar.dart';

class NewUserEmailScreen extends StatefulWidget {
  static const String name = "UserMail";

  const NewUserEmailScreen({super.key});

  @override
  _NewUserEmailScreenState createState() => _NewUserEmailScreenState();
}

class _NewUserEmailScreenState extends State<NewUserEmailScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isEditMode = false;
  final TextEditingController _emailBodyText = TextEditingController();
  int _charCount = 0;
  final int _maxCharLimit = 400;
  bool _isDataLoaded = false;

  @override
  void initState() {
    super.initState();
    _emailBodyText.addListener(_updateCharCount);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OrganizationSettingsBloc>().add(GetEmailBodyDataEvent());
    });
  }

  void _updateCharCount() {
    setState(() {
      _charCount = _emailBodyText.text.length;
    });
  }

  @override
  void dispose() {
    _emailBodyText.removeListener(_updateCharCount);
    super.dispose();
  }

  String convertTextToHtml(String text) {
    // Escape unsafe HTML characters (<, >, & etc.)
    final escaped = const HtmlEscape(HtmlEscapeMode.element).convert(text);

    // Convert double newlines → paragraph breaks
    final html = escaped
        .split('\n\n') // separate paragraphs
        .map((p) => '<p>${p.replaceAll('\n', '<br>')}</p>')
        .join('\n');

    return html;
  }


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrganizationSettingsBloc, OrganizationSettingsState>(
      builder: (context, state) {
        print("State--->>");
        if (state is OrganizationSettingLoading) {
          EasyLoading.show(status: 'Loading...'.tr());
        } else if (state is GetProfileDataState) {
          //   _emailBodyText.text= state.details.organisationDetail?.newUserEmailBody ?? '';
          //profileImageUrl = state.details.organisationDetail?.logoImage;
        }
        return Scaffold(
          resizeToAvoidBottomInset: true,
          body: SafeArea(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  customHeader(),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 45),
                          buildDescription("email_body_text".tr(), _emailBodyText),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      left: 5,
                      right: 5,
                      bottom: MediaQuery.of(context).viewInsets.bottom + 20,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: () =>  deletePopUp(),
                          child: Text(
                            'remove'.tr(),
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            if (_emailBodyText.text.isNotEmpty) {
                              context
                                  .read<OrganizationSettingsBloc>()
                                  .add(CreateNewUserEmailBodyEvent(convertTextToHtml(_emailBodyText.text)));
                            }
                          },
                          child: Text(
                            'btn_save'.tr(),
                            style: TextStyle(color: Colors.blue),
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
      },
      listener: (context, state) async {
        EasyLoading.dismiss();
        if (state is GetEmailBodyDataState && !_isDataLoaded) {
          final emailBody = state.emailBodyData?.emailBody ?? '';

          _emailBodyText.text = htmlToText(emailBody);
          _updateCharCount(); // Update character count
          _isDataLoaded = true; // Mark data as loaded
        }
        else if (state is CreateNewUserEmailBodySuccess) {
          EasyLoading.dismiss();
          showSnackBar(context, "msg_new_user_email".tr());
          context.pop();
        } else if (state is DeleteEmailBodyDataState) {
          EasyLoading.dismiss();
          showSnackBar(context, state.deleteEmailBodyData.message??"Deleted successfully");
          context.pop();
        } else if (state is OrganizationSettingFail) {
          EasyLoading.dismiss();
          try {
            if (state.failure is ExceptionFailure) {
              showSnackBar(context, state.failure.props.first.toString());
            } else if (state.failure is NetworkFailure) {
              showSnackBarNoInternet(context);
            } else if (state.failure is CacheFailure) {
              print(" CacheFailure no token");
            }else if(state.failure is AuthenticationFailure){
              showSnackBar(context, state.failure.props.first.toString());
              context.pop();
            }
          } catch (e) {
            print("Exception no token");
          }
        }
      },
    );
  }

  Widget customHeader() {
    return SizedBox(
      height: 54,
      child: Stack(
        children: [
          SizedBox(
            width: 80,
            child: TextButton(
                onPressed: () {
                  context.pop();
                },
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    Positioned(
                      left: 0,
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: Colors.blue,
                        size: 18,
                      ),
                    ),
                    Positioned(
                      left: 14,
                      child: Text(
                        'btn_text_back'.tr(),
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                )),
          ),
          Center(
            child: Text("org_setting_arr_new_user_email".tr()),
          ),
        ],
      ),
    );
  }

  Widget buildDescription(String title, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontSize: 17),
              ),
              const SizedBox(height: 5),
              Container(
                decoration: BoxDecoration(
                  // border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: TextFormField(
                  maxLines: 8,
                  maxLength: _maxCharLimit,
                  controller: controller,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontSize: 17),
                  onChanged: (value) {},
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.all(15),
                    hintText: 'hint_enter_text'.tr(),
                    border: InputBorder.none,
                    counterText: "",
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'validation_message_this_field_cannot_be_empty'
                          .tr();
                    }
                    return null;
                  },
                  onTapOutside: (PointerDownEvent event) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                ),
              ),
              // Character count display below the text field
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '$_charCount/$_maxCharLimit',
                    style: TextStyle(
                      color: _charCount > _maxCharLimit
                          ? Colors.red
                          : Colors.grey,
                      fontSize: 14,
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

  void  removeEmailBody() {
    context.read<OrganizationSettingsBloc>().add(DeleteEmailBodyDataEvent());
  }

  deletePopUp( ) {
    return showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('remove'.tr()),
        content: Text('remove_item_description'.tr()),
        actions: <Widget>[
          CupertinoDialogAction(
            child: Text('cancel'.tr()),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              removeEmailBody();
              Navigator.of(context).pop();
            },
            child: Text('remove'.tr()),
          ),
        ],
      ),
    );
  }


  String htmlToText(String htmlString) {
    final doc = htmlParser.parse(htmlString);
    final body = doc.body;
    if (body == null) return '';

    final buffer = StringBuffer();

    // Take only <p> in order, like the HTML you showed
    final paragraphs = body.children.where((e) => e.localName == 'p').toList();

    for (var i = 0; i < paragraphs.length; i++) {
      final p = paragraphs[i];

      for (final node in p.nodes) {
        if (node is dom.Element && node.localName == 'br') {
          // <br> => single newline
          buffer.write('\n');
        } else {
          // text and other inline elements
          buffer.write(node.text);
        }
      }

      // Between paragraphs => blank line
      if (i != paragraphs.length - 1) {
        buffer.write('\n\n');
      }
    }

    return buffer.toString();
  }
}