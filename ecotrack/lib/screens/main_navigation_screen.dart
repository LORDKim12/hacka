import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'operations_screen.dart';
import 'report_screen.dart';
import 'wallet_screen.dart';
import 'marketplace_screen.dart';
import 'register_screen.dart'; // To import RegisterRole
import 'convocatorias_screen.dart';
import 'government_dashboard_screen.dart';
import 'government_operations_screen.dart';
import '../widgets/bottom_nav_bar.dart';

class MainNavigationScreen extends StatefulWidget {
  final RegisterRole userRole;

  const MainNavigationScreen({
    super.key,
    this.userRole = RegisterRole.company, // Default fallback
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      widget.userRole == RegisterRole.government ? const GovernmentDashboardScreen() : const DashboardScreen(),
      widget.userRole == RegisterRole.government ? const GovernmentOperationsScreen() : const OperationsScreen(),
      const ReportScreen(),
      const WalletScreen(),
      const MarketplaceScreen(),
      const ConvocatoriasScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 800) {
            // Desktop Layout
            return Row(
              children: [
                _buildSideNav(),
                Expanded(
                  child: IndexedStack(
                    index: _currentIndex,
                    children: _screens,
                  ),
                ),
              ],
            );
          } else {
            // Mobile Layout
            return IndexedStack(
              index: _currentIndex,
              children: _screens,
            );
          }
        },
      ),
      bottomNavigationBar: MediaQuery.of(context).size.width <= 800
          ? CustomBottomNavBar(
              currentIndex: _currentIndex,
              userRole: widget.userRole,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
            )
          : null,
    );
  }

  Widget _buildSideNav() {
    return Container(
      width: 250,
      color: const Color(0xFFF7F9F8),
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Libro Ecológico', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF0C2B20))),
                SizedBox(height: 4),
                Text('Sustentabilidad Empresarial', style: TextStyle(fontSize: 10, color: Colors.black54, letterSpacing: 1.2)),
              ],
            ),
          ),
          const SizedBox(height: 48),
          _buildSideNavItem(Icons.grid_view, 'Panel', 0),
          if (widget.userRole != RegisterRole.company)
            _buildSideNavItem(Icons.assignment_outlined, 'Operaciones', 1),
          if (widget.userRole != RegisterRole.company)
            _buildSideNavItem(Icons.school_outlined, 'Convocatorias', 5),
          if (widget.userRole != RegisterRole.government)
            _buildSideNavItem(Icons.storefront, 'Mercado', 4),
          _buildSideNavItem(Icons.person_outline, 'Perfil', 3),
          const Spacer(),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0C2B20),
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Generar Reporte', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildSideNavItem(IconData icon, String label, int index) {
    bool isSelected = _currentIndex == index;
    return InkWell(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          boxShadow: isSelected
              ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2))]
              : null,
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? const Color(0xFF0C2B20) : Colors.black54, size: 20),
            const SizedBox(width: 16),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? const Color(0xFF0C2B20) : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
