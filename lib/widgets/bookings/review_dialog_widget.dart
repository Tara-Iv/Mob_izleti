import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/models/booking_model.dart';
import 'package:easy_trip/providers/bookings_provider.dart';
import 'package:easy_trip/providers/tours_provider.dart';
import 'package:easy_trip/providers/user_provider.dart';
import 'package:easy_trip/services/my_app_functions.dart';

class ReviewDialogWidget extends StatefulWidget {
  const ReviewDialogWidget({super.key, required this.booking});

  final BookingModel booking;

  static Future<void> show({
    required BuildContext context,
    required BookingModel booking,
  }) async {
    await showDialog(
      context: context,
      builder: (context) => ReviewDialogWidget(booking: booking),
    );
  }

  @override
  State<ReviewDialogWidget> createState() => _ReviewDialogWidgetState();
}

class _ReviewDialogWidgetState extends State<ReviewDialogWidget> {
  int _rating = 0;
  bool _ratingMissing = false;
  late final TextEditingController _commentController;

  @override
  void initState() {
    _commentController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submitFct() {
    if (_rating == 0) {
      setState(() => _ratingMissing = true);
      return;
    }
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final toursProvider = Provider.of<ToursProvider>(context, listen: false);
    final bookingsProvider = Provider.of<BookingsProvider>(
      context,
      listen: false,
    );
    toursProvider.addReview(
      tourId: widget.booking.tourId,
      user: userProvider.getUser!,
      rating: _rating,
      comment: _commentController.text.trim(),
    );
    bookingsProvider.markAsRated(bookingId: widget.booking.id);
    MyAppFunctions.showSnackBar(
      context: context,
      message: "Hvala na recenziji!",
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      titlePadding: const EdgeInsets.fromLTRB(20, 16, 8, 0),
      title: Row(
        children: [
          const Expanded(child: Text("Ocenite izlet")),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.booking.tourName,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            const Text("Vaša ocena"),
            const SizedBox(height: 4),
            Row(
              children: [1, 2, 3, 4, 5]
                  .map(
                    (star) => IconButton(
                      padding: EdgeInsets.zero,
                      visualDensity: VisualDensity.compact,
                      onPressed: () => setState(() {
                        _rating = star;
                        _ratingMissing = false;
                      }),
                      icon: Icon(
                        Icons.star,
                        size: 34,
                        color: star <= _rating
                            ? const Color(0xfff6ad55)
                            : const Color(0xffe2e8f0),
                      ),
                    ),
                  )
                  .toList(),
            ),
            if (_ratingMissing)
              const Text(
                "Molimo izaberite ocenu.",
                style: TextStyle(color: Color(0xffdc3545)),
              ),
            const SizedBox(height: 16),
            const Text("Komentar (opciono)"),
            const SizedBox(height: 6),
            TextField(
              controller: _commentController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: "Podelite svoj utisak...",
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitFct,
                child: const Text("Pošalji recenziju"),
              ),
            ),
          ],
        ),
      ),
      backgroundColor: AppColors.lightCardColor,
    );
  }
}