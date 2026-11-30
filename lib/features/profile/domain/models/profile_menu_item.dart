import 'package:flutter/material.dart';

/// Represents a single selectable row item within a profile settings group.
class ProfileMenuItem {
  const ProfileMenuItem({
    required this.iconAsset,
    required this.title,
    this.onTap,
    this.isDestructive = false,
    this.trailing,
  });

  final String iconAsset;
  final String title;
  final VoidCallback? onTap;
  final bool isDestructive;
  final Widget? trailing;
}
