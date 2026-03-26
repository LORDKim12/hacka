import 'package:flutter/material.dart';
import 'login_screen.dart';

class OperationsScreen extends StatelessWidget {
  const OperationsScreen({super.key});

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
              _buildHeader(),
              const SizedBox(height: 24),
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth > 1000) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 7,
                          child: _buildLeftColumn(),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          flex: 3,
                          child: _buildRightColumn(),
                        ),
                      ],
                    );
                  } else {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLeftColumn(),
                        const SizedBox(height: 24),
                        _buildRightColumn(),
                      ],
                    );
                  }
                },
              ),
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
            decoration: BoxDecoration(
              color: const Color(0xFFF0F2F5),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: const Row(
              children: [
                Icon(Icons.search, color: Colors.black54),
                SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Buscar operaciones, informes o cuadrillas...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(color: Colors.black54, fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 24),
        IconButton(icon: const Icon(Icons.notifications_none, color: Colors.black54), onPressed: () {}),
        IconButton(icon: const Icon(Icons.settings_outlined, color: Colors.black54), onPressed: () {}),
        IconButton(icon: const Icon(Icons.help_outline, color: Colors.black54), onPressed: () {}),
        const SizedBox(width: 16),
        if (MediaQuery.of(context).size.width > 600)
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text('Portal de Admin', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  Text('Eco Ledger OS', style: TextStyle(fontSize: 10, color: Colors.black54)),
                ],
              ),
              const SizedBox(width: 12),
            ],
          ),
        const CircleAvatar(
          radius: 18,
          backgroundColor: Color(0xFF0C2B20),
          child: Icon(Icons.person, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 8),
        IconButton(
          icon: const Icon(Icons.logout, color: Colors.redAccent),
          tooltip: 'Cerrar Sesión',
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          },
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Centro de Operaciones e IA',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1A1A1A)),
        ),
        SizedBox(height: 8),
        Text(
          'Validación en tiempo real y gestión logística de reportes de residuos en toda la ciudad.',
          style: TextStyle(fontSize: 14, color: Colors.black87),
        ),
      ],
    );
  }

  Widget _buildLeftColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildKPICards(),
        const SizedBox(height: 24),
        _buildValidationTable(),
      ],
    );
  }

  Widget _buildKPICards() {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 600) {
          return Row(
            children: [
              Expanded(child: _buildKPICard('REPORTES\nPENDIENTES', '42', '+12% desde la\nmañana', Colors.red, Icons.show_chart)),
              const SizedBox(width: 16),
              Expanded(child: _buildKPICard('VALIDADOS HOY', '128', 'Alta tasa de\neficiencia', Colors.green, Icons.check_circle, isSingleLineTitle: true)),
              const SizedBox(width: 16),
              Expanded(child: _buildKPICard('CUADRILLAS\nDESPACHADAS', '14', '92% de Cobertura', Colors.blue, Icons.local_shipping)),
            ],
          );
        } else {
          return Column(
            children: [
              _buildKPICard('REPORTES PENDIENTES', '42', '+12% desde la mañana', Colors.red, Icons.show_chart, isSingleLineTitle: true),
              const SizedBox(height: 16),
              _buildKPICard('VALIDADOS HOY', '128', 'Alta tasa de eficiencia', Colors.green, Icons.check_circle, isSingleLineTitle: true),
              const SizedBox(height: 16),
              _buildKPICard('CUADRILLAS DESPACHADAS', '14', '92% de Cobertura', Colors.blue, Icons.local_shipping, isSingleLineTitle: true),
            ],
          );
        }
      },
    );
  }

  Widget _buildKPICard(String title, String value, String subtitle, Color color, IconData icon, {bool isSingleLineTitle = false}) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54, letterSpacing: 0.5, height: isSingleLineTitle ? 1 : 1.3)),
          const SizedBox(height: 16),
          Text(value, style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: 8),
              Expanded(
                child: Text(subtitle, style: TextStyle(color: Colors.black87, fontSize: 11, fontWeight: FontWeight.w600, height: 1.3)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildValidationTable() {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  child: Text('Validación de Reportes\nCiudadanos', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, height: 1.2)),
                ),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(8)),
                      child: const Text('Filtros', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87)),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(8)),
                      child: const Text('Exportar\nCSV', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black87, height: 1.2), textAlign: TextAlign.center),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Colors.black12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: Row(
              children: [
                Expanded(flex: 3, child: Text('EVIDENCIA', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black54, letterSpacing: 1))),
                Expanded(flex: 2, child: Text('UBICACIÓN', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black54, letterSpacing: 1))),
                Expanded(flex: 2, child: Text('ESTADO', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black54, letterSpacing: 1))),
                Expanded(flex: 2, child: Text('ACCIONES', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black54, letterSpacing: 1), textAlign: TextAlign.right)),
              ],
            ),
          ),
          const Divider(height: 1, color: Colors.black12),
          _buildTableRow(
            'https://images.unsplash.com/photo-1611284446314-60a58ac0deb9?auto=format&fit=crop&q=80&w=150',
            'Exceso\nde\nPlástico',
            'Reporte #8821 •\nhace 14m',
            'Distrito\nCentro,\nSector 4',
            'PENDIENTE',
            const Color(0xFFFFF7ED),
            const Color(0xFFEA580C),
            'Asignar\nCuadrilla',
            'VALIDAR',
            const Color(0xFF0C2B20),
            Colors.white,
          ),
          const Divider(height: 1, color: Colors.black12),
          _buildTableRow(
            'https://images.unsplash.com/photo-1528323273322-d81458248d40?auto=format&fit=crop&q=80&w=150',
            'Escombros\nde\nConstrucción',
            'Reporte #8819 •\nhace 42m',
            'Zona\nIndustrial,\nBloque B',
            'DESPACHADO',
            const Color(0xFFF1F5F9),
            const Color(0xFF475569),
            'Rastreando\nCuadrilla...',
            'DETALLES',
            const Color(0xFFF1F5F9),
            const Color(0xFF475569),
            actionIsLabel: true,
          ),
          const Divider(height: 1, color: Colors.black12),
          _buildTableRow(
            'https://images.unsplash.com/photo-1532996122724-e3c354a0b15b?auto=format&fit=crop&q=80&w=150',
            'Reciclables\na Granel',
            'Reporte #8815 • hace\n1h',
            'Parque\nRiverside',
            'VALIDADO',
            const Color(0xFFDCFCE7),
            const Color(0xFF166534),
            'Asignar\nCuadrilla',
            'MARCAR\nRESUELTO',
            const Color(0xFF475569),
            Colors.white,
          ),
          const Divider(height: 1, color: Colors.black12),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: Text('VER TODOS LOS REPORTES ACTIVOS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black87, letterSpacing: 1)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableRow(
    String imageUrl, String title, String subtitle, String location, 
    String status, Color statusBg, Color statusText,
    String actionLabel, String buttonLabel, Color buttonBg, Color buttonText,
    {bool actionIsLabel = false}
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.image, color: Colors.grey, size: 20)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, height: 1.2)),
                      const SizedBox(height: 4),
                      Text(subtitle, style: const TextStyle(fontSize: 10, color: Colors.black54, height: 1.2)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.location_on, size: 14, color: Colors.black87),
                const SizedBox(width: 4),
                Expanded(child: Text(location, style: const TextStyle(fontSize: 11, color: Colors.black87, height: 1.3))),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(12)),
                child: Text(status, style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: statusText, letterSpacing: 0.5)),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(actionLabel, style: TextStyle(fontSize: 10, fontWeight: actionIsLabel ? FontWeight.normal : FontWeight.bold, fontStyle: actionIsLabel ? FontStyle.italic : FontStyle.normal, color: Colors.black87, height: 1.2), textAlign: TextAlign.right),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(color: buttonBg, borderRadius: BorderRadius.circular(4)),
                  child: Text(buttonLabel, style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: buttonText, letterSpacing: 0.5, height: 1.2), textAlign: TextAlign.center),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRightColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildMapAndTeamsCard(),
        const SizedBox(height: 24),
        _buildEfficiencyCard(),
      ],
    );
  }

  Widget _buildMapAndTeamsCard() {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Container(
            height: 250,
            decoration: BoxDecoration(
              color: const Color(0xFF4B5563),
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [const Color(0xFF1B5E20), const Color(0xFF0C2B20)],
              ),
            ),
            child: Stack(
              children: [
                // Simulate map grid lines
                Positioned.fill(
                  child: CustomPaint(painter: _MapGridOverlayPainter()),
                ),
                Positioned(
                  top: 16,
                  left: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: const Color(0xFF065F46), borderRadius: BorderRadius.circular(20)),
                        child: const Text('OPTIMIZACIÓN DE RUTA IA: ON', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                        child: const Text('SEGUIMIENTO GPS EN VIVO', style: TextStyle(color: Colors.black87, fontSize: 8, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 16,
                  right: 16,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(icon: const Icon(Icons.add, size: 20), onPressed: () {}, padding: EdgeInsets.zero, constraints: const BoxConstraints(minWidth: 36, minHeight: 36)),
                        Container(height: 1, width: 36, color: Colors.black12),
                        IconButton(icon: const Icon(Icons.remove, size: 20), onPressed: () {}, padding: EdgeInsets.zero, constraints: const BoxConstraints(minWidth: 36, minHeight: 36)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Equipos Activos', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Icon(Icons.person_add_alt_1_outlined, color: Colors.black87),
                  ],
                ),
                const SizedBox(height: 24),
                _buildTeamItem('T-1', const Color(0xFFC8F0DC), const Color(0xFF16A34A), 'Eco-Response\nAlpha', '3 Tareas\nAsignadas •\nSector 4'),
                const SizedBox(height: 16),
                _buildTeamItem('T-5', const Color(0xFFDBEAFE), const Color(0xFFF59E0B), 'North-West\nLogistics', '1 Tarea Asignada •\nSector 12'),
                const SizedBox(height: 16),
                _buildTeamItem('T-9', const Color(0xFFF3F4F6), Colors.transparent, 'Metro\nSweepers 02', 'Fuera de servicio\n• Repostando', isInactive: true),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(color: const Color(0xFFDBEAFE), borderRadius: BorderRadius.circular(8)),
                  child: const Text('DESPACHAR NUEVA CUADRILLA', style: TextStyle(color: Color(0xFF1E40AF), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1), textAlign: TextAlign.center),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTeamItem(String idLabel, Color bgColor, Color indicatorColor, String title, String subtitle, {bool isInactive = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(12)),
            child: Stack(
              children: [
                Center(
                  child: Text(idLabel, style: TextStyle(fontWeight: FontWeight.bold, color: isInactive ? Colors.black38 : Colors.black87, fontSize: 13)),
                ),
                if (!isInactive)
                  Positioned(
                    bottom: 0,
                    right: 4,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(color: indicatorColor, shape: BoxShape.circle, border: Border.all(color: bgColor, width: 2)),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: isInactive ? Colors.black54 : Colors.black87, height: 1.2)),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(fontSize: 10, color: Colors.black54, height: 1.3)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.black38),
        ],
      ),
    );
  }

  Widget _buildEfficiencyCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF092015), // Dark green
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.bar_chart, color: Color(0xFF4ADE80), size: 24),
          const SizedBox(height: 16),
          const Text('Análisis de Eficiencia', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const Text(
            'La IA ha identificado una\nreducción del 15% en el consumo\nde combustible al desviar la\nCuadrilla Alpha por el Bypass\nCentral.',
            style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.5),
          ),
        ],
      ),
    );
  }
}

class _MapGridOverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.15)
      ..strokeWidth = 1.0;

    // Draw some random grid lines to mimic a techy map
    double spacing = 20.0;
    
    // Diagonal lines
    for (double i = -size.height; i < size.width; i += spacing) {
      canvas.drawLine(Offset(i, 0), Offset(i + size.height, size.height), paint);
    }
    for (double i = 0; i < size.width + size.height; i += spacing) {
      canvas.drawLine(Offset(i, 0), Offset(i - size.height, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
