import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/consts/validator.dart';
import 'package:easy_trip/models/tour_model.dart';
import 'package:easy_trip/providers/bookings_provider.dart';
import 'package:easy_trip/providers/tours_provider.dart';
import 'package:easy_trip/providers/user_provider.dart';
import 'package:easy_trip/screens/bookings_screen.dart';
import 'package:easy_trip/services/my_app_functions.dart';
import 'package:easy_trip/widgets/message_widget.dart';
import 'package:easy_trip/widgets/subtitle_text.dart';
import 'package:easy_trip/widgets/title_text.dart';

class BookingScreen extends StatefulWidget {
  static const routName = "/BookingScreen";
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? _travelDate;
  int _numPersons = 1;
  late final TextEditingController _phoneController;
  final _formkey = GlobalKey<FormState>();

  @override
  void initState() {
    _phoneController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _travelDate ?? now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
      helpText: "Izaberite datum polaska",
      cancelText: "Otkaži",
      confirmText: "Izaberi",
    );
    if (picked != null) {
      setState(() {
        _travelDate = picked;
        _numPersons = 1;
      });
    }
  }

  Future<void> _bookFct(TourModel tour, int availableSpots) async {
    FocusScope.of(context).unfocus();
    final isValid = _formkey.currentState!.validate();
    if (_travelDate == null) {
      await MyAppFunctions.showErrorOrWarningDialog(
        context: context,
        subtitle: "Molimo izaberite datum.",
        fct: () {},
      );
      return;
    }
    if (!isValid) return;
    if (_numPersons > availableSpots) {
      await MyAppFunctions.showErrorOrWarningDialog(
        context: context,
        subtitle: "Nema dovoljno slobodnih mesta za izabrani datum.",
        fct: () {},
      );
      return;
    }
    if (!mounted) return;

    final bookingsProvider = Provider.of<BookingsProvider>(
      context,
      listen: false,
    );
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final String? error = bookingsProvider.addBooking(
      tour: tour,
      user: userProvider.getUser!,
      numPersons: _numPersons,
      travelDate: _travelDate!,
      contactPhone: _phoneController.text,
    );
    if (error != null) {
      await MyAppFunctions.showErrorOrWarningDialog(
        context: context,
        subtitle: error,
        fct: () {},
      );
      return;
    }

    await MyAppFunctions.showSuccessDialog(
      context: context,
      subtitle: "Rezervacija uspešno kreirana!",
      fct: () {
        Navigator.of(context).pushNamedAndRemoveUntil(
          BookingsScreen.routName,
          (route) => route.isFirst,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final String tourId = ModalRoute.of(context)!.settings.arguments as String;
    final TourModel? tour = Provider.of<ToursProvider>(context)
        .findByTourId(tourId);
    final bookingsProvider = Provider.of<BookingsProvider>(context);
    if (tour == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Rezervacija izleta")),
        body: const Padding(
          padding: EdgeInsets.all(16),
          child: MessageWidget(text: "Izlet nije pronađen", variant: "danger"),
        ),
      );
    }
    final int price = tour.price;
    final int maxGroupSize = tour.maxGroupSize;
    final int totalPrice = price * _numPersons;
    final int? availableSpots = _travelDate == null
        ? null
        : bookingsProvider.getAvailableSpots(tour: tour, date: _travelDate!);
    final int maxPersons = availableSpots ?? maxGroupSize;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(title: const Text("Rezervacija izleta")),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionCard(
                title: "Detalji izleta",
                children: [
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      Text(
                        tour.name,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.lightPrimary,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          tour.category,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  _iconRow(
                    Icons.location_on,
                    AppColors.lightPrimary,
                    tour.location,
                  ),
                  const Divider(height: 24),
                  _iconRow(
                    Icons.schedule,
                    AppColors.lightSubtitleColor,
                    "Trajanje: ${MyAppFunctions.durationText(tour.duration)}",
                  ),
                  const Divider(height: 24),
                  _iconRow(
                    Icons.groups,
                    AppColors.lightSubtitleColor,
                    "Maksimalna veličina grupe: $maxGroupSize",
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const TitlesTextWidget(
                label: "Podaci o rezervaciji",
                color: AppColors.lightDarkPrimary,
              ),
              const SizedBox(height: 12),
              Form(
                key: _formkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: _pickDate,
                      borderRadius: BorderRadius.circular(12),
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.calendar_month_outlined),
                          labelText: "Datum polaska",
                        ),
                        child: Text(
                          _travelDate == null
                              ? "Izaberite datum"
                              : MyAppFunctions.formatDate(_travelDate!),
                        ),
                      ),
                    ),
                    if (availableSpots != null) ...[
                      const SizedBox(height: 12),
                      availableSpots > 0
                          ? MessageWidget(
                              child: Text.rich(
                                TextSpan(
                                  text: "Slobodno mesta za izabrani datum: ",
                                  children: [
                                    TextSpan(
                                      text: "$availableSpots",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    TextSpan(text: " / $maxGroupSize"),
                                  ],
                                ),
                              ),
                            )
                          : const MessageWidget(
                              text: "Nema slobodnih mesta za izabrani datum. Izaberite drugi datum.",
                              variant: "danger",
                            ),
                    ],
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Icon(
                          Icons.groups_outlined,
                          color: AppColors.lightSubtitleColor,
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: SubtitleTextWidget(label: "Broj osoba"),
                        ),
                        IconButton(
                          onPressed: _travelDate != null && _numPersons > 1
                              ? () => setState(() => _numPersons--)
                              : null,
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        TitlesTextWidget(label: "$_numPersons"),
                        IconButton(
                          onPressed:
                              _travelDate != null && _numPersons < maxPersons
                              ? () => setState(() => _numPersons++)
                              : null,
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                    SubtitleTextWidget(
                      label: _travelDate == null
                          ? "Prvo izaberite datum polaska"
                          : "Maksimalno $maxPersons",
                      fontSize: 13,
                      color: AppColors.lightSubtitleColor,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.done,
                      decoration: const InputDecoration(
                        labelText: "Kontakt telefon",
                        hintText: "Unesite broj telefona",
                        prefixIcon: Icon(Icons.phone_outlined),
                      ),
                      validator: (value) {
                        return MyValidators.phoneValidator(value);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const TitlesTextWidget(
                label: "Pregled cene",
                color: AppColors.lightDarkPrimary,
              ),
              const SizedBox(height: 12),
              Card(
                color: AppColors.lightCardColor,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    children: [
                      _priceRow(
                        "Cena po osobi",
                        MyAppFunctions.formatPrice(price),
                      ),
                      const SizedBox(height: 8),
                      _priceRow("Broj osoba:", "$_numPersons"),
                      const Divider(height: 24),
                      _priceRow(
                        "Ukupno:",
                        MyAppFunctions.formatPrice(totalPrice),
                        isTotal: true,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.check),
                  label: const Text("Potvrdi rezervaciju"),
                  // Dugme je isključeno dok nema datuma ili slobodnih mesta
                  onPressed: availableSpots == null || availableSpots == 0
                      ? null
                      : () async {
                          await _bookFct(tour, availableSpots);
                        },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _priceRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: SubtitleTextWidget(
            label: label,
            fontSize: 16,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        SubtitleTextWidget(
          label: value,
          fontSize: isTotal ? 18 : 16,
          fontWeight: FontWeight.bold,
          color: isTotal ? AppColors.lightPrimary : null,
        ),
      ],
    );
  }

  Widget _sectionCard({required String title, required List<Widget> children}) {
    return Card(
      color: AppColors.lightCardColor,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TitlesTextWidget(label: title, color: AppColors.lightDarkPrimary),
            const SizedBox(height: 14),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _iconRow(IconData icon, Color color, String text) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 10),
        Expanded(child: SubtitleTextWidget(label: text, fontSize: 15)),
      ],
    );
  }
}