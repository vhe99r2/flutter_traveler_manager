import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ReportContentWidget extends StatefulWidget {
  final Function() onHarmfulSelected;
  final Function() onExplicit;
  final Function() onCopyrightViolation;
  final Function() onMaybeLaterPressed;

  const ReportContentWidget({
    super.key,
    required this.onHarmfulSelected,
    required this.onExplicit,
    required this.onCopyrightViolation,
    required this.onMaybeLaterPressed,
  });

  @override
  _StarRatingWidgetState createState() => _StarRatingWidgetState();
}

class _StarRatingWidgetState extends State<ReportContentWidget> {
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
            const SizedBox(height: 10),
            Padding(padding: EdgeInsetsGeometry.all(10),child:
            Text(
              'why_is_this_site_being_reported'.tr(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            )
              ,)
            ,
            const Divider(thickness: 0),
            TextButton(
              onPressed: () {
                widget.onHarmfulSelected();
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
                  'harmful_and_abusive_content'.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const Divider(thickness: 0),
            TextButton(
              onPressed: () {

                widget.onExplicit();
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
                  'explicit_or_inappropriate_content'.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            const Divider(thickness: 0),
            TextButton(
              onPressed: widget.onCopyrightViolation,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                minimumSize: const Size(double.infinity, 40),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                alignment: Alignment.center,
              ),

              child: SizedBox(
                width: double.infinity,
                child: Text(
                  'copyright_violation'.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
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
                  'dialog_btn_cancel'.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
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