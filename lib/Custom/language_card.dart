import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';

class LanguageCard extends StatelessWidget {
  final String title;
  final String value;
  final String? groupValue;
  final ValueChanged<String?> onChanged;

  const LanguageCard(
      {super.key,
      required this.title,
      required this.value,
      required this.groupValue,
      required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      color:transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
        side: BorderSide(
          color: groupValue == value ? deActiveBtn : splashBgColor,
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16,3,16,3),
        child: InkWell(
          splashColor: transparent,
          highlightColor: transparent,
          onTap: () {
            onChanged(value);
          },
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              title,
              style:TextThemeFile.white14Poppins(context),
            ),
            trailing: Theme(
              data: Theme.of(context).copyWith(
                unselectedWidgetColor: white,
                radioTheme: RadioThemeData(
                  fillColor: WidgetStateProperty.all(white),
                ),
              ),
              child: Radio<String>(
                value: value,
                groupValue: groupValue,
                onChanged: onChanged,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
