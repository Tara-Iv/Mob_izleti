import 'package:flutter/material.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/widgets/subtitle_text.dart';

class RatingWidget extends StatelessWidget {
  const RatingWidget({
    super.key,
    required this.value,
    this.text,
    this.size = 18,
  });

  final double value;
  final String? text;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...[1, 2, 3, 4, 5].map((star) {
          IconData icon;
          if (value >= star) {
            icon = Icons.star;
          } else if (value >= star - 0.5) {
            icon = Icons.star_half;
          } else {
            icon = Icons.star_border;
          }
          return Icon(icon, color: const Color(0xfff6ad55), size: size);
        }),
        if (text != null) ...[
          const SizedBox(width: 6),
          SubtitleTextWidget(
            label: text!,
            fontSize: size * 0.8,
            color: AppColors.lightSubtitleColor,
          ),
        ],
      ],
    );
  }
}