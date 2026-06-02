import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tmo_institution/core/extension/number_extension.dart';

import '../../../../../core/constant/images.dart';
import '../../../../../core/extension/color_code_extension.dart';
import '../../../../../widgets/common_class.dart';

class SpecificUserListItem extends StatelessWidget {
  final String? profileImage;
  final String? userName;
  final String? email;
  final int index;
  final Function() onTap;
  final Function() onLongPress;
  final bool isSelected;

  const SpecificUserListItem({
    super.key,
    required this.profileImage,
    required this.userName,
    required this.email,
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
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CircleAvatar(
              backgroundImage: profileImage != null && profileImage != ""
                  ? NetworkImage(profileImage ?? "")
                  : const AssetImage(
                      'assets/profile/profile_picture.png'), // Replace with your profile image
            ),
            const SizedBox(width: 5),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userName ?? "", // Display item name
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  5.heightBox,
                  Text(
                    email ?? "", // Display item name
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ],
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
