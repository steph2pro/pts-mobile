class Destination {
  final String id;
  final String name;
  final String location;
  final String description;
  final double price;
  final double rating;
  final double distance;
  final String imageUrl;
  final List<String> gallery;

  Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.price,
    required this.rating,
    required this.distance,
    required this.imageUrl,
    required this.gallery,
  });
}
