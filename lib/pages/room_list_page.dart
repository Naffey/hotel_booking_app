import 'package:flutter/material.dart';
import '../models/room.dart';

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  final List<Room> _allRooms = getSampleRooms();

  // Slider state
  double _maxPrice = 600;

  // Radio Button state
  String _selectedRoomType = 'All';
  final List<String> _roomTypes = ['All', 'Standard', 'Deluxe', 'Suite'];

  // Checkbox state
  final Map<String, bool> _selectedFacilities = {
    'Wi-Fi': true,
    'Breakfast': false,
    'Parking': false,
    'Swimming Pool': false,
  };

  List<Room> get _filteredRooms {
    final activeFacilities = _selectedFacilities.entries
        .where((e) => e.value)
        .map((e) => e.key)
        .toList();

    return _allRooms.where((room) {
      final matchesPrice = room.pricePerNight <= _maxPrice;
      final matchesType =
          _selectedRoomType == 'All' || room.type == _selectedRoomType;
      final matchesFacilities = activeFacilities.every(
        (facility) => room.facilities.contains(facility),
      );
      return matchesPrice && matchesType && matchesFacilities;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final rooms = _filteredRooms;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Available Rooms',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Filters Container (Slider, Radio Buttons, Checkboxes)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFEFE8E4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. SLIDER: Room Price Preference
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Max Price Preference',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.secondary,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        'RM ${_maxPrice.round()} / night',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.primary,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: _maxPrice,
                    min: 150,
                    max: 600,
                    divisions: 9,
                    label: 'RM ${_maxPrice.round()}',
                    onChanged: (value) {
                      setState(() => _maxPrice = value);
                    },
                  ),
                  const Divider(height: 20),

                  // 2. RADIO BUTTONS: Room Types
                  Text(
                    'Room Type',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.secondary,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 4,
                    children: _roomTypes.map((type) {
                      return Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Radio<String>(
                            value: type,
                            groupValue: _selectedRoomType,
                            visualDensity: VisualDensity.compact,
                            onChanged: (value) {
                              if (value != null) {
                                setState(() => _selectedRoomType = value);
                              }
                            },
                          ),
                          Text(type, style: const TextStyle(fontSize: 13)),
                          const SizedBox(width: 6),
                        ],
                      );
                    }).toList(),
                  ),
                  const Divider(height: 20),

                  // 3. CHECKBOXES: Additional Facilities
                  Text(
                    'Additional Facilities',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.secondary,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 4,
                    children: _selectedFacilities.keys.map((facility) {
                      return Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Checkbox(
                            value: _selectedFacilities[facility],
                            visualDensity: VisualDensity.compact,
                            onChanged: (checked) {
                              setState(() {
                                _selectedFacilities[facility] = checked ?? false;
                              });
                            },
                          ),
                          Text(facility, style: const TextStyle(fontSize: 13)),
                          const SizedBox(width: 6),
                        ],
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Results Count
            Text(
              'Showing ${rooms.length} ${rooms.length == 1 ? 'room' : 'rooms'}',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 12),

            // Room List with Expansion Panels
            if (rooms.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    Icon(Icons.bed_outlined,
                        size: 46, color: Colors.grey.shade400),
                    const SizedBox(height: 10),
                    const Text(
                      'No rooms match your current filters.',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _maxPrice = 600;
                          _selectedRoomType = 'All';
                          _selectedFacilities.updateAll((_, __) => false);
                        });
                      },
                      child: const Text('Reset Filters'),
                    ),
                  ],
                ),
              )
            else
              ...rooms.map((room) => _buildRoomCard(room, colorScheme)),
          ],
        ),
      ),
    );
  }

  Widget _buildRoomCard(Room room, ColorScheme colorScheme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(38, 70, 83, 0.06),
            blurRadius: 14,
            offset: Offset(0, 5),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Room Image + Type Badge
          Stack(
            children: [
              Image.network(
                room.imageUrl,
                height: 175,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 175,
                  color: colorScheme.secondary,
                  child: const Center(
                    child: Icon(Icons.king_bed_rounded,
                        size: 52, color: Colors.white70),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(38, 70, 83, 0.88),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    room.type,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Name, Price & Short Description
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        room.name,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: colorScheme.secondary,
                        ),
                      ),
                    ),
                    Text(
                      'RM ${room.pricePerNight.toStringAsFixed(0)}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                    Text(
                      '/night',
                      style:
                          TextStyle(fontSize: 12, color: Colors.grey.shade600),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  room.shortDescription,
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 13.5),
                ),
              ],
            ),
          ),

          // 4. EXPANSION PANEL: Additional Room Information & Facilities
          ExpansionPanelList(
            elevation: 0,
            expandedHeaderPadding: EdgeInsets.zero,
            expansionCallback: (panelIndex, isExpanded) {
              setState(() {
                room.isExpanded = isExpanded;
              });
            },
            children: [
              ExpansionPanel(
                canTapOnHeader: true,
                backgroundColor: Colors.white,
                isExpanded: room.isExpanded,
                headerBuilder: (context, isExpanded) {
                  return ListTile(
                    dense: true,
                    leading: Icon(Icons.info_outline_rounded,
                        color: colorScheme.primary, size: 20),
                    title: Text(
                      'Room Details & Facilities',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: colorScheme.secondary,
                        fontSize: 14,
                      ),
                    ),
                  );
                },
                body: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        room.fullDetails,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.45,
                          color: Colors.grey.shade800,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _RoomMeta(
                              icon: Icons.people_outline,
                              text: 'Up to ${room.maxGuests} Guests'),
                          const SizedBox(width: 14),
                          _RoomMeta(
                              icon: Icons.bed_outlined, text: room.bedType),
                          const SizedBox(width: 14),
                          _RoomMeta(
                              icon: Icons.square_foot, text: room.sizeSqm),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: room.facilities.map((facility) {
                          return Chip(
                            label: Text(
                              facility,
                              style: const TextStyle(fontSize: 12),
                            ),
                            backgroundColor: const Color(0xFFFAF7F5),
                            side: const BorderSide(color: Color(0xFFE5DDD8)),
                            visualDensity: VisualDensity.compact,
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoomMeta extends StatelessWidget {
  final IconData icon;
  final String text;

  const _RoomMeta({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: Colors.grey.shade600),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
        ),
      ],
    );
  }
}