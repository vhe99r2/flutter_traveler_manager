import 'package:flutter/material.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/widgets/common_class.dart';

class SiteVisitorListItem extends StatelessWidget {
  final int? itemId;
  final String? itemName;
  // The data type can be customized
  final int index;
  final int visitorCount;
  final Function() onTap;
  const SiteVisitorListItem({
    super.key,
    required this.itemId,
    required this.itemName,
    required this.index,
    required this.visitorCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap(); // Passing the item data when tapped
      },
      child: Container(
        color: CommonClass.getColorForIndex(context, index), // Dynamic color
        padding: const EdgeInsets.fromLTRB(25, 16, 25, 16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    itemName ?? "", // Display item name
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
                // Conditionally show the check icon if the item is selected

                 visitorCount!=0? Container(
                  padding: const EdgeInsets.all(6.0), // Add padding to make it circular
                  decoration: BoxDecoration(
                    color: HexColor.fromHex("#007AFF"),
                    borderRadius: BorderRadius.circular(12.0), // Circular shape
                  ),
                  child: Text(
                    "$visitorCount",
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Colors.white, // White text color for better contrast
                    ),
                    textAlign: TextAlign.center, // Center the text
                  ),
                ):Container()
              ],
            ),
          ],
        ),
      ),
    );
  }


}
