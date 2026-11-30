import 'package:flutter/material.dart';
import 'features/find_doctor/presentation/views/find_doctor_view.dart';
import 'features/home/presentation/views/home_view.dart';
import 'shared/widgets/animated_bottom_navigation_bar.dart';

/// Main application screen containing the animated bottom navigation bar.
/// Other feature screens (Home, Find a Doctor, etc.) are contained within it.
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
    return const [
      HomeView(showBottomNav: false),
      FindDoctorView(showBackButton: false),
      _PlaceholderTab(title: 'Chat'),
      _PlaceholderTab(title: 'Donation'),
      _PlaceholderTab(title: 'Profile'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final screens = widget.children ?? _buildDefaultChildren();

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex.clamp(0, screens.length - 1),
        children: screens,
      ),
      bottomNavigationBar: AnimatedBottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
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
