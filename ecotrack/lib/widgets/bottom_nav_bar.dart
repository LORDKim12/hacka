import 'package:flutter/material.dart';
import '../screens/register_screen.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final RegisterRole userRole;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.userRole = RegisterRole.company,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 12, bottom: 24, left: 8, right: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _buildNavItem(Icons.home_filled, 'Inicio', 0),
          if (userRole != RegisterRole.company)
            _buildNavItem(Icons.map, 'Mapa', 1),
          _buildNavItem(Icons.add_circle, 'Reportar', 2),
          _buildNavItem(Icons.account_balance_wallet, 'Billetera', 3),
          if (userRole != RegisterRole.government)
            _buildNavItem(Icons.storefront, 'Mercado', 4),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final bool isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isSelected)
            Transform.translate(
              offset: const Offset(0, -12),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Color(0xFF2E7D32),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 4),
              child: Icon(
                icon,
                color: Colors.black87,
                size: 28,
              ),
            ),
          Transform.translate(
            offset: Offset(0, isSelected ? -8 : 0),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: isSelected ? Colors.black87 : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
