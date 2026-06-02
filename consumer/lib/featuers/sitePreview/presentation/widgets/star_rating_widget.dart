import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class StarRatingWidget extends StatefulWidget {
  final int siteId;
  final Function(int) onRatingSelected;
  final Function() onDonePressed;
  final Function() onMaybeLaterPressed;

  const StarRatingWidget({
    super.key,
    required this.siteId,
    required this.onRatingSelected,
    required this.onDonePressed,
    required this.onMaybeLaterPressed,
  });

  @override
  _StarRatingWidgetState createState() => _StarRatingWidgetState();
}

class _StarRatingWidgetState extends State<StarRatingWidget> {
  int _selectedRating = 0;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 0.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'please_rate_this_site'.tr(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 10),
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
                    color: index < _selectedRating ? Colors.yellow[400] : Colors.black,
                    size: 36,
                  ),
                );
              }),
            ),
            const SizedBox(height: 10),
            const Divider(thickness: 0),
            TextButton(
              onPressed: () {
                if (_selectedRating > 0) {
                  widget.onRatingSelected(_selectedRating);
                }
                widget.onDonePressed();
              },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                minimumSize: const Size(double.infinity, 40),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap, // prevent extra padding
                alignment: Alignment.center,
              ),

              child:  SizedBox(
                width: double.infinity,
                child: Text(
                  'btn_txt_done'.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            const Divider(thickness: 0),
            TextButton(
              onPressed: widget.onMaybeLaterPressed,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                minimumSize: const Size(double.infinity, 40),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                alignment: Alignment.center,
              ),

              child: SizedBox(
                width: double.infinity,
                child: Text(
                  'maybe_later'.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 16,
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}