import 'package:flutter/material.dart';
import 'package:tal3/User/Chat_page.dart';
import 'package:tal3/bottom_nav.dart';
import '../app_theme.dart';
import 'home_page.dart';
import 'My_trip_cancel_page.dart';

class ChatListPage extends StatefulWidget {
  const ChatListPage({super.key});

  @override
  State<ChatListPage> createState() => _ChatListPageState();
}

class _ChatListPageState extends State<ChatListPage> {
  int _currentNavIndex = 2; // Chat is at index 2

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
      // Go to My Trips
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MyTripsPage()),
      );
    } else if (index == 2) {
      // Already on Chat - do nothing
    } else if (index == 3) {
      // Open Profile
      // Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilePage()));
    } else if (index == 4) {
      // Open Help
      // Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpPage()));
    }
  }

  final List<Map<String, dynamic>> chats = const [
    {
      'name': 'Ahmad Hassan',
      'lastMessage': 'I am 10 min away, please get ready',
      'time': '12:45 PM',
      'unread': true,
      'unreadCount': 2,
    },
    {
      'name': 'Yousef Mahmoud',
      'lastMessage': 'See you at the pickup point',
      'time': '11:30 AM',
      'unread': false,
      'unreadCount': 0,
    },
    {
      'name': 'Khaled Ali',
      'lastMessage': 'On my way',
      'time': '10:15 AM',
      'unread': true,
      'unreadCount': 1,
    },
    {
      'name': 'Sami Ibrahim',
      'lastMessage': 'Almost there',
      'time': 'Yesterday',
      'unread': false,
      'unreadCount': 0,
    },
    {
      'name': 'Omar Khalil',
      'lastMessage': 'Ready to go',
      'time': 'Yesterday',
      'unread': false,
      'unreadCount': 0,
    },
  ];

  Color getAvatarColor(String name) {
    final colors = [
      AppColors.primary,
      const Color(0xFF03A9F4),
      const Color(0xFF8BC34A),
      const Color(0xFFE91E63),
      const Color(0xFFFF5722),
      const Color(0xFF9C27B0),
    ];
    return colors[name.hashCode % colors.length];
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
          'Chats',
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
            fontSize: 22,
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
                Icons.search,
                color: AppColors.primary,
                size: 22,
              ),
            ),
            onPressed: () {
              // Search functionality
            },
          ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
            color: Colors.grey.shade200,
            height: 1,
            thickness: 1,
          ),
        ),
      ),
      body: chats.isEmpty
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
                      Icons.chat_bubble_outline,
                      size: 64,
                      color: AppColors.textGrey.withOpacity(0.5),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No messages yet',
                    style: TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Roboto',
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Start a conversation with your driver',
                    style: TextStyle(
                      color: AppColors.textGrey.withOpacity(0.7),
                      fontSize: 14,
                      fontFamily: 'Roboto',
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: chats.length,
              itemBuilder: (context, index) {
                final chat = chats[index];
                final avatarColor = getAvatarColor(chat['name'] as String);
                final isUnread = chat['unread'] as bool;
                final unreadCount = chat['unreadCount'] as int;

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isUnread
                          ? AppColors.primary.withOpacity(0.3)
                          : Colors.grey.shade200,
                      width: isUnread ? 2 : 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ChatPage(driverName: chat['name'] as String),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          children: [
                            // Avatar
                            Stack(
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: avatarColor.withOpacity(0.15),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: avatarColor.withOpacity(0.3),
                                      width: 2,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      (chat['name'] as String)[0],
                                      style: TextStyle(
                                        color: avatarColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 22,
                                        fontFamily: 'Roboto',
                                      ),
                                    ),
                                  ),
                                ),
                                // Online indicator (optional)
                                if (index < 2)
                                  Positioned(
                                    right: 2,
                                    bottom: 2,
                                    child: Container(
                                      width: 14,
                                      height: 14,
                                      decoration: BoxDecoration(
                                        color: Colors.green,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 2,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(width: 14),

                            // Chat Info
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          chat['name'] as String,
                                          style: TextStyle(
                                            fontWeight: isUnread
                                                ? FontWeight.bold
                                                : FontWeight.w600,
                                            fontSize: 16,
                                            color: AppColors.textDark,
                                            fontFamily: 'Roboto',
                                          ),
                                        ),
                                      ),
                                      Text(
                                        chat['time'] as String,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: isUnread
                                              ? AppColors.primary
                                              : AppColors.textGrey,
                                          fontWeight: isUnread
                                              ? FontWeight.w600
                                              : FontWeight.normal,
                                          fontFamily: 'Roboto',
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          chat['lastMessage'] as String,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: isUnread
                                                ? AppColors.textDark
                                                : AppColors.textGrey,
                                            fontWeight: isUnread
                                                ? FontWeight.w500
                                                : FontWeight.normal,
                                            fontFamily: 'Roboto',
                                          ),
                                        ),
                                      ),
                                      if (isUnread && unreadCount > 0)
                                        Container(
                                          margin: const EdgeInsets.only(left: 8),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.primary,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Text(
                                            unreadCount.toString(),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Roboto',
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentNavIndex,
        onTap: _onNavTap,
      ),
    );
  }
}