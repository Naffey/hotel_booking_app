class Room {
  final String id;
  final String name;
  final String type; // Standard, Deluxe, Suite
  final double pricePerNight;
  final String shortDescription;
  final String fullDetails;
  final String imageUrl;
  final List<String> facilities;
  final int maxGuests;
  final String bedType;
  final String sizeSqm;
  bool isExpanded;

  Room({
    required this.id,
    required this.name,
    required this.type,
    required this.pricePerNight,
    required this.shortDescription,
    required this.fullDetails,
    required this.imageUrl,
    required this.facilities,
    required this.maxGuests,
    required this.bedType,
    required this.sizeSqm,
    this.isExpanded = false,
  });
}

List<Room> getSampleRooms() {
  return [
    Room(
      id: 'r1',
      name: 'Garden View Standard',
      type: 'Standard',
      pricePerNight: 180,
      shortDescription: 'Cozy room overlooking the tropical courtyard garden.',
      fullDetails:
          'Ideal for solo travelers or couples seeking comfort and value. Includes soundproof windows, ergonomic workspace, rainfall shower, and complimentary bottled water.',
      imageUrl:
          'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=800',
      facilities: ['Wi-Fi', 'Parking'],
      maxGuests: 2,
      bedType: '1 Queen Bed',
      sizeSqm: '28 m²',
      isExpanded: true, // Expanded by default so ExpansionPanel is visible right away
    ),
    Room(
      id: 'r2',
      name: 'Sunset Deluxe King',
      type: 'Deluxe',
      pricePerNight: 320,
      shortDescription: 'Spacious balcony room with warm coastal sunset views.',
      fullDetails:
          'Features a private furnished balcony, plush king-size bedding, smart TV with streaming, minibar, and daily buffet breakfast at Horizon Kitchen.',
      imageUrl:
          'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=800',
      facilities: ['Wi-Fi', 'Breakfast', 'Parking', 'Swimming Pool'],
      maxGuests: 2,
      bedType: '1 King Bed',
      sizeSqm: '40 m²',
    ),
    Room(
      id: 'r3',
      name: 'Twin City Deluxe',
      type: 'Deluxe',
      pricePerNight: 290,
      shortDescription: 'Modern twin-bed layout designed for friends or colleagues.',
      fullDetails:
          'Equipped with two super-single beds, high-speed fiber Wi-Fi, espresso maker, blackout curtains, and full access to the rooftop infinity pool.',
      imageUrl:
          'https://images.unsplash.com/photo-1566665797739-1674de7a421a?w=800',
      facilities: ['Wi-Fi', 'Breakfast', 'Swimming Pool'],
      maxGuests: 2,
      bedType: '2 Twin Beds',
      sizeSqm: '38 m²',
    ),
    Room(
      id: 'r4',
      name: 'Horizon Executive Suite',
      type: 'Suite',
      pricePerNight: 540,
      shortDescription: 'Panoramic corner suite with separate lounge and soaking tub.',
      fullDetails:
          'Our signature luxury suite offers a separate living area, deep freestanding tub, walk-in wardrobe, priority valet parking, complimentary breakfast, and exclusive lounge access.',
      imageUrl:
          'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800',
      facilities: ['Wi-Fi', 'Breakfast', 'Parking', 'Swimming Pool'],
      maxGuests: 4,
      bedType: '1 King Bed + Sofa Bed',
      sizeSqm: '68 m²',
    ),
  ];
}