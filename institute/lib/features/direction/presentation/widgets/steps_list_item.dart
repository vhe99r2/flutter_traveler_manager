import 'package:flutter/material.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';
import 'package:tmo_institution/features/direction/data/models/Steps.dart';

class StepsListItem extends StatefulWidget {
  final Steps listItem;

  const StepsListItem({super.key, required this.listItem});

  @override
  State<StepsListItem> createState() => _StepsListItemState();
}

class _StepsListItemState extends State<StepsListItem> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.listItem.distance?.text ?? "",
          style: Theme.of(context)
              .textTheme
              .titleSmall!
              .copyWith(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        Text(parseHtmlInstruction(widget.listItem.htmlInstructions ?? ""),
            style: Theme.of(context)
                .textTheme
                .titleSmall!
                .copyWith(fontSize: 14, fontWeight: FontWeight.normal)),
        8.heightBox,
        const Divider(),
      ],
    );
  }

  static String parseHtmlInstruction(String htmlInstruction) {
    // Remove HTML tags but preserve text content

    print("here");
    String instruction = htmlInstruction
        .replaceAll(RegExp(r'<[^>]*>'), ' ') // Remove HTML tags
        .replaceAll(RegExp(r'\u003C'), '<') // Replace Unicode escape for <
        .replaceAll(RegExp(r'\u003E'), '>') // Replace Unicode escape for >
        .replaceAll(
            RegExp(r'\s+'), ' ') // Replace multiple spaces with single space
        .trim(); // Remove leading/trailing spaces

    return instruction;
  }
}
