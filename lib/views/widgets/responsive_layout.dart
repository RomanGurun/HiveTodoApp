import 'package:flutter/material.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget desktop;

  const ResponsiveLayout({super.key, required this.mobile, required this.desktop});

  @override
  Widget build(BuildContext context) {
    // UI LOGIC: Switch between 1 and 3 columns based on width
    return LayoutBuilder(builder: (context, constraints) {
      return constraints.maxWidth < 600 ? mobile : desktop;
    });
  }
}