import 'package:flutter/material.dart';
import '../../domain/models/profile_menu_item.dart';
import 'profile_menu_item_tile.dart';

/// Card container that groups related profile menu items together.
class ProfileMenuGroup extends StatelessWidget {
  const ProfileMenuGroup({
    super.key,
    required this.items,
  });

  final List<ProfileMenuItem> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFB),
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.08),
            blurRadius: 16,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int i = 0; i < items.length; i++) ...[
            ProfileMenuItemTile(item: items[i]),
            if (i < items.length - 1)
              const Divider(
                height: 1,
                thickness: 0.5,
                color: Color(0xFFF0F0F0),
                indent: 56,
                endIndent: 16,
              ),
          ],
        ],
      ),
    );
  }
}
