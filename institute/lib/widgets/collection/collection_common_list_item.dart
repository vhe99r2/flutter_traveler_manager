import 'package:flutter/material.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:tmo_institution/widgets/common_class.dart';

class CollectionCommonListItem extends StatelessWidget {
  final int? itemId;
  final String? itemName;
  // The data type can be customized
  final int index;
  final Function() onTap;
  final Function() onLongPress;
  final bool isSelected;

  const CollectionCommonListItem({
    super.key,
    required this.itemId,
    required this.itemName,
    required this.index,
    required this.onTap,
    required this.onLongPress,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap(); // Passing the item data when tapped
      },
      onLongPress: () {
        onLongPress(); // Action for long press
      },
      child: Container(
        color: CommonClass.getColorForIndex(context, index), // Dynamic color
        padding: const EdgeInsets.fromLTRB(25, 16, 25, 16),
        child: Row(
          children: [
            if (itemId != null)
              Text(
                itemId.toString(),
                style: TextStyle(
                  fontSize: 15,
                  color: HexColor.fromHex("#8E8E93"),
                ),
              ),
            const SizedBox(width: 20),
            Expanded(
              child: Text(
                itemName ?? "", // Display item name
                style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 16),
              ),
            ),
            // Conditionally show the check icon if the item is selected
            if (isSelected)
              const Icon(
                Icons.check,
                color: Colors.blue,
                size: 25,
              ),
          ],
        ),
      ),
    );
  }
}
