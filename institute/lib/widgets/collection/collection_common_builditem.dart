import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:tmo_institution/core/extension/color_code_extension.dart';
import 'package:world_zipcode_validator/world_zipcode_validator.dart';

class CollectionCommonBuiltem extends StatefulWidget {
  final String title;
  final TextEditingController editingController;
  final FocusNode? focusNode;
  final TextInputType keyboardType;
  final int totalLengthLimitingText;
  final String? hintTitle;
  bool isEditable;
  bool isOptional;
  Widget? widgetPrefix;
  VoidCallback? onTap;
  final FormFieldValidator<String>? validator;

  CollectionCommonBuiltem(
    this.title,
    this.editingController, {
    this.focusNode,
    this.hintTitle,
    this.keyboardType = TextInputType.text,
    this.totalLengthLimitingText = 100,
    this.isEditable = true,
        this.isOptional=false,
    this.widgetPrefix,
    this.onTap,
    super.key,
    this.validator,
  });

  @override
  _CollectionCommonBuiltemState createState() =>
      _CollectionCommonBuiltemState();
}

class _CollectionCommonBuiltemState extends State<CollectionCommonBuiltem> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:
          widget.isEditable ? null : widget.onTap, // Handle tap if not editable
      behavior: HitTestBehavior.opaque, // Ensures full area is touchable
      child: Column(
        children: [
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.fromLTRB(25, 15, 25, 15),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 100,
                  child: Text(
                    widget.title,
                    style: TextStyle(
                      color: HexColor.fromHex("#8E8E93"),
                      fontSize: 15,
                      fontFamily: "SF Ui Text",
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                if (widget.widgetPrefix != null) widget.widgetPrefix!,
                Expanded(
                  child: GestureDetector(
                    onTap: widget.isEditable
                        ? null // Do nothing if editable
                        : widget.onTap, // Trigger action if not editable
                    child: AbsorbPointer(
                      absorbing: !widget.isEditable,
                      child: TextFormField(
                        focusNode: widget.focusNode,
                        keyboardType: widget.keyboardType,
                        controller: widget.editingController,
                        maxLength: 75,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        decoration: InputDecoration(
                          hintText: widget.hintTitle ?? "label_hint_enter_text_here".tr(),
                          hintStyle: TextStyle(
                            color: HexColor.fromHex("#8E8E93"),
                            fontSize: 15,
                            fontFamily: "SF Ui Text",
                          ),
                          contentPadding: const EdgeInsets.all(0.0),
                          isDense: true,
                          fillColor: Colors.transparent,
                          filled: true,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          counterText: '',
                        ),
                        validator: widget.validator ??
                            (value) {
                              if ( widget.isOptional) {
                                return null;
                              }
                              if (value == null || value.trim().isEmpty) {
                                return 'validation_message_this_field_cannot_be_empty'.tr();
                              } else if (widget.title ==
                                      "label_add_entity_contact".tr() &&
                                  value.length != 10) {
                                return 'please_enter_correct_contact_number'.tr();
                              }
                              return null;
                            },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
