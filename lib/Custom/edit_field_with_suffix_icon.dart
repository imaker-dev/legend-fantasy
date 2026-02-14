import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';

class EditFieldWithSuffixIcon extends StatefulWidget {
  final String initialText;
  final String labelText;
  final TextEditingController controller;
  final Color? cardBgColor;
  final double? cardWidth;
  final Widget? prefixWidget;
  final TextInputType? keyboardType;
  final int? maxLength;
  final VoidCallback? onSuffixIconTap;
  final List<TextInputFormatter>? inputFormatters;
  final FocusNode? focusNode;
  final Function(String?)? onChange;
  final Function(PointerDownEvent?)? onOutSideTap;
  final bool? isReadOnly;

    const EditFieldWithSuffixIcon({
    super.key,
    required this.initialText,
    required this.labelText,
    required this.controller,
    this.cardBgColor,
    this.cardWidth,
    this.prefixWidget,
    this.keyboardType,
    this.maxLength,
    this.onSuffixIconTap,
    this.inputFormatters,
  this.focusNode,
  this.onChange,
  this.onOutSideTap, this.isReadOnly,
  });

  @override
  State<EditFieldWithSuffixIcon> createState() =>
      _EditFieldWithSuffixIconState();
}

class _EditFieldWithSuffixIconState extends State<EditFieldWithSuffixIcon> {
  bool isEditing = false;

  @override
  void initState() {
    super.initState();
    // Add listener to manage focus changes
    widget.focusNode?.addListener(() {
      setState(() {
        isEditing = widget.focusNode!.hasFocus;
      });
    });
  }
  void _toggleEditing() {
    if (!isEditing) {
      // If not editing, request focus to start editing
      setState(() {
        isEditing = true;
      });
      widget.focusNode?.requestFocus();
    } else {
      // If editing, un-focus to stop editing
      setState(() {
        isEditing = false;
      });
      widget.focusNode?.unfocus();
    }
    // Call the provided callback, if any, when the icon is tapped
    //widget.onSuffixIconTap?.call();
    if (widget.onSuffixIconTap != null) {
      widget.onSuffixIconTap!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        if(!(widget.isReadOnly??false)){
          _toggleEditing();
        }
      },
      child: Container(
        width: widget.cardWidth ?? MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: widget.cardBgColor ?? Colors.white,
          borderRadius: BorderRadius.circular(8), // Rounded corners
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isEditing)
                    Text(
                      widget.initialText,
                      style: TextThemeFile.activeText11Poppins(context),
                    ),
                  if (isEditing)
                    TextFormField(
                      readOnly: widget.isReadOnly??false,
                      maxLength: widget.maxLength,
                      keyboardType: widget.keyboardType,
                      cursorColor: blackBg,
                      focusNode: widget.focusNode ,
                      autofocus: true,
                      controller: widget.controller,
                      inputFormatters: widget.inputFormatters,
                      decoration: InputDecoration(
                        counterText: "",
                        prefixIcon: widget.prefixWidget != null &&
                            widget.controller.text.isNotEmpty
                            ? Padding(
                          padding: const EdgeInsets.only(top: 12.0),
                          child: widget.prefixWidget,
                        )
                            : null,
                        enabledBorder: InputBorder.none,
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        hintText: widget.labelText,
                        hintStyle: TextThemeFile.activeText12Poppins(context),
                      ),
                      onChanged: widget.onChange,
                      onTapOutside: widget.onOutSideTap,
                    )
                  else
                    Text(
                      widget.controller.text.isEmpty
                          ? widget.labelText
                          : widget.controller.text,
                      style: TextStyle(
                        fontSize: 14,
                        color: widget.controller.text.isEmpty
                            ? activeText
                            : blackBg,
                        fontWeight: FontWeight.w500,
                        fontFamily: StringConstant.poppins,
                      ),
                    ),
                ],
              ),
            ),
            if(!(widget.isReadOnly??false))Icon(
              isEditing ? Icons.check : Icons.edit_outlined,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }
}
