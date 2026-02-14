import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';

class CustomSwitch extends StatelessWidget {
 final bool toggleValue;
 final void Function(bool)? onChanged;
   const CustomSwitch(this.toggleValue,{super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 0.8,
      child: Switch(
        inactiveTrackColor: activeText,
        thumbColor:WidgetStateProperty.all<Color>(white) ,
        trackOutlineWidth:WidgetStateProperty.all<double>(0.2) ,
        value: toggleValue,
        onChanged: onChanged,
        activeColor: green,
        activeTrackColor: green,
      ),
    );
  }
}
