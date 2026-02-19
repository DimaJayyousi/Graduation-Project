import 'package:flutter/material.dart';
import 'package:tal3/Passengerhelpscreen.dart';
import 'package:tal3/User/Chat_list_page.dart';
import 'package:tal3/User/My_trip_cancel_page.dart';
import 'package:tal3/User/user_profile_page.dart';
import 'package:tal3/bottom_nav.dart';
import '../app_theme.dart';
import 'search_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  void _onNavTap(int index) {
    setState(() => _currentIndex = index);
  }

  void _openSearch() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SearchPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _homeContent(),             // Home
      const MyTripsPage(),        // My Trips
      const ChatListPage(),       // Chat
      const UserProfilePage(),    // Profile
      const PassengerHelpScreen(),                // Help (temporary)
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: pages[_currentIndex]),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }

  // ================= HOME CONTENT =================
  Widget _homeContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: AppColors.creamBg,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome Back!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Plan your next trip with ease',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textGrey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          GestureDetector(
            onTap: _openSearch,
            child: Container(
              height: 55,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: AppColors.textGrey),
                  SizedBox(width: 12),
                  Text(
                    'Search for trips...',
                    style: TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),
          const Text(
            'Recommended Trips',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 16),
          _tripCard(
            driver: 'Ahmad',
            from: 'Amman',
            to: 'Irbid',
            date: '16 Feb 2026',
            time: '3:00 PM',
            price: '5 JD',
            seatsLeft: 3,
            rating: 4.5,
          ),
          _tripCard(
            driver: 'Yousef',
            from: 'Amman',
            to: 'Zarqa',
            date: '16 Feb 2026',
            time: '4:30 PM',
            price: '3 JD',
            seatsLeft: 2,
            rating: 4.0,
          ),
          _tripCard(
            driver: 'Khaled',
            from: 'Amman',
            to: 'Aqaba',
            date: '16 Feb 2026',
            time: '6:00 PM',
            price: '12 JD',
            seatsLeft: 4,
            rating: 5.0,
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  // ================= TRIP CARD =================
  Widget _tripCard({
    required String driver,
    required String from,
    required String to,
    required String date,
    required String time,
    required String price,
    required int seatsLeft,
    required double rating,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.5),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(driver, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text('$from → $to'),
          const SizedBox(height: 4),
          Text('$date • $time'),
          const SizedBox(height: 4),
          Text('$seatsLeft seats left'),
        ],
      ),
    );
  }

  // ================= TEMP HELP PAGE =================
  Widget _helpPage() {
    return const Center(
      child: Text(
        "Help Page (Coming Soon)",
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}
