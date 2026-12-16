import 'package:easy_trip/models/review_model.dart';

class TourModel {
  final String id;
  final String name;
  final String image;
  final String description;
  final String country;
  final String location;
  final String category;
  final int duration;
  final int price;
  final int maxGroupSize;
  final bool available;
  final double rating;
  final int numReviews;
  final List<ReviewModel> reviews;

  TourModel({
    required this.id,
    required this.name,
    required this.image,
    required this.description,
    required this.country,
    required this.location,
    required this.category,
    required this.duration,
    required this.price,
    required this.maxGroupSize,
    required this.available,
    this.rating = 0,
    this.numReviews = 0,
    this.reviews = const [],
  });

  // JSON (sa servera ili iz DummyData) -> TourModel
  factory TourModel.fromJson(Map<String, dynamic> json) {
    final List reviewsJson = json["reviews"] ?? [];
    return TourModel(
      id: json["_id"].toString(),
      name: json["name"],
      image: json["image"],
      description: json["description"],
      country: json["country"],
      location: json["location"],
      category: json["category"],
      duration: (json["duration"] as num).toInt(),
      price: (json["price"] as num).toInt(),
      maxGroupSize: (json["maxGroupSize"] as num).toInt(),
      available: json["available"] ?? true,
      rating: (json["rating"] as num? ?? 0).toDouble(),
      numReviews: (json["numReviews"] as num? ?? 0).toInt(),
      reviews: reviewsJson
          .map((review) => ReviewModel.fromJson(review))
          .toList(),
    );
  }

  // TourModel -> JSON (ovo šaljemo serveru kad admin doda ili izmeni izlet)
  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "name": name,
      "image": image,
      "description": description,
      "country": country,
      "location": location,
      "category": category,
      "duration": duration,
      "price": price,
      "maxGroupSize": maxGroupSize,
      "available": available,
      "rating": rating,
      "numReviews": numReviews,
      "reviews": reviews.map((review) => review.toJson()).toList(),
    };
  }

  TourModel copyWith({
    double? rating,
    int? numReviews,
    List<ReviewModel>? reviews,
  }) {
    return TourModel(
      id: id,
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
      rating: rating ?? this.rating,
      numReviews: numReviews ?? this.numReviews,
      reviews: reviews ?? this.reviews,
    );
  }
}