import '../constants.dart';

class Room {
  final String name, type, desc, image;
  final double price;
  final List<String> facilities;
  const Room(this.name, this.type, this.price, this.desc, this.image,
      this.facilities);
}

const rooms = [
  Room('Cozy Standard Room', 'Standard', 80,
      'A comfortable room with a queen bed, ideal for solo travelers or couples.',
      img2, ['Wi-Fi', 'Breakfast']),
  Room('Deluxe City View', 'Deluxe', 150,
      'Spacious room with a king bed, work desk and a stunning city view.',
      img3, ['Wi-Fi', 'Breakfast', 'Parking']),
  Room('Executive Deluxe', 'Deluxe', 190,
      'Elegant deluxe room with a lounge corner and premium bath amenities.',
      img4, ['Wi-Fi', 'Parking', 'Swimming Pool']),
  Room('Presidential Suite', 'Suite', 320,
      'Our finest suite with a private living area, jacuzzi and panoramic views.',
      img1, ['Wi-Fi', 'Breakfast', 'Parking', 'Swimming Pool']),
];
