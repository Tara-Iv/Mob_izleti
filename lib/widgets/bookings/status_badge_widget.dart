import 'package:flutter/material.dart';

class StatusBadgeWidget extends StatelessWidget {
  const StatusBadgeWidget({super.key, required this.status});

  final String status;

  String get _text {
    switch (status) {
      case "confirmed":
        return "Potvrđena";
      case "cancelled":
        return "Otkazana";
      case "completed":
        return "Završena";
      default:
        return "Na čekanju";
    }
  }

  Color get _color {
    switch (status) {
      case "confirmed":
        return const Color(0xff198754);
      case "cancelled":
        return const Color(0xffdc3545);
      case "completed":
        return const Color(0xff0dcaf0);
      default:
        return const Color(0xffffc107);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: _color,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        _text,
        style: TextStyle(
          color: status == "pending" || status == "completed"
              ? Colors.black87
              : Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}