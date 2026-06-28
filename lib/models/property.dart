class Property {
  final String id;
  final String name;
  final String location;
  final String address;
  final String type; // 'Apartment' or 'Duplex'
  final String category; // 'Mandi Estate' or 'Gurgaon'
  final int bhk;
  final int bathrooms;
  final int sqft;
  final double priceInLakhs; // e.g. 70 = ₹70 Lakhs, 100 = ₹1 Cr
  final String description;
  final List<String> highlights;
  final List<String> amenities;
  final String imageUrl;
  final List<String> galleryUrls;
  final bool isFeatured;
  final String? videoUrl; // Instagram video URL

  const Property({
    required this.id,
    required this.name,
    required this.location,
    required this.address,
    required this.type,
    this.category = 'Mandi Estate',
    required this.bhk,
    required this.bathrooms,
    required this.sqft,
    required this.priceInLakhs,
    required this.description,
    required this.highlights,
    required this.amenities,
    required this.imageUrl,
    required this.galleryUrls,
    this.isFeatured = false,
    this.videoUrl,
  });

  String get formattedPrice {
    if (priceInLakhs >= 100) {
      final crore = priceInLakhs / 100;
      return '₹${crore % 1 == 0 ? crore.toInt() : crore} Cr';
    }
    return '₹${priceInLakhs % 1 == 0 ? priceInLakhs.toInt() : priceInLakhs} Lakhs';
  }

  String get shortSpec => '$bhk BHK · $sqft sqft · $type';
}
