import 'package:flutter/material.dart';
import 'package:tal3/User/why_cancel_trip_page.dart';
import '../app_theme.dart';
import 'package:tal3/bottom_nav.dart';

import 'home_page.dart';
import 'search_page.dart';
import 'package:tal3/User/Chat_list_page.dart';

class MyTripsPage extends StatefulWidget {
  const MyTripsPage({super.key});

  @override
  State<MyTripsPage> createState() => _MyTripsPageState();
}

class _MyTripsPageState extends State<MyTripsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _currentNavIndex = 1; // This page is at index 1 (location icon)

  void _onNavTap(int index) {
    if (index == _currentNavIndex) return;

    setState(() => _currentNavIndex = index);

    if (index == 0) {
      // Go to Home
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    } else if (index == 1) {
      // Already on My Trips - do nothing
    } else if (index == 2) {
      // Open Chat
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ChatListPage()),
      );
    } else if (index == 3) {
      // Open Profile
      // Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilePage()));
    } else if (index == 4) {
      // Open Help
      // Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpPage()));
    }
  }

  final List<Map<String, dynamic>> activeTrips = [
    {
      'day': 'Monday',
      'time': '9:00 AM',
      'from': 'Amman',
      'fromSub': 'City Center',
      'destination': 'Irbid',
      'destinationSub': 'University Street',
      'driverName': 'Ahmad Hassan',
      'seats': 3,
      'price': 8,
      'rating': 4.8,
      'notificationTime': 10,
    },
    {
      'day': 'Tuesday',
      'time': '2:30 PM',
      'from': 'Amman',
      'fromSub': 'Abdali',
      'destination': 'Zarqa',
      'destinationSub': 'Downtown',
      'driverName': 'Mohammed Ali',
      'seats': 2,
      'price': 5,
      'rating': 4.9,
      'notificationTime': 15,
    },
  ];

  final List<Map<String, dynamic>> recentTrips = [
    {
      'day': 'Yesterday',
      'time': '10:00 AM',
      'from': 'Irbid',
      'fromSub': 'Downtown',
      'destination': 'Amman',
      'destinationSub': 'City Center',
      'driverName': 'Sara Mahmoud',
      'completed': true,
    },
  ];

  final List<Map<String, dynamic>> canceledTrips = [
    {
      'day': 'Last Week',
      'time': '8:00 AM',
      'from': 'Amman',
      'fromSub': 'Mecca Street',
      'destination': 'Aqaba',
      'destinationSub': 'City Center',
      'driverName': 'Khaled Ali',
      'cancelReason': 'Driver cancelled',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'My Trips',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            fontFamily: 'Roboto',
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.creamBg,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person_outline,
                color: AppColors.primary,
                size: 24,
              ),
            ),
            onPressed: () {
              // Navigate to profile
            },
          ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.grey.shade200, width: 1),
              ),
            ),
            child: TabBar(
              controller: _tabController,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.textGrey,
              labelStyle: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
                fontFamily: 'Roboto',
              ),
              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 15,
                fontFamily: 'Roboto',
              ),
              indicatorColor: AppColors.primary,
              indicatorWeight: 3,
              tabs: const [
                Tab(text: 'Active'),
                Tab(text: 'Recent'),
                Tab(text: 'Canceled'),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildTripsList(activeTrips, 'active'),
          _buildTripsList(recentTrips, 'recent'),
          _buildTripsList(canceledTrips, 'canceled'),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentNavIndex,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildTripsList(List<Map<String, dynamic>> trips, String type) {
    if (trips.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.creamBg,
                shape: BoxShape.circle,
              ),
              child: Icon(
                type == 'active'
                    ? Icons.event_available_outlined
                    : type == 'recent'
                        ? Icons.history
                        : Icons.cancel_outlined,
                size: 64,
                color: AppColors.textGrey.withOpacity(0.5),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              type == 'active'
                  ? 'No active trips'
                  : type == 'recent'
                      ? 'No recent trips'
                      : 'No canceled trips',
              style: const TextStyle(
                color: AppColors.textGrey,
                fontSize: 16,
                fontWeight: FontWeight.w500,
                fontFamily: 'Roboto',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              type == 'active'
                  ? 'Book a trip to get started'
                  : 'Your trip history will appear here',
              style: TextStyle(
                color: AppColors.textGrey.withOpacity(0.7),
                fontSize: 14,
                fontFamily: 'Roboto',
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: trips.length,
      itemBuilder: (context, index) {
        return _buildTripCard(trips[index], type);
      },
    );
  }

  Widget _buildTripCard(Map<String, dynamic> trip, String type) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white, // ✅ White background
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primary, // ✅ Yellow border
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Time Badge
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.creamBg,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.access_time, size: 16, color: AppColors.primary),
                    const SizedBox(width: 6),
                    Text(
                      '${trip['day']} at ${trip['time']}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: AppColors.textDark,
                        fontFamily: 'Roboto',
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              if (type == 'active')
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${trip['price']} JD',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'Roboto',
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          
          // From Location
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 4),
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('From', style: TextStyle(fontSize: 11, color: AppColors.textGrey, fontFamily: 'Roboto')),
                    const SizedBox(height: 2),
                    Text(trip['from'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textDark, fontFamily: 'Roboto')),
                    Text(trip['fromSub'], style: TextStyle(fontSize: 13, color: AppColors.textGrey.withOpacity(0.8), fontFamily: 'Roboto')),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          // Destination Location
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 4),
                width: 10,
                height: 10,
                decoration: BoxDecoration(color: Colors.red.shade400, shape: BoxShape.circle),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Destination', style: TextStyle(fontSize: 11, color: AppColors.textGrey, fontFamily: 'Roboto')),
                    const SizedBox(height: 2),
                    Text(trip['destination'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textDark, fontFamily: 'Roboto')),
                    Text(trip['destinationSub'], style: TextStyle(fontSize: 13, color: AppColors.textGrey.withOpacity(0.8), fontFamily: 'Roboto')),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          
          // Divider
          Divider(color: Colors.grey.shade200, height: 1),
          const SizedBox(height: 14),
          
          // Driver Info
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.creamBg,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary.withOpacity(0.3), width: 2),
                ),
                child: const Icon(Icons.person, color: AppColors.primary, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Driver', style: TextStyle(fontSize: 11, color: AppColors.textGrey, fontFamily: 'Roboto')),
                    const SizedBox(height: 2),
                    Text(trip['driverName'], style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: AppColors.textDark, fontFamily: 'Roboto')),
                  ],
                ),
              ),
              if (type == 'active') ...[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.creamBg,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.primary.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, size: 14, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(trip['rating'].toString(), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark, fontFamily: 'Roboto')),
                    ],
                  ),
                ),
              ],
            ],
          ),
          
          if (type == 'active') ...[
            const SizedBox(height: 14),
            
            // Notification Info
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.creamBg,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.primary.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.notifications_active_outlined, size: 18, color: AppColors.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'We will remind you ${trip['notificationTime']} min before the driver arrives.',
                      style: const TextStyle(fontSize: 12, color: AppColors.textDark, fontFamily: 'Roboto', height: 1.3),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            
            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(color: AppColors.primary, width: 1.5),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('View Details', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, fontFamily: 'Roboto')),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _showCancelConfirmation(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.errorRed,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Cancel trip', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, fontFamily: 'Roboto')),
                  ),
                ),
              ],
            ),
          ],
          
          if (type == 'canceled') ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.errorRed.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.errorRed.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, size: 18, color: AppColors.errorRed),
                  const SizedBox(width: 8),
                  Expanded(child: Text('Canceled: ${trip['cancelReason']}', style: const TextStyle(fontSize: 12, color: AppColors.errorRed, fontFamily: 'Roboto'))),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showCancelConfirmation(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(color: AppColors.errorRed.withOpacity(0.1), shape: BoxShape.circle),
                  child: const Icon(Icons.warning_amber_rounded, size: 40, color: AppColors.errorRed),
                ),
                const SizedBox(height: 24),
                RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'Roboto', height: 1.3),
                    children: [
                      TextSpan(text: 'Are you sure\nyou want to\n', style: TextStyle(color: AppColors.textDark)),
                      TextSpan(text: 'Cancel ', style: TextStyle(color: AppColors.primary)),
                      TextSpan(text: 'this trip?', style: TextStyle(color: AppColors.textDark)),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const CancelTripPage()));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Yes', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'Roboto')),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.textDark,
                      side: const BorderSide(color: Color(0xFFE0E0E0), width: 1.5),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('No', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, fontFamily: 'Roboto')),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}