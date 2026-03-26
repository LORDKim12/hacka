import 'package:flutter/material.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Map Placeholder
          Positioned.fill(
            child: Container(
              color: const Color(0xFFE4EDE1), // Map background color
              child: CustomPaint(
                painter: _MapGridPainter(),
              ),
            ),
          ),
          
          // Markers
          _buildMapMarker(context, top: 440, left: 100, label: 'Punto Limpio', icon: Icons.recycling, color: const Color(0xFF1B5E20)),
          _buildMapMarker(context, top: 380, right: 60, label: 'Eco-Market', icon: Icons.storefront, color: const Color(0xFF5D4037)),
          _buildMapMarker(context, top: 560, right: 90, label: 'Contenedor Lleno', icon: Icons.priority_high, color: const Color(0xFFC26E60), isAlert: true),

          // Search Bar & Filter Chips
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(),
                const SizedBox(height: 20),
                _buildSearchBar(),
                const SizedBox(height: 16),
                _buildFilterChips(),
              ],
            ),
          ),

          // Floating Action Buttons Right
          Positioned(
            bottom: 150,
            right: 20,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildFab(Icons.layers_outlined),
                const SizedBox(height: 16),
                _buildFab(Icons.my_location),
              ],
            ),
          ),

          // Floating Action Button Center Bottom
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Center(
              child: _buildReportButton(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapMarker(BuildContext context, {double? top, double? left, double? right, required String label, required IconData icon, required Color color, bool isAlert = false}) {
    return Positioned(
      top: top,
      left: left,
      right: right,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                )
              ]
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                 BoxShadow(
                  color: Colors.black12,
                  blurRadius: 3,
                  offset: Offset(0, 2),
                )
              ],
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: isAlert ? const Color(0xFFC62828) : Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 20,
          backgroundColor: Colors.black,
          child: Icon(Icons.person, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 12),
        const Text(
          'EcoTrack',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1B5E20),
          ),
        ),
        const Spacer(),
        const Text(
          'Modo Fácil',
          style: TextStyle(
            color: Color(0xFF1B5E20),
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Buscar puntos de reciclaje..',
          hintStyle: const TextStyle(color: Colors.black45, fontSize: 14),
          prefixIcon: const Icon(Icons.search, color: Colors.black87),
          suffixIcon: Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(width: 1, height: 24, color: Colors.grey.withOpacity(0.3)),
                const SizedBox(width: 12),
                const Icon(Icons.language, color: Color(0xFF1976D2), size: 18),
                const SizedBox(width: 4),
                const Text('ES', style: TextStyle(color: Color(0xFF1976D2), fontSize: 12, fontWeight: FontWeight.bold)),
                const SizedBox(width: 16),
              ],
            ),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          _buildChip('Reciclaje', Icons.recycling, true),
          const SizedBox(width: 12),
          _buildChip('Eco-Kiosk', Icons.delete_outline, false),
          const SizedBox(width: 12),
          _buildChip('Alertas', Icons.warning_amber_rounded, false),
        ],
      ),
    );
  }

  Widget _buildChip(String label, IconData icon, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFA5D6A7) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: Colors.black87),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFab(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
             color: Colors.black12,
             blurRadius: 8,
             offset: Offset(0, 4),
          ),
        ],
      ),
      child: Icon(icon, color: Colors.black87, size: 26),
    );
  }

  Widget _buildReportButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF236A26),
        borderRadius: BorderRadius.circular(40),
        boxShadow: const [
          BoxShadow(
             color: Colors.black26,
             blurRadius: 10,
             offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.camera_alt_outlined, color: Colors.white, size: 28),
          SizedBox(width: 12),
          Text(
            'Reportar\nCerca',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 12.0
      ..strokeCap = StrokeCap.round;

    // Simulate some roads
    canvas.drawLine(Offset(-50, 150), Offset(size.width * 0.8, -50), paint);
    canvas.drawLine(Offset(size.width * 0.4, 0), Offset(size.width + 50, size.height * 0.5), paint);
    canvas.drawLine(Offset(size.width * 0.8, -50), Offset(size.width * 0.1, size.height + 50), paint);
    canvas.drawLine(Offset(-50, size.height * 0.6), Offset(size.width + 50, size.height * 0.9), paint);
    
    final paintThin = Paint()
      ..color = Colors.white
      ..strokeWidth = 6.0
      ..strokeCap = StrokeCap.round;
      
    canvas.drawLine(Offset(size.width * 0.1, 100), Offset(size.width * 0.5, size.height * 0.3), paintThin);
    canvas.drawLine(Offset(size.width * 0.7, size.height * 0.3), Offset(size.width * 0.4, size.height), paintThin);
    
    // Add some soft green areas
    final fillPaint = Paint()
      ..color = const Color(0xFFCDE2C6).withOpacity(0.5)
      ..style = PaintingStyle.fill;
    
    final path = Path()
      ..moveTo(size.width * 0.5, size.height * 0.5)
      ..lineTo(size.width, size.height * 0.4)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width * 0.3, size.height)
      ..close();
    
    canvas.drawPath(path, fillPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
