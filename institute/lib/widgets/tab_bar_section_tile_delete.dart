// import 'package:flutter/material.dart';
//
// import '../core/extension/color_code_extension.dart';
//
//
// class TabBarSectionTile extends StatelessWidget {
//   final String text;
//   final Function(String) onTap; // Callback for onTap event
//   final Widget? suffix;
//
//   TabBarSectionTile({required this.text, required this.onTap,  this.suffix});
//
//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       minVerticalPadding: 20,
//       title: Padding(
//         padding: const EdgeInsets.only(left: 12),
//         child: Text(
//           text,
//           style: Theme.of(context).textTheme.bodySmall,
//         ),
//       ),
//       trailing: suffix ?? Icon(
//         size: 18,
//         Icons.arrow_forward_ios,
//         color: Theme.of(context).iconTheme.color,
//       ),
//       onTap: () {
//         onTap(text); // Call the provided onTap function
//       },
//       tileColor: Theme.of(context).appBarTheme.backgroundColor==Colors.white?HexColor.fromHex("#F0F0F0"):HexColor.fromHex("#202020"),
//     );
//   }
// }
import 'package:flutter/material.dart';
import '../core/extension/color_code_extension.dart';

class TabBarSectionTileDelete extends StatelessWidget {
  final String text;
  final Function(String) onTap; // Callback for onTap event
  final Widget? suffix; // old usage (still works)
  final Widget? trailing; // new usage (preferred over suffix)

  const TabBarSectionTileDelete({
    super.key,
    required this.text,
    required this.onTap,
    this.suffix,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      minVerticalPadding: 20,
      title: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.red),
        ),
      ),
      // ✅ Priority order: trailing > suffix > default arrow
      trailing: trailing ??
          suffix ??
          Icon(
            size: 18,
            Icons.arrow_forward_ios,
            color: Theme.of(context).iconTheme.color,
          ),
      onTap: () => onTap(text),
      tileColor: Theme.of(context).appBarTheme.backgroundColor == Colors.white
          ? HexColor.fromHex("#F0F0F0")
          : HexColor.fromHex("#202020"),
    );
  }
}
