import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo/core/extension/number_extension.dart';
import '../../../../widgets/tab_bar_section_header.dart';
import '../../../../widgets/tab_bar_section_tile.dart';
import '../../../../../core/util/show_snackbar.dart';

class ContactUsScreen extends StatelessWidget {
  static const String name = "ContactUsScreen";

  const ContactUsScreen({super.key});

  final String supportEmail = "support@time-site.com";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 24),
          onPressed: () => context.pop(),
        ),
        title: Text(
          "contact_us".tr(),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TabBarSectionHeader(title: "contact_us".tr()),
              5.heightBox,
              // Email row
              TabBarSectionTile(
                notificationCount: 0,
                text: supportEmail,
                trailing: GestureDetector(
                  onTap: () async {
                    await Clipboard.setData(ClipboardData(text: supportEmail));
                    showSnackBar(context, "Email copied to clipboard!");
                  },
                  child: Text(
                    "Copy",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.blue, fontWeight: FontWeight.w600),
                  ),
                ),
                onTap: (val) {}, // no action on whole tile tap
              ),
            ],
          ),
        ),
      ),
    );
  }
}
