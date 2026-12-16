import 'package:flutter/material.dart';
import 'package:easy_trip/consts/app_colors.dart';

class TourImageWidget extends StatelessWidget {
  const TourImageWidget({
    super.key,
    required this.imageUrl,
    required this.height,
    this.width = double.infinity,
    this.borderRadius = 12.0,
  });

  final String imageUrl;
  final double height;
  final double width;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.network(
        imageUrl,
        // Ključ vezan za adresu slike: svaka slika ima svoj element,
        // pa Flutter ne može da "pozajmi" sliku drugog izleta
        key: ValueKey(imageUrl),
        height: height,
        width: width,
        fit: BoxFit.cover,
        webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            height: height,
            width: width,
            color: AppColors.lightIndicatorColor,
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: height,
            width: width,
            color: AppColors.lightIndicatorColor,
            child: const Icon(
              Icons.landscape_outlined,
              size: 40,
              color: AppColors.lightPrimary,
            ),
          );
        },
      ),
    );
  }
}