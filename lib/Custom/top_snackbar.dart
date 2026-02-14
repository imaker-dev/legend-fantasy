import 'package:flutter/material.dart';
import 'dart:io' show Platform;
class TopSnackBar extends StatefulWidget {
  final String message;
  final Color color;
  final VoidCallback onDismiss;

  const TopSnackBar({
    super.key,
    required this.message,
    required this.onDismiss, required this.color,
  });

  @override
  State<TopSnackBar> createState() => _TopSnackBarState();
}

class _TopSnackBarState extends State<TopSnackBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500), // Duration for fade-in/out
      vsync: this,
    );
    // Start fade-in animation
    _animationController.forward();
    // Dismiss the SnackBar after 3 seconds and start fade-out animation

      Future.delayed(const Duration(seconds: 3), () {
        if(!_animationController.isDismissed) {
        _animationController.reverse().then((value) {

            widget.onDismiss();

        });
        }
      });


  }
  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top:(Platform.isAndroid) ? 40 : 60, // Adjust the position as needed
      left: 0, right: 0,
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Opacity(
            opacity: _animationController.value,
            child: child,
          );
        },
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.message,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                InkWell(
                  onTap: (){
                    _animationController.reverse().then((value) {
                      widget.onDismiss();
                    });
                  },
                  child: const Icon(Icons.close, color: Colors.white),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}