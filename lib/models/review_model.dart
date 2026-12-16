class ReviewModel {
  final String id;
  final String name;
  final int rating;
  final String comment;
  final String userId;
  final DateTime createdAt;

  ReviewModel({
    required this.id,
    required this.name,
    required this.rating,
    required this.comment,
    required this.userId,
    required this.createdAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json["_id"].toString(),
      name: json["name"],
      rating: (json["rating"] as num).toInt(),
      comment: json["comment"] ?? "",
      userId: json["user"].toString(),
      createdAt: DateTime.parse(json["createdAt"]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "name": name,
      "rating": rating,
      "comment": comment,
      "user": userId,
      "createdAt": createdAt.toIso8601String(),
    };
  }
}