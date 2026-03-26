import 'package:flutter/material.dart';
import 'login_screen.dart'; // Needed for logout logic in header

class GovernmentDashboardScreen extends StatefulWidget {
  const GovernmentDashboardScreen({super.key});

  @override
  State<GovernmentDashboardScreen> createState() => _GovernmentDashboardScreenState();
}

class _GovernmentDashboardScreenState extends State<GovernmentDashboardScreen> {
  final List<MapHotspot> hotspots = [
    MapHotspot(
      top: 100,
      left: 150,
      color: Colors.red,
      title: 'Playa Bonita - Zona Crítica',
      description: 'Acumulación severa de microplásticos y redes de pesca abandonadas. Se requiere intervención inmediata de cuadrilla pesada.',
      severity: 'Alto',
    ),
    MapHotspot(
      top: 220,
      left: 320,
      color: Colors.orange,
      title: 'Estero San José',
      description: 'Presencia moderada de residuos urbanos tras lluvias. Nivel de urgencia preventivo.',
      severity: 'Medio',
    ),
    MapHotspot(
      top: 300,
      left: 80,
      color: Colors.red,
      title: 'Zona Industrial Sur',
      description: 'Detección de vertido no autorizado en canal pluvial. Investigación ESG en curso para empresa colindante.',
      severity: 'Crítico',
    ),
    MapHotspot(
      top: 120,
      left: 450,
      color: Colors.green,
      title: 'Reserva El Vizcaíno',
      description: 'Zona bajo mantenimiento preventivo. Estado de limpieza: 92%.',
      severity: 'Bajo',
    ),
  ];

