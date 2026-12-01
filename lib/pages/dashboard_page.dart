import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/hotel_image.dart';
import 'login_page.dart';
import 'room_list_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  DateTime? checkIn, checkOut;

  String fmt(DateTime? d) =>
      d == null ? 'Select date' : '${d.day}/${d.month}/${d.year}';

  Future<void> pickDate(bool isCheckIn) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: isCheckIn ? now : (checkIn ?? now).add(const Duration(days: 1)),
      firstDate: isCheckIn ? now : (checkIn ?? now),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked == null) return;
    setState(() {
      if (isCheckIn) {
        checkIn = picked;
        if (checkOut != null && !checkOut!.isAfter(picked)) checkOut = null;
      } else {
        checkOut = picked;
      }
    });
  }

  Widget dateBox(String label, DateTime? d, bool isCheckIn) {
    return Expanded(
      child: InkWell(
        onTap: () => pickDate(isCheckIn),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label,
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
            const SizedBox(height: 4),
            Row(children: [
              const Icon(Icons.calendar_month, size: 18, color: kPrimary),
              const SizedBox(width: 6),
              Text(fmt(d), style: const TextStyle(fontWeight: FontWeight.w600)),
            ]),
          ]),
        ),
      ),
    );
  }

  Widget infoTile(IconData icon, String text) => Expanded(
        child: Card(
          elevation: 0,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Column(children: [
              Icon(icon, color: kAccent),
              const SizedBox(height: 6),
              Text(text, style: const TextStyle(fontSize: 12)),
            ]),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Grand Horizon Hotel'),
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (_) => const LoginPage())),
          ),
        ],
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Text('Hello, Guest 👋',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        Text('Find your perfect stay today',
            style: TextStyle(color: Colors.grey.shade600)),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(children: [
            const HotelImage(img1, height: 200, width: double.infinity),
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black87],
                  ),
                ),
              ),
            ),
            const Positioned(
              left: 16,
              bottom: 16,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Grand Horizon Hotel',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
                Row(children: [
                  Icon(Icons.location_on, color: Colors.white70, size: 16),
                  Text(' Kuching, Sarawak',
                      style: TextStyle(color: Colors.white70)),
                  SizedBox(width: 10),
                  Icon(Icons.star, color: Colors.amber, size: 16),
                  Text(' 4.8', style: TextStyle(color: Colors.white70)),
                ]),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 16),
        Row(children: [
          infoTile(Icons.wifi, 'Free Wi-Fi'),
          infoTile(Icons.pool, 'Pool'),
          infoTile(Icons.restaurant, 'Dining'),
          infoTile(Icons.spa, 'Spa'),
        ]),
        const SizedBox(height: 8),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Book Your Stay',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Row(children: [
                dateBox('Check-in', checkIn, true),
                const SizedBox(width: 12),
                dateBox('Check-out', checkOut, false),
              ]),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                icon: const Icon(Icons.search),
                label: const Text('Search Rooms'),
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const RoomListPage())),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 8),
        const Text('About the Hotel',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text(
          'A 5-star riverside hotel offering luxurious rooms, world-class '
          'dining and exceptional service in the heart of the city.',
          style: TextStyle(color: Colors.grey.shade700, height: 1.4),
        ),
      ]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: kPrimary,
        onTap: (i) {
          if (i == 1) {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const RoomListPage()));
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.bed), label: 'Rooms'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
