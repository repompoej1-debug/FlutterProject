import 'package:flutter/material.dart';

class RideCrewConnect extends StatefulWidget {
  const RideCrewConnect({super.key});

  @override
  State<RideCrewConnect> createState() => _RideCrewConnectState();
}

class _RideCrewConnectState extends State<RideCrewConnect> {
  int selectedIndex = 0;

  // Added coordinates (X and Y percentage) to place markers on your specific image
  final List<Map<String, dynamic>> riders = [
    {
      "name": "Son Lugaos",
      "stats": "4.5 miles, 2:10h",
      "picture": "https://api.dicebear.com/8.x/notionists/png?seed=Son",
      "x": 0.12, "y": 0.52, // Left side pin
    },
    {
      "name": "Chan Lugaos",
      "stats": "4.5 miles, 2:10h",
      "picture": "https://api.dicebear.com/8.x/notionists/png?seed=Chan",
      "x": 0.52, "y": 0.45, // Center pin
    },
    {
      "name": "Ej Lugaos",
      "stats": "4.5 miles, 2:10h",
      "picture": "https://api.dicebear.com/8.x/notionists/png?seed=Ej",
      "x": 0.85, "y": 0.78, // Bottom right pin
    },
    {
      "name": "Bantad Lugaos",
      "stats": "4.5 miles, 2:10h",
      "picture": "https://api.dicebear.com/8.x/notionists/png?seed=Bantad",
      "x": 0.82, "y": 0.12, // Top right pin
    },
  ];

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final double mapTopPadding = size.height * 0.42;

    return Scaffold(
      backgroundColor: const Color(0xFF1E2736),
      body: Stack(
        children: [
          // --- 1. Your Custom Map Image ---
          Positioned(
            top: mapTopPadding,
            left: 0,
            right: 0,
            bottom: 0,
            child: Image.asset(
              'assets/map.jpg', // Ensure this matches your file path
              fit: BoxFit.cover,
            ),
          ),

          // --- 2. Interactive Map Pins Overlay ---
          ...riders.asMap().entries.map((entry) {
            int index = entry.key;
            var rider = entry.value;
            bool isActive = selectedIndex == index;

            return Positioned(
              left: size.width * rider['x'],
              top: mapTopPadding + ((size.height - mapTopPadding) * rider['y']),
              child: Icon(
                Icons.location_on,
                color: isActive ? const Color(0xFFFF6D3F) : Colors.red[900],
                size: isActive ? 45 : 35,
              ),
            );
          }),

          // --- 3. UI Overlay ---
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),
                _buildLogoHeader(),
                const SizedBox(height: 30),
                _buildHeroText(),
                const SizedBox(height: 25),
                _buildRiderList(),
              ],
            ),
          ),

          _buildSignInButton(size),
        ],
      ),
    );
  }

  // --- UI Components (Helper Methods) ---

  Widget _buildLogoHeader() {
    return Column(
      children: [
        // --- Updated: Using the provided logo image instead of an icon ---
        Image.asset(
          'assets/logo.png', // Ensure this matches your asset path
          height: 100, // Adjusted height to match the design scale
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 5),
        const Text(
          'RIDE',
          style: TextStyle(
            color: Color(0xFFFF6D3F), // Matches the orange in your logo
            fontSize: 34,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
        const Text(
          'CREW CONNECT',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            letterSpacing: 4,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildHeroText() {
    return const Column(
      children: [
        Text(
          'YOUR PACK. YOUR RIDE',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w900,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 45, vertical: 12),
          child: Text(
            'A Smart Coordination platform designed for motorcycle groups and riding communities.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white60, fontSize: 13, height: 1.4),
          ),
        ),
      ],
    );
  }

  Widget _buildRiderList() {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: riders.length,
        itemBuilder: (context, index) {
          bool isActive = selectedIndex == index;
          return GestureDetector(
            onTap: () => setState(() => selectedIndex = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 130,
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isActive
                    ? const Color(0xFFFF6D3F)
                    : const Color(0xFF2C3440),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: isActive
                        ? Colors.white30
                        : const Color(0xFFD9D9D9),
                    backgroundImage: NetworkImage(riders[index]["picture"]!),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    riders[index]["name"]!,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  const Text(
                    "Skill Level",
                    style: TextStyle(color: Colors.white54, fontSize: 10),
                  ),
                  Text(
                    riders[index]["stats"]!,
                    style: const TextStyle(color: Colors.white54, fontSize: 10),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSignInButton(Size size) {
    return Positioned(
      bottom: 50,
      left: size.width * 0.1,
      right: size.width * 0.1,
      child: GestureDetector(
        onTap: () => Navigator.pushNamed(context, '/login'),
        child: Container(
          height: 55,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.black, width: 1.5),
            color: Colors.white.withOpacity(0.25),
          ),
          child: const Center(
            child: Text(
              "Sign In",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
