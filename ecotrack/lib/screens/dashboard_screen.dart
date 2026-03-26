import 'package:flutter/material.dart';
import 'login_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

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
              const SizedBox(height: 32),
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth > 1000) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: _buildLeftColumn(),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          flex: 1,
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
                      hintText: 'Buscar métricas eco...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(color: Colors.black54),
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
        const CircleAvatar(
          radius: 20,
          backgroundColor: const Color(0xFF0C2B20),
          child: const Icon(Icons.person, color: Colors.white, size: 20),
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
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isSmall = constraints.maxWidth < 800;
        return Wrap(
          spacing: 16,
          runSpacing: 16,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              width: isSmall ? double.infinity : constraints.maxWidth - 400,
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Salud del Ecosistema Costero',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1A1A1A)),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Telemetría en tiempo real de la red de sensores de Puerto Peñasco.',
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'COMPENSACIÓN DE CARBONO',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black54, letterSpacing: 1),
                  ),
                  SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text('1,284.4', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87)),
                      SizedBox(width: 4),
                      Text('tCO2e', style: TextStyle(fontSize: 14, color: Colors.black54)),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFD4EEDC),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('ESTADO', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32), letterSpacing: 1)),
                  SizedBox(height: 4),
                  Text('ESTABLE', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
                ],
              ),
            ),
          ],
        );
      }
    );
  }

  Widget _buildLeftColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildMapCard(),
        const SizedBox(height: 24),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(flex: 5, child: _buildPollutionMetricsCard()),
              const SizedBox(width: 24),
              Expanded(flex: 4, child: _buildOceanTemperatureCard()),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _buildImpactCard(),
      ],
    );
  }

  Widget _buildMapCard() {
    return Container(
      height: 400,
      decoration: BoxDecoration(
        color: const Color(0xFF1B3D3B), // Dark greenish background mimicking the sea map
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          // Simulate the map landmass
          Positioned(
            top: 20,
            right: 0,
            bottom: 50,
            child: Container(
              width: 300,
              decoration: const BoxDecoration(
                color: Color(0xFFD4B384),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(150),
                  bottomLeft: Radius.circular(50),
                ),
              ),
            ),
          ),
          Positioned(
            top: 24,
            left: 24,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 8),
                  const Text('MAPA DE CALOR DE CONTAMINACIÓN EN VIVO', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 24,
            left: 24,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(color: const Color(0xFF0C2B20), borderRadius: BorderRadius.circular(8)),
                  child: const Row(
                    children: [
                      Icon(Icons.layers, color: Colors.white, size: 16),
                      SizedBox(width: 8),
                      Text('Vista Satelital', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                  child: const Row(
                    children: [
                      Icon(Icons.water_drop, color: Colors.black87, size: 16),
                      SizedBox(width: 8),
                      Text('Niveles de Nitrógeno', style: TextStyle(color: Colors.black87, fontSize: 12, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPollutionMetricsCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Métricas de\nContaminación', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, height: 1.2)),
              Icon(Icons.bar_chart, color: Colors.black54),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('MATERIAL PARTICULADO\n(PM2.5)', style: TextStyle(fontSize: 10, color: Colors.black54, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
              const Text('12.4\nMG/M³', style: TextStyle(fontSize: 10, color: Colors.black54, fontWeight: FontWeight.bold), textAlign: TextAlign.right),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: 0.3, backgroundColor: Colors.grey[200], valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF0C2B20)), minHeight: 6, borderRadius: BorderRadius.circular(3)),
          
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('DENSIDAD DE\nMICROPLÁSTICOS', style: TextStyle(fontSize: 10, color: Colors.black54, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
              const Text('DENSIDAD\nALTA', style: TextStyle(fontSize: 10, color: Colors.black54, fontWeight: FontWeight.bold), textAlign: TextAlign.right),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: 0.8, backgroundColor: Colors.grey[200], valueColor: const AlwaysStoppedAnimation<Color>(Colors.red), minHeight: 6, borderRadius: BorderRadius.circular(3)),
        ],
      ),
    );
  }

  Widget _buildOceanTemperatureCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Temperatura del Océano', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text('24.2', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Color(0xFF0C2B20))),
              Text('°C', style: TextStyle(fontSize: 24, color: Colors.black54)),
            ],
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.trending_up, color: Colors.red, size: 20),
              SizedBox(width: 8),
              Text('+1.2° vs promedio', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildImpactCard() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFF092015), // Very dark green
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tu empresa salvó 42 hectáreas\nde ecosistema costero este\ntrimestre.',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white, height: 1.2),
          ),
          const SizedBox(height: 48),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildImpactMetric('ÍNDICE DE BIODIVERSIDAD', '+18%'),
              _buildImpactMetric('PARTICIPACIÓN PÚBLICA', '12.4k'),
              _buildImpactMetric('ECO-CRÉDITOS GANADOS', '450'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildImpactMetric(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildRightColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildSensorsListCard(),
        const SizedBox(height: 24),
        const Text('Alertas del Ecosistema', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
        const SizedBox(height: 16),
        _buildAlertsCard(),
        const SizedBox(height: 24),
        _buildEnergyTransitionCard(),
      ],
    );
  }

  Widget _buildSensorsListCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Unidades con\nSensor', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, height: 1.2)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: const Color(0xFFC8F0DC), borderRadius: BorderRadius.circular(20)),
                child: const Text('24 EN\nLÍNEA', style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Color(0xFF0C2B20), letterSpacing: 1, height: 1.2), textAlign: TextAlign.center),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSensorItem('Contenedor CP-08', 'Sector Playa Hermosa', '94%', true),
          const SizedBox(height: 12),
          _buildSensorItem('Contenedor CP-12', 'Terminal Puerto Viejo', '91%', false),
          const SizedBox(height: 12),
          _buildSensorItem('Contenedor CP-03', 'Marina Norte', '45%', false),
        ],
      ),
    );
  }

  Widget _buildSensorItem(String title, String subtitle, String percentage, bool isAlert) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isAlert ? const Color(0xFFFFF2F2) : const Color(0xFFF5F5F5),
        border: isAlert ? Border.all(color: Colors.red.shade200) : null,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isAlert ? Colors.red.shade900 : Colors.black87, fontSize: 13)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 11)),
              if (isAlert) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xFFDC2626), borderRadius: BorderRadius.circular(4)), // red
                  child: const Text('DESPACHAR', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                ),
              ],
            ],
          ),
          Text(percentage, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isAlert ? Colors.red.shade900 : Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildAlertsCard() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: const Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.waves, color: Colors.orange, size: 20),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('AVISO DE CALIDAD DEL AGUA', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.orange, letterSpacing: 1)),
                    const SizedBox(height: 8),
                    const Text('Floración de Algas Anormal detectada en Sector 4-B.', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, height: 1.3)),
                    const SizedBox(height: 8),
                    const Text('Indicadores tempranos sugieren interferencia de escorrentía local. Se recomienda recolección de muestras.', style: TextStyle(color: Colors.black54, fontSize: 11, height: 1.4)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Text('Revisar Datos', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87)),
                        const SizedBox(width: 16),
                        const Text('Confirmar', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.check_circle_outline, color: Colors.green, size: 20),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('MÉTRICA DE ÉXITO', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.green, letterSpacing: 1)),
                    SizedBox(height: 8),
                    Text('Meta de Restauración de Manglares Alcanzada.', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, height: 1.3)),
                    SizedBox(height: 8),
                    Text('El área 12-A ha alcanzado el 95% de cobertura de dosel desde que comenzó la restauración.', style: TextStyle(color: Colors.black54, fontSize: 11, height: 1.4)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEnergyTransitionCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: const Color(0xFFF4F4F4), borderRadius: BorderRadius.circular(16)), 
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.bolt, color: Colors.black87, size: 20),
          ),
          const SizedBox(height: 16),
          const Text('Transición a Energía\nSostenible', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, height: 1.2)),
          const SizedBox(height: 12),
          const Text('El centro de operaciones funciona actualmente con energía 100% solar recolectada in situ.', style: TextStyle(color: Colors.black54, fontSize: 12, height: 1.4)),
          const SizedBox(height: 24),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text('Independencia de la Red', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black87)),
              Text('100%', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87)),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: 1.0, backgroundColor: Colors.grey[300], valueColor: const AlwaysStoppedAnimation<Color>(Colors.black87), minHeight: 4),
        ],
      ),
    );
  }
}
