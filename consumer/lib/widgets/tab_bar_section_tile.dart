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

class TabBarSectionTile extends StatelessWidget {
  final String text;
  final Function(String) onTap; // Callback for onTap event
  final Widget? suffix; // old usage (still works)
  final Widget? trailing;
  final int notificationCount;// new usage (preferred over suffix)

  const TabBarSectionTile({
    super.key,
    required this.text,
    required this.onTap,
    this.suffix,
    this.trailing,
    required this.notificationCount,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      minVerticalPadding: 20,
      title: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ),
      // ✅ Priority order: trailing > suffix > default arrow
      trailing: trailing ??
          suffix ??
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (notificationCount > 0) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: HexColor.fromHex("#007AFF"),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 20,
                    minHeight: 18,
                  ),
                  child: Text(
                    notificationCount > 99
                        ? '99+'
                        : notificationCount.toString(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],

              Icon(
                size: 18,
                Icons.arrow_forward_ios,
                color: Theme.of(context).iconTheme.color,
              ),
            ],
          ),
      onTap: () => onTap(text),
      tileColor: Theme.of(context).appBarTheme.backgroundColor == Colors.white
          ? HexColor.fromHex("#F0F0F0")
          : HexColor.fromHex("#202020"),
    );
  }
}
