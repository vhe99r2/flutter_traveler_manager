import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';

class WhatToExportPopupPopUp extends StatefulWidget {
  const WhatToExportPopupPopUp({super.key});

  @override
  State<WhatToExportPopupPopUp> createState() => _WhatToExportPopupPopUpState();
}

class _WhatToExportPopupPopUpState extends State<WhatToExportPopupPopUp> {
  final List<String> exportArray = [
    'Photographs',
    'Stone Sculpture',
    'Documents',
    'Photographs 2',
    'Metal Sculpture'
  ];
  var selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
        initialChildSize: 0.9, // Initial size when sheet is opened
        minChildSize: 0.25, // Minimum size when the sheet is draggable
        maxChildSize: 0.9, // Maximum size the sheet can expand to
        builder: (BuildContext context, ScrollController scrollController) {
          return Container(
              decoration: BoxDecoration(
                color: Theme.of(context)
                    .bottomSheetTheme
                    .backgroundColor, //Theme.of(context).appBarTheme.backgroundColor,
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12)), // Rounded corners at the top
              ),
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    customHeader(),
                    const Divider(height: 1),
                    Expanded(
                      child: Container(
                        color: Theme.of(context).appBarTheme.backgroundColor,
                        child: ListView.separated(
                          itemCount: exportArray.length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedIndex = index;
                                });
                              },
                              child: ListTile(
                                leading: Radio(
                                  value: index,
                                  groupValue: selectedIndex,
                                  activeColor: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.color,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedIndex = index;
                                    });
                                  },
                                ),
                                title: Text(
                                  exportArray[index],
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                                onTap: () {
                                  setState(() {
                                    selectedIndex = index;
                                  });
                                },
                              ),
                            );
                          },
                          separatorBuilder: (context, index) {
                            return const Divider(height: 1);
                          },
                        ),
                      ),
                    ),
                  ]));
        });
  }

  Widget customHeader() {
    return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey[400], // Handle color
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          // Custom Header Bar

          Row(
            children: [
              // Left-aligned "Export Data" text
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      'label_export_data'.tr(),
                      style: TextStyle(
                          color: Colors.blue,
                          fontSize:
                              Theme.of(context).textTheme.labelLarge?.fontSize),
                    ),
                  ),
                ),
              ),

              // Center-aligned "What to Export" text
              Expanded(
                child: Align(
                  alignment: Alignment.center,
                  child: Text('label_what_to_export'.tr(),
                      style: Theme.of(context).textTheme.labelLarge),
                ),
              ),

              // Right-aligned "Done" text
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      // Action for "Done"
                    },
                    child: Text(
                      'btn_txt_done'.tr(),
                      style: TextStyle(
                          color: Colors.blue,
                          fontSize:
                              Theme.of(context).textTheme.labelLarge?.fontSize),
                    ),
                  ),
                ),
              ),
            ],
          )
        ]);
  }
}
