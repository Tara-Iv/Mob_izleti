import 'package:flutter/material.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/widgets/subtitle_text.dart';

class MyAppFunctions {
  static Future<void> showErrorOrWarningDialog({
    required BuildContext context,
    required String subtitle,
    bool isError = true,
    required Function fct,
    String confirmText = "OK",
    String cancelText = "Otkaži",
  }) async {
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isError ? Icons.error_outline : Icons.warning_amber_rounded,
                size: 60,
                color: isError ? Colors.red : Colors.orange,
              ),
              const SizedBox(height: 16.0),
              SubtitleTextWidget(
                label: subtitle,
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16.0),
              // Wrap umesto Row: duža dugmad prelaze u novi red
              Wrap(
                alignment: WrapAlignment.center,
                children: [
                  Visibility(
                    visible: !isError,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: SubtitleTextWidget(
                        label: cancelText,
                        color: AppColors.lightSubtitleColor,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                      fct();
                    },
                    child: SubtitleTextWidget(
                      label: confirmText,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  static Future<void> showSuccessDialog({
    required BuildContext context,
    required String subtitle,
    required Function fct,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle_outline,
                size: 60,
                color: Colors.green,
              ),
              const SizedBox(height: 16.0),
              SubtitleTextWidget(
                label: subtitle,
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16.0),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  fct();
                },
                child: const SubtitleTextWidget(
                  label: "OK",
                  color: AppColors.lightPrimary,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Kratka poruka na dnu ekrana 
  static void showSnackBar({
    required BuildContext context,
    required String message,
    bool isError = false,
  }) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: isError
            ? const Color(0xffdc3545)
            : const Color(0xff198754),
      ),
    );
  }

  // 12000 -> "12.000 RSD" 
  static String formatPrice(num price) {
    final String digits = price.round().toString();
    final StringBuffer buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(digits[i]);
    }
    return "${buffer.toString()} RSD";
  }

  // DateTime -> "20.01.2027."
  static String formatDate(DateTime date) {
    final String day = date.day.toString().padLeft(2, '0');
    final String month = date.month.toString().padLeft(2, '0');
    return "$day.$month.${date.year}.";
  }

  static String durationText(int duration) {
    return "$duration ${duration == 1 ? 'dan' : 'dana'}";
  }

  static String personsText(int numPersons) {
    return "$numPersons ${numPersons == 1 ? 'osoba' : 'osobe'}";
  }
}