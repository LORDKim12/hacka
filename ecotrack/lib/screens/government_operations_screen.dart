import 'package:flutter/material.dart';

enum ReportStatus { pending, assigned, resolved }
enum ReportCategory { all, severe, moderate, mild, resolved }

class OperationReport {
  String title;
  String location;
  String severity;
  Color color;
  String time;
  String category; // 'Químico', 'Residuos', 'Vertedero', 'Plásticos', 'Redes'
  ReportStatus status;
  String? assignedTo;

  OperationReport({
    required this.title,
    required this.location,
    required this.severity,
    required this.color,
    required this.time,
    required this.category,
    this.status = ReportStatus.pending,
    this.assignedTo,
  });
}

class GovernmentOperationsScreen extends StatefulWidget {
  const GovernmentOperationsScreen({super.key});

  @override
  State<GovernmentOperationsScreen> createState() => _GovernmentOperationsScreenState();
}

class _GovernmentOperationsScreenState extends State<GovernmentOperationsScreen> {
  int _selectedFilter = 0; // 0: Todos, 1: Urgentes, 2: Asignados, 3: Resueltos

  final List<OperationReport> _reports = [
    OperationReport(
      title: 'Derrame de Químicos',
      location: 'Polígono Industrial Norte',
      severity: 'Severo',
      color: Colors.red,
      time: 'Hace 20 min',
      category: 'Químico',
    ),
    OperationReport(
      title: 'Acumulación de Macros',
      location: 'Playa Las Conchas (Sector 3)',
      severity: 'Moderado',
      color: Colors.orange,
      time: 'Hace 2 horas',
      category: 'Residuos',
    ),
    OperationReport(
      title: 'Vertedero Clandestino',
      location: 'Ruta 15 Salida',
      severity: 'Severo',
      color: Colors.red,
      time: 'Hace 4 horas',
      category: 'Vertedero',
    ),
    OperationReport(
      title: 'Plásticos en Mangle',
      location: 'Estuario La Choya',
      severity: 'Leve',
      color: Colors.amber,
      time: 'Ayer',
      category: 'Plásticos',
    ),
    OperationReport(
      title: 'Redes Fantasma',
      location: 'Bahía Pelicanos',
      severity: 'Moderado',
      color: Colors.orange,
      time: 'Ayer',
      category: 'Redes',
    ),
  ];

  List<OperationReport> get _filteredReports {
    switch (_selectedFilter) {
      case 1: // Urgentes
        return _reports.where((r) => r.severity == 'Severo' && r.status != ReportStatus.resolved).toList();
      case 2: // Asignados
        return _reports.where((r) => r.status == ReportStatus.assigned).toList();
      case 3: // Resueltos
        return _reports.where((r) => r.status == ReportStatus.resolved).toList();
      default: // Todos
        return _reports;
    }
  }

