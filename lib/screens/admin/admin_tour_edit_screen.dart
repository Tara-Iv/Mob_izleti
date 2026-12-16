import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_trip/consts/app_colors.dart';
import 'package:easy_trip/consts/app_constants.dart';
import 'package:easy_trip/models/tour_model.dart';
import 'package:easy_trip/providers/tours_provider.dart';
import 'package:easy_trip/services/my_app_functions.dart';
import 'package:easy_trip/widgets/title_text.dart';

// Admin: dodavanje i izmena izleta (AdminTourEditScreen.jsx).
// arguments: id izleta = izmena; bez argumenta = novi izlet.
class AdminTourEditScreen extends StatefulWidget {
  static const routName = "/AdminTourEditScreen";
  const AdminTourEditScreen({super.key});

  @override
  State<AdminTourEditScreen> createState() => _AdminTourEditScreenState();
}

class _AdminTourEditScreenState extends State<AdminTourEditScreen> {
  // Vrednost u padajućem meniju za "+ Dodaj novu državu"
  static const String _otherCountry = "__other__";

  late final TextEditingController _nameController,
      _imageController,
      _descriptionController,
      _customCountryController,
      _locationController,
      _durationController,
      _priceController,
      _maxGroupSizeController;
  String? _country;
  String? _category;
  bool _available = true;
  String? _tourId;
  bool _isInit = true;

  @override
  void initState() {
    _nameController = TextEditingController();
    _imageController = TextEditingController();
    _descriptionController = TextEditingController();
    _customCountryController = TextEditingController();
    _locationController = TextEditingController();
    _durationController = TextEditingController(text: "1");
    _priceController = TextEditingController(text: "0");
    _maxGroupSizeController = TextEditingController(text: "10");
    super.initState();
  }

  @override
  void didChangeDependencies() {
    if (_isInit) {
      _tourId = ModalRoute.of(context)!.settings.arguments as String?;
      if (_tourId != null) {
        final TourModel? tour = Provider.of<ToursProvider>(
          context,
          listen: false,
        ).findByTourId(_tourId!);
        if (tour != null) {
          _nameController.text = tour.name;
          _imageController.text = tour.image;
          _descriptionController.text = tour.description;
          if (AppConstants.countriesList.contains(tour.country)) {
            _country = tour.country;
          } else {
            _country = _otherCountry;
            _customCountryController.text = tour.country;
          }
          _locationController.text = tour.location;
          _category = AppConstants.categoriesList.contains(tour.category)
              ? tour.category
              : null;
          _durationController.text = "${tour.duration}";
          _priceController.text = "${tour.price}";
          _maxGroupSizeController.text = "${tour.maxGroupSize}";
          _available = tour.available;
        }
      }
      _isInit = false;
    }
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _imageController.dispose();
    _descriptionController.dispose();
    _customCountryController.dispose();
    _locationController.dispose();
    _durationController.dispose();
    _priceController.dispose();
    _maxGroupSizeController.dispose();
    super.dispose();
  }

  bool get _isEditing => _tourId != null;

  Future<void> _saveFct() async {
    FocusScope.of(context).unfocus();
    final String finalCountry = _country == _otherCountry
        ? _customCountryController.text.trim()
        : (_country ?? "");

    if (finalCountry.isEmpty) {
      await _showError("Molimo unesite ili izaberite državu.");
      return;
    }
    if (_nameController.text.trim().isEmpty ||
        _imageController.text.trim().isEmpty ||
        _descriptionController.text.trim().isEmpty ||
        _locationController.text.trim().isEmpty ||
        _category == null) {
      await _showError("Popunite sva polja.");
      return;
    }

    final toursProvider = Provider.of<ToursProvider>(context, listen: false);
    final int duration = int.tryParse(_durationController.text) ?? 1;
    final int price = int.tryParse(_priceController.text) ?? 0;
    final int maxGroupSize = int.tryParse(_maxGroupSizeController.text) ?? 10;

    if (_isEditing) {
      toursProvider.updateTour(
        tourId: _tourId!,
        name: _nameController.text.trim(),
        image: _imageController.text.trim(),
        description: _descriptionController.text.trim(),
        country: finalCountry,
        location: _locationController.text.trim(),
        category: _category!,
        duration: duration,
        price: price,
        maxGroupSize: maxGroupSize,
        available: _available,
      );
    } else {
      toursProvider.addTour(
        name: _nameController.text.trim(),
        image: _imageController.text.trim(),
        description: _descriptionController.text.trim(),
        country: finalCountry,
        location: _locationController.text.trim(),
        category: _category!,
        duration: duration,
        price: price,
        maxGroupSize: maxGroupSize,
        available: _available,
      );
    }
    MyAppFunctions.showSnackBar(
      context: context,
      message: _isEditing ? "Izlet uspešno ažuriran." : "Izlet uspešno dodat.",
    );
    Navigator.pop(context);
  }

