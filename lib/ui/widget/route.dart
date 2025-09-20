import 'package:flutter/material.dart';

class MRoute {
  static push(context, page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  static replace(context, page) {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  static pop(context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  static top(context, page) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => page),
          (_) => false,
    );
  }
}