  void _showHotspotDetails(MapHotspot hotspot) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: hotspot.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Prioridad: ${hotspot.severity}',
                    style: TextStyle(color: hotspot.color, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
                IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              hotspot.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0C2B20)),
            ),
            const SizedBox(height: 12),
            Text(
              hotspot.description,
              style: const TextStyle(fontSize: 16, color: Colors.black87, height: 1.5),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0C2B20),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Asignar Recurso Operativo', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9F8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopNavBar(context),
              const SizedBox(height: 32),
              const Text(
                'Centro de Mando Estatal',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF0C2B20)),
              ),
              const SizedBox(height: 8),
              const Text(
                'Visión macroscópica del impacto ambiental y regulación empresarial.',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 32),
              _buildMacroKPIs(context),
              const SizedBox(height: 32),
              _buildMainContentGrid(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopNavBar(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 48,
            decoration: BoxDecoration(color: const Color(0xFFF0F2F5), borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Icon(Icons.search, color: Colors.black54),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(hintText: 'Buscar empresas, reportes o zonas...', border: InputBorder.none, hintStyle: TextStyle(color: Colors.black54, fontSize: 14)),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 24),
        IconButton(icon: const Icon(Icons.notifications_none, color: Colors.black54), onPressed: () {}),
        IconButton(icon: const Icon(Icons.settings_outlined, color: Colors.black54), onPressed: () {}),
        const SizedBox(width: 16),
        if (MediaQuery.of(context).size.width > 600)
          const Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Admin Gubernamental', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  Text('Municipio Central', style: TextStyle(fontSize: 10, color: Colors.black54)),
                ],
              ),
              SizedBox(width: 12),
            ],
          ),
        const CircleAvatar(radius: 18, backgroundColor: Color(0xFF0C2B20), child: Icon(Icons.account_balance, color: Colors.white, size: 20)),
        const SizedBox(width: 8),
        IconButton(
          icon: const Icon(Icons.logout, color: Colors.redAccent),
          tooltip: 'Cerrar Sesión',
          onPressed: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
          },
        ),
      ],
    );
  }

  Widget _buildMacroKPIs(BuildContext context) {
    bool isDesktop = MediaQuery.of(context).size.width > 800;
    
    List<Widget> cards = [
      _buildKPICard('Residuos Recolectados', '124,5 T', '+12% este mes', Icons.recycling, const Color(0xFF10B981)),
      _buildKPICard('Empresas Certificadas', '85', 'Programa Sello Verde', Icons.verified_user_outlined, const Color(0xFFF59E0B)),
      _buildKPICard('Ciudadanos Activos', '14,2k', 'Voluntarios reportando', Icons.groups_outlined, const Color(0xFF8B5CF6)),
    ];

    return isDesktop
        ? Row(children: cards.map((c) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8.0), child: c))).toList())
        : GridView.count(
            crossAxisCount: isDesktop ? 3 : (MediaQuery.of(context).size.width > 600 ? 3 : 1),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 2.0,
            children: cards,
          );
  }

  Widget _buildKPICard(String title, String value, String subtitle, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black54, height: 1.2)),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: color, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black54, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMainContentGrid(BuildContext context) {
    bool isDesktop = MediaQuery.of(context).size.width > 900;
    
    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: _buildLiveHotspotsCard(),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 1,
            child: _buildESGRadarCard(),
          ),
        ],
      );
    } else {
      return Column(
        children: [
          _buildLiveHotspotsCard(),
          const SizedBox(height: 24),
          _buildESGRadarCard(),
        ],
      );
    }
  }

  Widget _buildLiveHotspotsCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.black.withOpacity(0.05))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Mapa de Calor Interactivo', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0C2B20))),
              Icon(Icons.zoom_in, color: Colors.black54),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            height: 450,
            decoration: BoxDecoration(
              color: const Color(0xFFF0FDF4),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF22C55E).withOpacity(0.3)),
            ),
            clipBehavior: Clip.antiAlias,
            child: InteractiveViewer(
              maxScale: 3.0,
              minScale: 1.0,
              boundaryMargin: const EdgeInsets.all(100),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _DashboardMapPainter(),
                      size: const Size(1000, 1000),
                    ),
                  ),
                  ...hotspots.map((hotspot) => _buildMapHotspotDot(hotspot)),
                  
                  // Label info
                  Positioned(
                    top: 20,
                    left: 20,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)],
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('MODO INTERACTIVO', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF16A34A))),
                          Text('Pellizcar para zoom • Tocar puntos', style: TextStyle(fontSize: 11, color: Colors.black54)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _LegendItem(color: Colors.red, text: 'Crítico'),
              SizedBox(width: 16),
              _LegendItem(color: Colors.orange, text: 'Moderado'),
              SizedBox(width: 16),
              _LegendItem(color: Colors.green, text: 'Estable'),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildMapHotspotDot(MapHotspot hotspot) {
    return Positioned(
      top: hotspot.top,
      left: hotspot.left,
      child: GestureDetector(
        onTap: () => _showHotspotDetails(hotspot),
        child: Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: hotspot.color.withOpacity(0.4),
            shape: BoxShape.circle,
          ),
          child: Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              color: hotspot.color,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildESGRadarCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.black.withOpacity(0.05))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Radar Regulatorio (ESG)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0C2B20))),
              Icon(Icons.security, color: Colors.black54),
            ],
          ),
          const SizedBox(height: 24),
          _buildCompanyRow('Industrias Océano', 98, true),
          _buildCompanyRow('Plásticos del Noroeste', 45, false),
          _buildCompanyRow('EcoHotel Las Palmas', 92, true),
          _buildCompanyRow('Manufactura Express', 60, false),
          _buildCompanyRow('Constructora Litoral', 88, true),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: Colors.black.withOpacity(0.1)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Ver Directorio Completo', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCompanyRow(String name, int score, bool isCompliant) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: isCompliant ? const Color(0xFFECFDF5) : const Color(0xFFFEF2F2),
            child: Icon(isCompliant ? Icons.check_circle_outline : Icons.warning_amber_rounded, color: isCompliant ? const Color(0xFF10B981) : const Color(0xFFEF4444), size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87)),
                Text(isCompliant ? 'En Cumplimiento ESG' : 'Revisión Requerida', style: TextStyle(fontSize: 11, color: isCompliant ? const Color(0xFF10B981) : const Color(0xFFEF4444))),
              ],
            ),
          ),
          Text('$score', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isCompliant ? const Color(0xFF0C2B20) : const Color(0xFFEF4444))),
        ],
      ),
    );
  }
}

class MapHotspot {
  final double top;
  final double left;
  final Color color;
  final String title;
  final String description;
  final String severity;

  MapHotspot({
    required this.top,
    required this.left,
    required this.color,
    required this.title,
    required this.description,
    required this.severity,
  });
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String text;
  const _LegendItem({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(fontSize: 12, color: Colors.black54, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _DashboardMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 12.0
      ..strokeCap = StrokeCap.round;

    // Simulate some roads
    canvas.drawLine(const Offset(-100, 200), Offset(size.width * 0.9, -50), paint);
    canvas.drawLine(Offset(size.width * 0.3, 0), Offset(size.width + 100, size.height * 0.7), paint);
    canvas.drawLine(Offset(size.width * 0.8, -50), Offset(size.width * 0.2, size.height + 100), paint);
    canvas.drawLine(const Offset(-100, 500), Offset(size.width + 100, size.height * 0.8), paint);
    
    // Add some soft green areas
    final fillPaint = Paint()
      ..color = const Color(0xFFCDE2C6).withOpacity(0.5)
      ..style = PaintingStyle.fill;
    
    final path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.2)
      ..lineTo(size.width * 0.8, size.height * 0.1)
      ..lineTo(size.width, size.height * 0.6)
      ..lineTo(size.width * 0.4, size.height * 0.9)
      ..close();
    
    canvas.drawPath(path, fillPaint);

    final waterPaint = Paint()
      ..color = Colors.blue.withOpacity(0.1)
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(Offset(size.width * 0.7, size.height * 0.8), 120, waterPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
