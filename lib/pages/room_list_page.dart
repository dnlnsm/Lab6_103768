import 'package:flutter/material.dart';
import '../constants.dart';
import '../models/room.dart';
import '../widgets/hotel_image.dart';

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});
  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  double maxPrice = 350;
  String roomType = 'All';
  final Set<String> selectedFacilities = {};
  final Set<String> expanded = {};

  static const facilityOptions = ['Wi-Fi', 'Breakfast', 'Parking', 'Swimming Pool'];
  static const typeOptions = ['All', 'Standard', 'Deluxe', 'Suite'];

  IconData facilityIcon(String f) {
    switch (f) {
      case 'Wi-Fi':
        return Icons.wifi;
      case 'Breakfast':
        return Icons.free_breakfast;
      case 'Parking':
        return Icons.local_parking;
      default:
        return Icons.pool;
    }
  }

  List<Room> get filtered => rooms.where((r) {
        final okPrice = r.price <= maxPrice;
        final okType = roomType == 'All' || r.type == roomType;
        final okFac = selectedFacilities.every(r.facilities.contains);
        return okPrice && okType && okFac;
      }).toList();

  Widget sectionTitle(String t) => Padding(
        padding: const EdgeInsets.only(top: 12, bottom: 4),
        child: Text(t,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      );

  Widget filterCard() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Filters',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          // Slider
          sectionTitle('Max price: RM ${maxPrice.round()} / night'),
          Slider(
            value: maxPrice,
            min: 50,
            max: 400,
            divisions: 35,
            label: 'RM ${maxPrice.round()}',
            activeColor: kPrimary,
            onChanged: (v) => setState(() => maxPrice = v),
          ),
          // Radio buttons
          sectionTitle('Room type'),
          Wrap(
            spacing: 4,
            children: typeOptions
                .map((t) => Row(mainAxisSize: MainAxisSize.min, children: [
                      Radio<String>(
                        value: t,
                        groupValue: roomType,
                        activeColor: kPrimary,
                        onChanged: (v) => setState(() => roomType = v!),
                      ),
                      Text(t),
                      const SizedBox(width: 8),
                    ]))
                .toList(),
          ),
          // Checkboxes
          sectionTitle('Facilities'),
          Wrap(
            spacing: 4,
            children: facilityOptions
                .map((f) => Row(mainAxisSize: MainAxisSize.min, children: [
                      Checkbox(
                        value: selectedFacilities.contains(f),
                        activeColor: kPrimary,
                        onChanged: (v) => setState(() {
                          v! ? selectedFacilities.add(f) : selectedFacilities.remove(f);
                        }),
                      ),
                      Text(f),
                      const SizedBox(width: 8),
                    ]))
                .toList(),
          ),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = filtered;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Rooms'),
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        filterCard(),
        const SizedBox(height: 12),
        Text('${list.length} room(s) found',
            style: TextStyle(color: Colors.grey.shade700)),
        const SizedBox(height: 8),
        if (list.isEmpty)
          const Padding(
            padding: EdgeInsets.all(32),
            child: Center(child: Text('No rooms match your filters.')),
          )
        else
          // Expansion Panel
          ExpansionPanelList(
            elevation: 1,
            expandedHeaderPadding: EdgeInsets.zero,
            expansionCallback: (i, isOpen) => setState(() {
              final n = list[i].name;
              isOpen ? expanded.remove(n) : expanded.add(n);
            }),
            children: list.map((r) {
              return ExpansionPanel(
                canTapOnHeader: true,
                isExpanded: expanded.contains(r.name),
                headerBuilder: (_, _) => ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: HotelImage(r.image, height: 60, width: 60),
                  ),
                  title: Text(r.name,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${r.type} • RM ${r.price.round()} / night',
                      style: const TextStyle(color: kAccent)),
                ),
                body: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: HotelImage(r.image,
                          height: 150, width: double.infinity),
                    ),
                    const SizedBox(height: 10),
                    Text(r.desc, style: const TextStyle(height: 1.4)),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      children: r.facilities
                          .map((f) => Chip(
                                avatar: Icon(facilityIcon(f), size: 16, color: kPrimary),
                                label: Text(f),
                              ))
                          .toList(),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${r.name} selected'))),
                      child: const Text('Book Now'),
                    ),
                  ]),
                ),
              );
            }).toList(),
          ),
      ]),
    );
  }
}
