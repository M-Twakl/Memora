import 'package:flutter/material.dart';
import '../../domain/models/map_doctor_item.dart';
import 'map_doctor_card.dart';

/// Horizontal PageView slider for doctor cards floating over the map.
class DoctorMapSlider extends StatefulWidget {
  const DoctorMapSlider({
    super.key,
    required this.doctors,
    required this.currentIndex,
    required this.onDoctorSelected,
    this.onViewProfile,
    this.onChat,
  });

  final List<MapDoctorItem> doctors;
  final int currentIndex;
  final ValueChanged<int> onDoctorSelected;
  final void Function(MapDoctorItem doctor)? onViewProfile;
  final void Function(MapDoctorItem doctor)? onChat;

  @override
  State<DoctorMapSlider> createState() => _DoctorMapSliderState();
}

class _DoctorMapSliderState extends State<DoctorMapSlider> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: widget.currentIndex,
      viewportFraction: 0.85,
    );
  }

  @override
  void didUpdateWidget(covariant DoctorMapSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentIndex != oldWidget.currentIndex &&
        _pageController.hasClients &&
        _pageController.page?.round() != widget.currentIndex) {
      _pageController.animateToPage(
        widget.currentIndex,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.doctors.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: 216,
      child: PageView.builder(
        controller: _pageController,
        itemCount: widget.doctors.length,
        onPageChanged: widget.onDoctorSelected,
        itemBuilder: (context, index) {
          final doctor = widget.doctors[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            child: MapDoctorCard(
              doctor: doctor,
              onViewProfile: widget.onViewProfile != null
                  ? () => widget.onViewProfile!(doctor)
                  : null,
              onChat: widget.onChat != null ? () => widget.onChat!(doctor) : null,
            ),
          );
        },
      ),
    );
  }
}
