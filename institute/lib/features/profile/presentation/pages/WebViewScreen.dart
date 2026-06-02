import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../bloc/profile_bloc.dart';

class WebViewScreen extends StatefulWidget {
  static const String name = "Webview";
  final bool isPrivacyPolicy;
  const WebViewScreen({super.key, required this.isPrivacyPolicy});

  @override
  _WebViewScreenState createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late WebViewController controller;
  var loadingPercentage = 0;

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onPageStarted: (url) {
          setState(() {
            loadingPercentage = 0;
          });
        },
        onProgress: (progress) {
          setState(() {
            loadingPercentage = progress;
          });
        },
        onPageFinished: (url) {
          setState(() {
            loadingPercentage = 100;
          });
        },
      ))
      ..loadRequest(
        Uri.parse(widget.isPrivacyPolicy
            ? 'https://www.time-site.com/organizations/privacyPolicyMobile'
            : 'https://www.time-site.com/organizations/termsAndConditionsMobile'),
      );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        EasyLoading.dismiss();
        if (state is ChangePasswordProgress) {
          EasyLoading.show(status: "Loading...");
        } else if (state is GetProfileDataState) {}
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          leading: IconButton(
            icon: Icon(Icons.arrow_back,
                color: Theme.of(context).iconTheme.color),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          title: Text(
            widget.isPrivacyPolicy
                ? 'label_about_privacy_policy'.tr()
                : "label_about_terms_service".tr(), // Replace with your actual screen name
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          centerTitle: true,
        ),
        body: Stack(
          children: [
            WebViewWidget(
              controller: controller,
            ),
            loadingPercentage < 100
                ? LinearProgressIndicator(
                    color: Colors.red,
                    value: loadingPercentage / 100.0,
                  )
                : Container()
          ],
        ),
      ),
    );
  }
}
