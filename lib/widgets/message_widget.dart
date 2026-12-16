import 'package:flutter/material.dart';

class MessageWidget extends StatelessWidget {
  const MessageWidget({
    super.key,
    this.text,
    this.child,
    this.variant = "info",
  });

  final String? text;
  final Widget? child;
  final String variant;

  Color get _backgroundColor {
    switch (variant) {
      case "danger":
        return const Color(0xfff8d7da);
      case "success":
        return const Color(0xffd1e7dd);
      default:
        return const Color(0xffcff4fc);
    }
  }

  Color get _textColor {
    switch (variant) {
      case "danger":
        return const Color(0xff842029);
      case "success":
        return const Color(0xff0f5132);
      default:
        return const Color(0xff055160);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: DefaultTextStyle.merge(
        style: TextStyle(color: _textColor, fontSize: 15),
        child: child ?? Text(text ?? ""),
      ),
    );
  }
}