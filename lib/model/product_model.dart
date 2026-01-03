class ProductModel {
  final int id;
  final String? title;
  final double? price;
  final double? rating;
  final String? brand;
  final int? reviewsCount;
  final List<String> images;
  final String? thumbnail;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.rating,
    required this.brand,
    required this.reviewsCount,
    required this.images,
    required this.thumbnail,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final result = json;
    return ProductModel(
      id: result['id'] ?? 0,
      title: result['title'] ?? '',
      price: result['price'] ?? 0,
      rating: result['rating'] ?? 0,
      brand: result['brand'] ?? '',
      reviewsCount: result['reviews'].length ?? 0,
      images: (result['images'] as List<dynamic>)
          .map((e) => e.toString())
          .toList(),

      thumbnail: result['thumbnail'] ?? '',
    );
  }
}
