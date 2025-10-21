  import 'package:flutter/material.dart';

  class SideNavigation extends StatelessWidget {
    const SideNavigation({super.key});

    @override
    Widget build(BuildContext context) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      return Container(
        width: 60,
        color: isDark ? Colors.grey[900] : Colors.grey[200], // fallback background
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            _buildNavItem(context, Icons.home, 'Home', isSelected: false),
            _buildNavItem(context, Icons.description, 'Orders', isSelected: true),
            _buildNavItem(context, Icons.folder, 'Projects', isSelected: false),
            _buildNavItem(context, Icons.shopping_cart, 'Purchases', isSelected: false),
            _buildNavItem(context, Icons.settings, 'Settings', isSelected: false),
            _buildNavItem(context, Icons.bar_chart, 'Reports', isSelected: false),
            _buildNavItem(context, Icons.help, 'Help', isSelected: false),
          ],
        ),
      );
    }

    Widget _buildNavItem(BuildContext context, IconData icon, String label, {required bool isSelected}) {
      final isDark = Theme.of(context).brightness == Brightness.dark;

      return MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            border: isSelected
                ? Border(
                    left: BorderSide(
                      color: Theme.of(context).colorScheme.primary,
                      width: 3,
                    ),
                  )
                : null,
          ),
          child: Tooltip(
            message: label,
            child: IconButton(
              icon: Icon(
                icon,
                color: isSelected
                    ? Theme.of(context).colorScheme.primary
                    : isDark
                        ? Colors.white70 // Light icons in dark mode
                        : Colors.black87, // Dark icons in light mode
              ),
              onPressed: () {
              },
            ),
          ),
        ),
      );
    }
  }
