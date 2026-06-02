import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CommonSegmentControl extends StatelessWidget {
  final List<String> titles;
  final List<int> counts;
  final int selectedIndex;
  final Function(int) onChanged;

  const CommonSegmentControl({
    super.key,
    required this.titles,
    required this.counts,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final segmentWidth = constraints.maxWidth / titles.length;

        return Container(
          height: 45,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Stack(
            children: [
              /// 🔥 Sliding Background
              AnimatedAlign(
                alignment: Alignment(
                  titles.length > 1
                      ? -1 + (2 * selectedIndex / (titles.length - 1))
                      : 0,
                  0,
                ),
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                child: Container(
                  width: segmentWidth,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ),

              /// Segments Row
              Row(
                children: List.generate(titles.length, (index) {
                  return Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => onChanged(index),
                      child: Container(
                        color: Colors.transparent, // Ensures the entire area is hittable
                        child: Stack(
                          children: [
                            /// Title
                            Center(
                              child: Text(
                                titles[index],
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                            ),

                            /// Badge
                            if (counts[index] > 0)
                              Positioned(
                                top: 6,
                                right: 16,
                                child: Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: const BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                  constraints: const BoxConstraints(
                                    minWidth: 20,
                                    minHeight: 20,
                                  ),
                                  child: Center(
                                    child: Text(
                                      counts[index].toString(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }
}
