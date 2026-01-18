// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import 'colors.dart';

class LoadingWidget extends StatelessWidget {
  final Widget child;
  final bool isLoading;
  final Color? color;

  const LoadingWidget({
    super.key,
    required this.child,
    required this.isLoading,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Container(
            color: Colors.black.withOpacity(0.5),
            child: Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  color ?? AppColor.primaryColor,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
