import 'package:flutter/material.dart';
import 'features/chat/presentation/views/chats_list_view.dart';
import 'features/donation/presentation/views/donation_view.dart';
import 'features/find_doctor/presentation/views/find_doctor_view.dart';
import 'features/home/presentation/views/home_view.dart';
import 'shared/widgets/animated_bottom_navigation_bar.dart';

/// Main application screen containing the floating animated bottom navigation bar.
/// Screen content extends full-screen underneath the floating bar.
class MainScreen extends StatefulWidget {
  const MainScreen({
    super.key,
    this.initialIndex = 0,
    this.children,
    this.onTabChanged,
  });

  final int initialIndex;
  final List<Widget>? children;
  final ValueChanged<int>? onTabChanged;

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
    if (widget.onTabChanged != null) {
      widget.onTabChanged!(index);
    }
  }

  List<Widget> _buildDefaultChildren() {
    return [
      const HomeView(),
      const FindDoctorView(showBackButton: false),
      ChatsListView(
        showBackButton: false,
        onBackPressed: () => _onTabTapped(0),
      ),
      DonationView(
        showBackButton: false,
        onBackPressed: () => _onTabTapped(0),
      ),
      const _PlaceholderTab(title: 'Profile'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final screens = widget.children ?? _buildDefaultChildren();
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Full-screen screen content (extends behind and underneath the floating bar)
          IndexedStack(
            index: _currentIndex.clamp(0, screens.length - 1),
            children: screens,
          ),

          // 2. Floating navigation bar on top
          Positioned(
            left: 16,
            right: 16,
            bottom: bottomInset > 0 ? bottomInset + 8 : 16,
            child: AnimatedBottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: _onTabTapped,
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaceholderTab extends StatelessWidget {
  const _PlaceholderTab({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          '$title Coming Soon',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// Backwards-compatible alias for MainScreen.
typedef MainNavigationScaffold = MainScreen;
