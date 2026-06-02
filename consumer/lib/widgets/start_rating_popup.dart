import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class StarRatingPopup extends StatefulWidget {
  final int siteId;
  final Function(int) onRatingSelected;
  final Function() onDonePressed;

  const StarRatingPopup({
    super.key,
    required this.siteId,
    required this.onRatingSelected,
    required this.onDonePressed,
  });

  @override
  _StarRatingPopupState createState() => _StarRatingPopupState();
}

class _StarRatingPopupState extends State<StarRatingPopup> {
  int _selectedRating = 0;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 60, vertical: 16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 0.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'please_rate_this_site'.tr(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedRating = index + 1;
                    });
                  },
                  child: Icon(
                    index < _selectedRating ? Icons.star : Icons.star_border,
                    color: index < _selectedRating ? Colors.amber[600] : Colors.black54,
                    size: 28,
                  ),
                );
              }),
            ),
            const SizedBox(height: 12),
            const Divider(height: 1, thickness: 0.5),
            TextButton(
              onPressed: () {
                if (_selectedRating > 0) {
                  widget.onRatingSelected(_selectedRating);
                }
                widget.onDonePressed();
              },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 0),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                'btn_txt_done'.tr(),
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}