import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../bottom_nav.dart';
import 'trip_preview_page.dart'; // Import the TripPreviewPage

class SearchResultPage extends StatefulWidget {
  const SearchResultPage({super.key});

  @override
  State<SearchResultPage> createState() => _SearchResultPageState();
}

class _SearchResultPageState extends State<SearchResultPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _currentNavIndex = 0;

  final List<Map<String, dynamic>> todayTrips = [
    {
      'driver': 'Ahmad Hassan',
      'from': 'Amman',
      'fromSub': 'City Center',
      'to': 'Zarqa',
      'toSub': 'Downtown',
      'date': '16 Feb 2026',
      'time': '10:00 AM',
      'price': 5,
      'seatsLeft': 3,
      'rating': 4.5,
    },
    {
      'driver': 'Yousef Mahmoud',
      'from': 'Amman',
      'fromSub': 'Abdali',
      'to': 'Irbid',
      'toSub': 'University Street',
      'date': '16 Feb 2026',
      'time': '2:30 PM',
      'price': 8,
      'seatsLeft': 2,
      'rating': 4.8,
    },
  ];

  final List<Map<String, dynamic>> tomorrowTrips = [
    {
      'driver': 'Khaled Ali',
      'from': 'Amman',
      'fromSub': 'Mecca Street',
      'to': 'Aqaba',
      'toSub': 'City Center',
      'date': '17 Feb 2026',
      'time': '11:00 AM',
      'price': 15,
      'seatsLeft': 4,
      'rating': 4.9,
    },
  ];

  final List<Map<String, dynamic>> requestedTrips = [
    {
      'driver': 'Sara Mahmoud',
      'from': 'Irbid',
      'fromSub': 'Downtown',
      'to': 'Amman',
      'toSub': 'City Center',
      'date': '16 Feb 2026',
      'time': '3:00 PM',
      'price': 8,
      'seatsLeft': 2,
      'rating': 4.7,
      'status': 'pending',
    },
    {
      'driver': 'Mohammed Omar',
      'from': 'Zarqa',
      'fromSub': 'Main Street',
      'to': 'Amman',
      'toSub': 'Abdali',
      'date': '17 Feb 2026',
      'time': '9:00 AM',
      'price': 4,
      'seatsLeft': 3,
      'rating': 4.6,
      'status': 'accepted',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget _tripCard(Map<String, dynamic> trip, {bool isRequest = false}) {
    final status = trip['status'] as String?;

    Color getStatusColor() {
      switch (status) {
        case 'accepted':
          return Colors.green;
        case 'rejected':
          return Colors.red;
        case 'pending':
        default:
          return Colors.orange;
      }
    }

    String getStatusText() {
      switch (status) {
        case 'accepted':
          return 'Accepted';
        case 'rejected':
          return 'Rejected';
        case 'pending':
        default:
          return 'Pending';
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.orange.shade300,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Time and Seats / Status
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
                    const Icon(Icons.access_time, size: 14, color: AppColors.primary),
                    const SizedBox(width: 6),
                    Text(
                      trip['time'],
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                        fontFamily: 'Roboto',
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              if (isRequest)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: getStatusColor().withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: getStatusColor().withOpacity(0.4),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        status == 'accepted'
                            ? Icons.check_circle_outline
                            : status == 'rejected'
                                ? Icons.cancel_outlined
                                : Icons.access_time_outlined,
                        size: 14,
                        color: getStatusColor(),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        getStatusText(),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: getStatusColor(),
                          fontFamily: 'Roboto',
                        ),
                      ),
                    ],
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.event_seat, size: 14, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(
                        '${trip['seatsLeft']}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontFamily: 'Roboto',
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),

          const SizedBox(height: 14),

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
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('From',
                        style: TextStyle(
                            fontSize: 11,
                            color: AppColors.textGrey,
                            fontFamily: 'Roboto')),
                    const SizedBox(height: 2),
                    Text(trip['from'],
                        style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                            fontFamily: 'Roboto')),
                    Text(trip['fromSub'] ?? '',
                        style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textGrey.withOpacity(0.8),
                            fontFamily: 'Roboto')),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // To Location
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 4),
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: Colors.red.shade400,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Destination',
                        style: TextStyle(
                            fontSize: 11,
                            color: AppColors.textGrey,
                            fontFamily: 'Roboto')),
                    const SizedBox(height: 2),
                    Text(trip['to'],
                        style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                            fontFamily: 'Roboto')),
                    Text(trip['toSub'] ?? '',
                        style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textGrey.withOpacity(0.8),
                            fontFamily: 'Roboto')),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
          Divider(color: Colors.grey.shade200, height: 1),
          const SizedBox(height: 12),

          // Driver info & Price
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.creamBg,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.3),
                    width: 2,
                  ),
                ),
                child: const Icon(Icons.person, color: AppColors.primary, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Driver',
                        style: TextStyle(
                            fontSize: 10,
                            color: AppColors.textGrey,
                            fontFamily: 'Roboto')),
                    const SizedBox(height: 2),
                    Text(trip['driver'],
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                            fontFamily: 'Roboto')),
                  ],
                ),
              ),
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
                    Text(trip['rating'].toString(),
                        style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                            fontFamily: 'Roboto')),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('${trip['price']} JD',
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontFamily: 'Roboto')),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // SEE TRIP DETAILS BUTTON (for all trips)
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TripPreviewPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'See Trip Details',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Roboto',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTripSection(String title, List<Map<String, dynamic>> trips,
      {bool isRequest = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 14),
          child: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: AppColors.textDark,
              fontFamily: 'Roboto',
            ),
          ),
        ),
        ...trips.map((trip) => _tripCard(trip, isRequest: isRequest)).toList(),
      ],
    );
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
          'Search result',
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
            fontFamily: 'Roboto',
          ),
        ),
        centerTitle: true,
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
                Tab(text: 'All'),
                Tab(text: 'Requests'),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // ALL TRIPS
          ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _buildTripSection('Today', todayTrips),
              const SizedBox(height: 24),
              _buildTripSection('Tomorrow', tomorrowTrips),
              const SizedBox(height: 80),
            ],
          ),
          // REQUESTS TAB
          requestedTrips.isEmpty
              ? Center(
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
                          Icons.inbox_outlined,
                          size: 64,
                          color: AppColors.textGrey.withOpacity(0.5),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'No requests yet',
                        style: TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Roboto',
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Your ride requests will appear here',
                        style: TextStyle(
                          color: AppColors.textGrey.withOpacity(0.7),
                          fontSize: 14,
                          fontFamily: 'Roboto',
                        ),
                      ),
                    ],
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    _buildTripSection('My Requests', requestedTrips, isRequest: true),
                    const SizedBox(height: 80),
                  ],
                ),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentNavIndex,
        onTap: (index) {
          setState(() {
            _currentNavIndex = index;
          });
        },
      ),
    );
  }
}