  void _assignReport(OperationReport report) {
    final teams = ['Cuadrilla Norte', 'Cuadrilla Sur', 'Equipo Costero', 'Brigada Ecológica'];
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Asignar Recurso', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0C2B20))),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Reporte: ${report.title}', style: const TextStyle(fontSize: 14, color: Colors.black54)),
            const SizedBox(height: 16),
            ...teams.map((team) => ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFECFDF5),
                child: Icon(Icons.group, color: Color(0xFF10B981), size: 20),
              ),
              title: Text(team, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
              onTap: () {
                setState(() {
                  report.status = ReportStatus.assigned;
                  report.assignedTo = team;
                });
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Asignado a $team'),
                    backgroundColor: const Color(0xFF0C2B20),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                );
              },
            )),
          ],
        ),
      ),
    );
  }

  void _resolveReport(OperationReport report) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Confirmar Resolución', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0C2B20))),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('¿Marcar "${report.title}" como resuelto?', style: const TextStyle(fontSize: 14)),
            if (report.assignedTo != null) ...[
              const SizedBox(height: 8),
              Text('Asignado a: ${report.assignedTo}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar', style: TextStyle(color: Colors.black54)),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                report.status = ReportStatus.resolved;
                report.color = Colors.green;
                report.severity = 'Resuelto';
              });
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('✅ Reporte marcado como Resuelto'),
                  backgroundColor: const Color(0xFF10B981),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF10B981),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Confirmar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showReportDetails(OperationReport report) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => Container(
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
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: report.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(report.severity, style: TextStyle(color: report.color, fontWeight: FontWeight.bold, fontSize: 12)),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(report.category, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                ),
                const Spacer(),
                IconButton(onPressed: () => Navigator.pop(ctx), icon: const Icon(Icons.close)),
              ],
            ),
            const SizedBox(height: 16),
            Text(report.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF0C2B20))),
            const SizedBox(height: 8),
            Row(children: [
              const Icon(Icons.location_on, size: 14, color: Colors.black54),
              const SizedBox(width: 4),
              Text(report.location, style: const TextStyle(color: Colors.black54)),
            ]),
            const SizedBox(height: 8),
            Row(children: [
              const Icon(Icons.access_time, size: 14, color: Colors.black54),
              const SizedBox(width: 4),
              Text(report.time, style: const TextStyle(color: Colors.black54)),
            ]),
            if (report.assignedTo != null) ...[
              const SizedBox(height: 8),
              Row(children: [
                const Icon(Icons.group, size: 14, color: Color(0xFF10B981)),
                const SizedBox(width: 4),
                Text('Asignado a: ${report.assignedTo}', style: const TextStyle(color: Color(0xFF10B981), fontWeight: FontWeight.bold)),
              ]),
            ],
            const SizedBox(height: 8),
            _buildStatusBadge(report.status),
            const SizedBox(height: 24),
            if (report.status != ReportStatus.resolved) ...[
              Row(
                children: [
                  if (report.status == ReportStatus.pending)
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pop(ctx);
                          _assignReport(report);
                        },
                        icon: const Icon(Icons.person_add, size: 18),
                        label: const Text('Asignar'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          side: const BorderSide(color: Colors.black12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  if (report.status == ReportStatus.pending) const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(ctx);
                        _resolveReport(report);
                      },
                      icon: const Icon(Icons.check_circle, size: 18, color: Colors.white),
                      label: const Text('Resolver', style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0C2B20),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(ReportStatus status) {
    String label;
    Color bgColor;
    Color textColor;
    IconData icon;
    switch (status) {
      case ReportStatus.pending:
        label = 'Pendiente';
        bgColor = const Color(0xFFFEF3C7);
        textColor = const Color(0xFFD97706);
        icon = Icons.hourglass_top;
        break;
      case ReportStatus.assigned:
        label = 'Asignado';
        bgColor = const Color(0xFFDBEAFE);
        textColor = const Color(0xFF2563EB);
        icon = Icons.person;
        break;
      case ReportStatus.resolved:
        label = 'Resuelto';
        bgColor = const Color(0xFFD1FAE5);
        textColor = const Color(0xFF059669);
        icon = Icons.check_circle;
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: textColor),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 12)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isDesktop = MediaQuery.of(context).size.width > 900;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9F8),
      body: SafeArea(
        child: Column(
          children: [
            _buildTopNavBar(context),
            Expanded(
              child: isDesktop
                  ? Row(
                      children: [
                        _buildTriagePanel(context, width: 420),
                        Expanded(child: _buildTacticalMap(context)),
                      ],
                    )
                  : Column(
                      children: [
                        Expanded(flex: 3, child: _buildTacticalMap(context)),
                        Expanded(flex: 2, child: _buildTriagePanel(context, width: double.infinity)),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopNavBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.black12)),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Centro de Operaciones (C2)', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0C2B20))),
                Text('Triage de Reportes Ambientales', style: TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterBadge('Todos', 0),
                const SizedBox(width: 8),
                _buildFilterBadge('Urgentes', 1),
                const SizedBox(width: 8),
                _buildFilterBadge('Asignados', 2),
                const SizedBox(width: 8),
                _buildFilterBadge('Resueltos', 3),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterBadge(String text, int index) {
    bool isSelected = _selectedFilter == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0C2B20) : const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _buildTriagePanel(BuildContext context, {required double width}) {
    final filtered = _filteredReports;
    return Container(
      width: width,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(right: BorderSide(color: Colors.black12)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFFF8FAFC), border: Border(bottom: BorderSide(color: Colors.black.withOpacity(0.05)))),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Cola de Atención (${filtered.length})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const Icon(Icons.sort, color: Colors.black54),
              ],
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check_circle_outline, size: 48, color: Color(0xFF10B981)),
                        SizedBox(height: 12),
                        Text('Sin reportes en esta categoría', style: TextStyle(color: Colors.black54)),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    itemBuilder: (ctx, i) => _buildReportCard(filtered[i]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportCard(OperationReport report) {
    return GestureDetector(
      onTap: () => _showReportDetails(report),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: report.status == ReportStatus.resolved
              ? const Color(0xFFF0FDF4)
              : Colors.white,
          border: Border.all(color: report.status == ReportStatus.resolved ? const Color(0xFF10B981).withOpacity(0.3) : Colors.black.withOpacity(0.05)),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: report.color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                  child: Text(report.severity, style: TextStyle(color: report.color, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(8)),
                  child: Text(report.category, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black54)),
                ),
                const Spacer(),
                Text(report.time, style: const TextStyle(color: Colors.black45, fontSize: 11)),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              report.title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: report.status == ReportStatus.resolved ? Colors.black45 : Colors.black87,
                decoration: report.status == ReportStatus.resolved ? TextDecoration.lineThrough : null,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.location_on, size: 12, color: Colors.black45),
                const SizedBox(width: 4),
                Expanded(child: Text(report.location, style: const TextStyle(color: Colors.black54, fontSize: 12))),
              ],
            ),
            if (report.assignedTo != null) ...[
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.group, size: 12, color: Color(0xFF2563EB)),
                  const SizedBox(width: 4),
                  Text(report.assignedTo!, style: const TextStyle(color: Color(0xFF2563EB), fontSize: 11, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
            const SizedBox(height: 12),
            _buildStatusBadge(report.status),
            const SizedBox(height: 12),
            if (report.status != ReportStatus.resolved)
              Row(
                children: [
                  if (report.status == ReportStatus.pending)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _assignReport(report),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          side: const BorderSide(color: Colors.black12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text('Asignar', style: TextStyle(fontSize: 12, color: Colors.black87, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  if (report.status == ReportStatus.pending) const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => _resolveReport(report),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0C2B20),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text('Resolver', style: TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTacticalMap(BuildContext context) {
    final positions = [
      const Offset(120, 100),
      const Offset(300, 180),
      const Offset(200, 300),
      const Offset(400, 120),
      const Offset(350, 280),
    ];

    final List<Widget> mapPins = [];
    for (int i = 0; i < _reports.length; i++) {
      final r = _reports[i];
      final pos = positions[i % positions.length];
      mapPins.add(
        Positioned(
          left: pos.dx,
          top: pos.dy,
          child: GestureDetector(
            onTap: () => _showReportDetails(r),
            child: _buildMapPin(r),
          ),
        ),
      );
    }

    return Container(
      color: const Color(0xFFF0FDF4),
      child: InteractiveViewer(
        minScale: 1.0,
        maxScale: 3.0,
        boundaryMargin: const EdgeInsets.all(100),
        child: Stack(
          children: <Widget>[
            Positioned.fill(
              child: CustomPaint(
                painter: _OperationsMapPainter(),
              ),
            ),
            // Map pins from reports
            ...mapPins,
            // Top info overlay
            Positioned(
              left: 24,
              top: 24,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.radar, color: Color(0xFF10B981), size: 18),
                        SizedBox(width: 8),
                        Text('Radar Operativo', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF0C2B20))),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Pendientes: ${_reports.where((r) => r.status == ReportStatus.pending).length} • '
                      'Asignados: ${_reports.where((r) => r.status == ReportStatus.assigned).length} • '
                      'Resueltos: ${_reports.where((r) => r.status == ReportStatus.resolved).length}',
                      style: const TextStyle(fontSize: 11, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ),
            // Bottom instruction
            Positioned(
              bottom: 24,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text('Pellizcar para zoom • Tocar pines para detalles', style: TextStyle(fontSize: 11, color: Colors.black54)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMapPin(OperationReport report) {
    IconData icon;
    switch (report.category) {
      case 'Químico':
        icon = Icons.science;
        break;
      case 'Residuos':
        icon = Icons.waves;
        break;
      case 'Vertedero':
        icon = Icons.delete;
        break;
      case 'Plásticos':
        icon = Icons.water;
        break;
      case 'Redes':
        icon = Icons.anchor;
        break;
      default:
        icon = Icons.warning;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: report.color,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 3),
            boxShadow: [
              BoxShadow(color: report.color.withOpacity(0.4), blurRadius: 12, spreadRadius: 2),
            ],
          ),
          child: Center(child: Icon(icon, color: Colors.white, size: 20)),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
          ),
          child: Text(
            report.title.length > 15 ? '${report.title.substring(0, 15)}...' : report.title,
            style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}

class _OperationsMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()
      ..color = const Color(0xFFE4EDE1)
      ..style = PaintingStyle.fill;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    final roadPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 10.0
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(const Offset(-50, 150), Offset(size.width * 0.8, -50), roadPaint);
    canvas.drawLine(Offset(size.width * 0.4, 0), Offset(size.width + 50, size.height * 0.5), roadPaint);
    canvas.drawLine(Offset(size.width * 0.8, -50), Offset(size.width * 0.1, size.height + 50), roadPaint);
    canvas.drawLine(Offset(-50, size.height * 0.6), Offset(size.width + 50, size.height * 0.9), roadPaint);

    final thinRoad = Paint()
      ..color = Colors.white
      ..strokeWidth = 5.0
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(size.width * 0.1, 100), Offset(size.width * 0.5, size.height * 0.3), thinRoad);
    canvas.drawLine(Offset(size.width * 0.7, size.height * 0.3), Offset(size.width * 0.4, size.height), thinRoad);

    // Green park areas
    final parkPaint = Paint()
      ..color = const Color(0xFFCDE2C6).withOpacity(0.5)
      ..style = PaintingStyle.fill;

    final park = Path()
      ..moveTo(size.width * 0.5, size.height * 0.5)
      ..lineTo(size.width, size.height * 0.4)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width * 0.3, size.height)
      ..close();
    canvas.drawPath(park, parkPaint);

    // Water
    final waterPaint = Paint()
      ..color = Colors.blue.withOpacity(0.08)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(size.width * 0.2, size.height * 0.8), 80, waterPaint);
    canvas.drawCircle(Offset(size.width * 0.8, size.height * 0.2), 60, waterPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
