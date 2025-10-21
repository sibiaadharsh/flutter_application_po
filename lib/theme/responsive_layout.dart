import 'package:flutter/material.dart';
import 'package:flutter_application_po/widgets/side_nav.dart';
class ResponsiveLayout extends StatelessWidget {
  final Widget midSection;

  const ResponsiveLayout({super.key, required this.midSection});

  @override
  Widget build(BuildContext context) {
    final isLargeScreen = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      body: Row(
        children: [
          // Side Nav Bar
          Container(
            color: Colors.black,
            width: isLargeScreen ? 60 : 0, // Hide on small screens
            child: isLargeScreen ? const SideNavigation() : null,
          ),

          // Main Content
          Expanded(
            child: Container(
              color: Colors.grey[850], // Mid section background
              padding: const EdgeInsets.all(16),
              child: midSection,
            ),
          ),
        ],
      ),
    );
  }
}