  Future<void> _showError(String message) async {
    await MyAppFunctions.showErrorOrWarningDialog(
      context: context,
      subtitle: message,
      fct: () {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(title: const Text("Admin: Izleti")),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Card(
            color: AppColors.lightCardColor,
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: TitlesTextWidget(
                      label: _isEditing ? "Izmeni izlet" : "Dodaj novi izlet",
                      fontSize: 24,
                      color: AppColors.lightDarkPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _label("Naziv izleta"),
                  TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      hintText: "Unesite naziv",
                    ),
                  ),
                  const SizedBox(height: 16),
                  _label("URL slike"),
                  TextField(
                    controller: _imageController,
                    keyboardType: TextInputType.url,
                    decoration: const InputDecoration(
                      hintText: "Unesite URL slike",
                    ),
                  ),
                  const SizedBox(height: 16),
                  _label("Opis"),
                  TextField(
                    controller: _descriptionController,
                    minLines: 4,
                    maxLines: 8,
                    decoration: const InputDecoration(
                      hintText: "Unesite opis izleta",
                    ),
                  ),
                  const SizedBox(height: 16),
                  _label("Država"),
                  _dropdown(
                    value: _country,
                    hint: "Izaberite državu",
                    items: [
                      ...AppConstants.countriesList.map(
                        (country) => DropdownMenuItem(
                          value: country,
                          child: Text(country),
                        ),
                      ),
                      const DropdownMenuItem(
                        value: _otherCountry,
                        child: Text("+ Dodaj novu državu"),
                      ),
                    ],
                    onChanged: (value) => setState(() => _country = value),
                  ),
                  if (_country == _otherCountry) ...[
                    const SizedBox(height: 8),
                    TextField(
                      controller: _customCountryController,
                      decoration: const InputDecoration(
                        hintText: "Unesite naziv nove države",
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  _label("Lokacija"),
                  TextField(
                    controller: _locationController,
                    decoration: const InputDecoration(
                      hintText: "npr. Rim, Italija",
                    ),
                  ),
                  const SizedBox(height: 16),
                  _label("Kategorija"),
                  _dropdown(
                    value: _category,
                    hint: "Izaberite kategoriju",
                    items: AppConstants.categoriesList
                        .map(
                          (category) => DropdownMenuItem(
                            value: category,
                            child: Text(category),
                          ),
                        )
                        .toList(),
                    onChanged: (value) => setState(() => _category = value),
                  ),
                  const SizedBox(height: 16),
                  _label("Trajanje (dani)"),
                  _numberField(_durationController),
                  const SizedBox(height: 16),
                  _label("Cena po osobi (RSD)"),
                  _numberField(_priceController),
                  const SizedBox(height: 16),
                  _label("Maksimalna veličina grupe"),
                  _numberField(_maxGroupSizeController),
                  const SizedBox(height: 8),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: const Text("Izlet je dostupan"),
                    value: _available,
                    onChanged: (value) {
                      setState(() => _available = value ?? true);
                    },
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        await _saveFct();
                      },
                      child: Text(
                        _isEditing ? "Sačuvaj izmene" : "Dodaj izlet",
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }

  Widget _numberField(TextEditingController controller) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
    );
  }

  Widget _dropdown({
    required String? value,
    required String hint,
    required List<DropdownMenuItem<String>> items,
    required ValueChanged<String?> onChanged,
  }) {
    return InputDecorator(
      decoration: const InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: Text(hint),
          items: items,
          onChanged: onChanged,
        ),
      ),
    );
  }
}