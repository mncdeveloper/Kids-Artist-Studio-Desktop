import 'package:flutter/material.dart';

import '../navigation/navigation.dart';
import 'preview_scaffold.dart';

class NavigationPreviews extends StatelessWidget {
  const NavigationPreviews({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      child: Column(
        children: [
          AuroraListTile(title: 'My Gallery', subtitle: '12 artworks', leadingIcon: Icons.photo_library_outlined, onTap: () {}),
          AuroraSettingsTile(title: 'Appearance', icon: Icons.palette_outlined, onTap: () {}),
          AuroraSettingsTile(
            title: 'Sound effects',
            icon: Icons.volume_up_outlined,
            trailing: Switch(value: true, onChanged: (_) {}),
          ),
        ],
      ),
    );
  }
}
