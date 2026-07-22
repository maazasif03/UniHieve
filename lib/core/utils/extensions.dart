import 'package:flutter/material.dart';

extension ContextExtensions on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  void showSnackBar(String message) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void push(Widget widget) {
    Navigator.of(this).push(MaterialPageRoute(builder: (_) => widget));
  }

  void pushReplacement(Widget widget) {
    Navigator.of(this).pushReplacement(MaterialPageRoute(builder: (_) => widget));
  }

  void pop() {
    Navigator.of(this).pop();
  }

  // --- Responsive Design Utilities ---
  // Assuming a standard Figma mobile design width of 390.0 and height of 844.0
  static const double _designWidth = 390.0;
  static const double _designHeight = 844.0;

  // Scale width proportionately to screen width
  double w(double width) => (screenWidth / _designWidth) * width;

  // Scale height proportionately to screen height
  double h(double height) => (screenHeight / _designHeight) * height;

  // Scale font sizes
  double sp(double fontSize) {
    // For tablets, we might want to cap the font scaling so it doesn't get ridiculously large
    double scaleFactor = screenWidth / _designWidth;
    return scaleFactor > 1.5 ? fontSize * 1.5 : fontSize * scaleFactor;
  }

  // Scale uniform sizes (like border radius or icons) based on shortest side
  double r(double size) {
    double shortestSide = MediaQuery.of(this).size.shortestSide;
    return (shortestSide / _designWidth) * size;
  }

  // Tablet detection
  bool get isTablet => MediaQuery.of(this).size.shortestSide >= 600;
}

extension StringExtensions on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}
