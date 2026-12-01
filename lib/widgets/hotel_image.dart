import 'package:flutter/material.dart';

/// Shared network image with a fallback so the UI never breaks offline.
class HotelImage extends StatelessWidget {
  final String url;
  final double? height;
  final double? width;
  const HotelImage(this.url, {super.key, this.height, this.width});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      height: height,
      width: width,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Container(
        height: height,
        width: width,
        color: Colors.grey.shade300,
        child: const Icon(Icons.hotel, size: 40, color: Colors.grey),
      ),
    );
  }
}
