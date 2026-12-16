import 'package:flutter/material.dart';
import 'package:easy_trip/consts/dummy_data.dart';
import 'package:easy_trip/models/review_model.dart';
import 'package:easy_trip/models/tour_model.dart';
import 'package:easy_trip/models/user_model.dart';
import 'package:uuid/uuid.dart';

class ToursProvider with ChangeNotifier {
  final List<TourModel> _tours = DummyData.tours
      .map((json) => TourModel.fromJson(json))
      .toList();

  List<TourModel> get getTours {
    return _tours;
  }

  TourModel? findByTourId(String tourId) {
    if (_tours.where((element) => element.id == tourId).isEmpty) {
      return null;
    }
    return _tours.firstWhere((element) => element.id == tourId);
  }

  List<String> get getCountries {
    return _tours.map((tour) => tour.country).toSet().toList();
  }

  List<String> get getCategories {
    return _tours.map((tour) => tour.category).toSet().toList();
  }

  List<TourModel> findByCountry({required String country}) {
    return _tours.where((tour) => tour.country == country).toList();
  }

  List<TourModel> findByCategory({required String categoryName}) {
    return _tours.where((tour) => tour.category == categoryName).toList();
  }

  List<TourModel> get getPopularTours {
    return _tours.where((tour) => tour.rating >= 4.5).toList();
  }

  void addTour({
    required String name,
    required String image,
    required String description,
    required String country,
    required String location,
    required String category,
    required int duration,
    required int price,
    required int maxGroupSize,
    required bool available,
  }) {
    _tours.add(
      TourModel(
        id: const Uuid().v4(),
        name: name,
        image: image,
        description: description,
        country: country,
        location: location,
        category: category,
        duration: duration,
        price: price,
        maxGroupSize: maxGroupSize,
        available: available,
      ),
    );
    notifyListeners();
  }

  void updateTour({
    required String tourId,
    required String name,
    required String image,
    required String description,
    required String country,
    required String location,
    required String category,
    required int duration,
    required int price,
    required int maxGroupSize,
    required bool available,
  }) {
    final int index = _tours.indexWhere((tour) => tour.id == tourId);
    if (index < 0) return;
    final TourModel oldTour = _tours[index];
    _tours[index] = TourModel(
      id: tourId,
      name: name,
      image: image,
      description: description,
      country: country,
      location: location,
      category: category,
      duration: duration,
      price: price,
      maxGroupSize: maxGroupSize,
      available: available,
      rating: oldTour.rating,
      numReviews: oldTour.numReviews,
      reviews: oldTour.reviews,
    );
    notifyListeners();
  }

  void deleteTour({required String tourId}) {
    _tours.removeWhere((tour) => tour.id == tourId);
    notifyListeners();
  }

  void addReview({
    required String tourId,
    required UserModel user,
    required int rating,
    required String comment,
  }) {
    final int index = _tours.indexWhere((tour) => tour.id == tourId);
    if (index < 0) return;
    final TourModel tour = _tours[index];
    final List<ReviewModel> reviews = [
      ...tour.reviews,
      ReviewModel(
        id: const Uuid().v4(),
        name: user.name,
        rating: rating,
        comment: comment,
        userId: user.id,
        createdAt: DateTime.now(),
      ),
    ];
    final int sum = reviews.fold(0, (acc, review) => acc + review.rating);
    _tours[index] = tour.copyWith(
      reviews: reviews,
      numReviews: reviews.length,
      rating: (sum / reviews.length * 10).round() / 10,
    );
    notifyListeners();
  }
}