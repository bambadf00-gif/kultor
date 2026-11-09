import 'package:flutter/material.dart';
import 'package:kultor/core/constants/app_assets.dart';

class KultorAppBar extends StatelessWidget implements PreferredSizeWidget {
  const KultorAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 35, child: Image.asset(AppAssets.logo)),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
