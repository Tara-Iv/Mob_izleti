import 'package:flutter/material.dart';
import 'package:easy_trip/consts/app_colors.dart';

class CategoryChipWidget extends StatelessWidget {
  const CategoryChipWidget({
    super.key,
    required this.label,
    this.isSelected = false,
    this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  IconData? _iconForCategory() {
    switch (label) {
      case "Kultura":
        return Icons.museum_outlined;
      case "Istorija":
        return Icons.account_balance_outlined;
      case "Priroda":
        return Icons.forest_outlined;
      case "Romantika":
        return Icons.favorite_border;
      case "Avantura":
        return Icons.hiking;
      case "Sport":
        return Icons.sports_soccer;
      case "Luksuz":
        return Icons.diamond_outlined;
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.lightPrimary : Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.lightPrimary),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_iconForCategory() != null) ...[
                Icon(
                  _iconForCategory(),
                  size: 18,
                  color: isSelected ? Colors.white : AppColors.lightPrimary,
                ),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : AppColors.lightPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}