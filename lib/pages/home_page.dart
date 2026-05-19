import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/chat_model.dart';
import '../utils/app_colors.dart';
import '../widgets/chat_tile.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/filter_tabs_widget.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/refreshing_toast.dart';
import 'chat_detail_page.dart';
import 'pembaruan_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedNavIndex = 0;
  bool _showToast = true;
  final TextEditingController _searchController = TextEditingController();

  final List<ChatModel> _chats = [
    ChatModel(
      id: '1',
      name: 'Pacar 1',
      lastMessage: 'Sayang, kamu lagi dimana?',
      time: '10:30',
      unreadCount: 3,
      isOnline: true,
      avatarColor: AppColors.avatarTeal,
      avatarInitial: 'P1',
      isArchived: true,
    ),
    ChatModel(
      id: '2',
      name: 'Gebetan 1',
      lastMessage: 'Haha iya nih, lucu banget',
      time: '09:15',
      unreadCount: 1,
      isOnline: false,
      avatarColor: AppColors.avatarGreen,
      avatarInitial: 'G1',
      isArchived: true,
    ),
    ChatModel(
      id: '3',
      name: 'Mama',
      lastMessage: 'Jangan lupa makan siang ya nak',
      time: 'Kemarin',
      unreadCount: 0,
      isOnline: true,
      avatarColor: Color(0xFF1DA462),
      avatarInitial: 'M',
      isArchived: true,
    ),
  ];

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _showToast = false);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onChatTap(ChatModel chat) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ChatDetailPage(chat: chat)),
    );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Column(
        children: [
          _buildHeader(),
          _buildFilterSection(),
          Container(height: 0.5, color: AppColors.divider),
          _buildArchivedLabel(),
          Container(height: 0.5, color: AppColors.divider),
          Expanded(child: _buildChatList()),
          _buildBottomSection(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: AppColors.surfaceDark,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 8,
        left: 16,
        right: 16,
        bottom: 10,
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Text(
                'WhatsApp',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(
                  Icons.camera_alt_outlined,
                  color: AppColors.textSecondary,
                ),
                onPressed: () {},
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.menu, color: AppColors.textSecondary),
                onPressed: () {},
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
              ),
            ],
          ),
          const SizedBox(height: 10),
          SearchBarWidget(controller: _searchController),
        ],
      ),
    );
  }

  Widget _buildFilterSection() {
    return Container(
      color: AppColors.surfaceDark,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: FilterTabsWidget(onTabChanged: (index) {}),
    );
  }

  Widget _buildArchivedLabel() {
    return Container(
      color: AppColors.backgroundDark,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: const Row(
        children: [
          Text(
            'Diarsipkan',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatList() {
    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: _chats.length,
      // SESUDAH
      separatorBuilder: (context, index) => Container(
        height: 0.5,
        margin: const EdgeInsets.only(left: 74),
        color: AppColors.divider,
      ),
      itemBuilder: (context, index) {
        final chat = _chats[index];
        return ChatTile(
          chat: chat,
          onTap: () => _onChatTap(chat),
          onLongPress: () => HapticFeedback.mediumImpact(),
        );
      },
    );
  }

  Widget _buildBottomSection() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: AppColors.backgroundDark,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [RefreshingToast(isVisible: _showToast)],
          ),
        ),
        BottomNavBar(
          selectedIndex: _selectedNavIndex,
          onItemTapped: (index) {
            if (index == 1) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PembaruanPage()),
              );
              return;
            }
            setState(() => _selectedNavIndex = index);
          },
        ),
      ],
    );
  }
}
