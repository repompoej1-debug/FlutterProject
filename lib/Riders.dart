import 'package:flutter/material.dart';

// Color Palette from the design
const Color kBackgroundColor = Color(0xFF0D1117); // Pure black
const Color kCardColor = Color(0xFF1C1C1E); // Dark grey card
const Color kAccentColor = Color(
  0xFFF37B5C,
); // Orange/Red used for buttons, icons
const Color kInactiveColor = Color(0xFF909093); // Greyed out text/icons

class RidersDiscoveryScreen extends StatefulWidget {
  const RidersDiscoveryScreen({super.key});

  @override
  State<RidersDiscoveryScreen> createState() => _RidersDiscoveryScreenState();
}

class _RidersDiscoveryScreenState extends State<RidersDiscoveryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // --- Custom Header ---
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 16.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Riders Discovery",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: kCardColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.filter_list,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),

            // --- Search Bar and Location Button ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 50,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: kCardColor,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: Colors.blueAccent.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.search,
                            color: kInactiveColor,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              onChanged: (value) {
                                setState(() {
                                  _searchQuery = value;
                                });
                              },
                              style: const TextStyle(color: Colors.white),
                              decoration: const InputDecoration(
                                hintText: "Search riders...",
                                hintStyle: TextStyle(color: kInactiveColor),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: kAccentColor,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Location services coming soon! 📍'),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.location_on_outlined,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // --- Scrollable Content ---
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Rider Cards List
                    for (int i = 0; i < 8; i++) RiderConnectCard(index: i),

                    const SizedBox(height: 30),

                    // Near by Riders Map section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Nearby Riders Map",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Full map view coming soon! 🗺️'),
                              ),
                            );
                          },
                          child: const Text(
                            "See All",
                            style: TextStyle(fontSize: 14, color: kAccentColor),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      height: 200,
                      decoration: BoxDecoration(
                        color: kCardColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.map, size: 48, color: kAccentColor),
                            SizedBox(height: 12),
                            Text(
                              "Interactive Map",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Coming Soon",
                              style: TextStyle(
                                color: kInactiveColor,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget for the connect card
class RiderConnectCard extends StatelessWidget {
  final int index;

  const RiderConnectCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final riders = [
      {
        "name": "Chan Lugaos",
        "bike": "Suzuki V-Storm",
        "distance": "9.8 km",
        "level": "Expert",
      },
      {
        "name": "EJ Repompo",
        "bike": "Honda CBR",
        "distance": "12.3 km",
        "level": "Advanced",
      },
      {
        "name": "Son Carlos",
        "bike": "Kawasaki Z1000",
        "distance": "15.7 km",
        "level": "Intermediate",
      },
      {
        "name": "Bantad Rider",
        "bike": "Yamaha MT-09",
        "distance": "8.2 km",
        "level": "Beginner",
      },
      {
        "name": "Tuloy Moto",
        "bike": "BMW GS",
        "distance": "22.1 km",
        "level": "Expert",
      },
      {
        "name": "Rider One",
        "bike": "Ducati Panigale",
        "distance": "18.5 km",
        "level": "Advanced",
      },
      {
        "name": "Speed Demon",
        "bike": "Aprilia RSV4",
        "distance": "25.3 km",
        "level": "Expert",
      },
      {
        "name": "City Cruiser",
        "bike": "Harley Davidson",
        "distance": "6.9 km",
        "level": "Intermediate",
      },
    ];

    final rider = riders[index % riders.length];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.1), width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  kAccentColor.withOpacity(0.2),
                  kAccentColor.withOpacity(0.1),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Text(
                rider["name"]![0],
                style: const TextStyle(
                  color: kAccentColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rider["name"]!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  rider["bike"]!,
                  style: TextStyle(fontSize: 14, color: kInactiveColor),
                ),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 14, color: kAccentColor),
                    const SizedBox(width: 4),
                    Text(
                      rider["distance"]!,
                      style: TextStyle(fontSize: 12, color: kInactiveColor),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: kAccentColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        rider["level"]!,
                        style: const TextStyle(
                          fontSize: 10,
                          color: kAccentColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Connection request sent to ${rider["name"]}! 🤝',
                  ),
                  backgroundColor: kAccentColor,
                ),
              );
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: kAccentColor, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            ),
            child: const Text(
              "Connect",
              style: TextStyle(
                color: kAccentColor,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
