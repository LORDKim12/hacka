import 'package:flutter/material.dart';
import 'login_screen.dart';

class MarketplaceScreen extends StatelessWidget {
  const MarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9F8),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            bool isDesktop = constraints.maxWidth > 900;
            return SingleChildScrollView(
              padding: EdgeInsets.all(isDesktop ? 32.0 : 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(isDesktop: isDesktop, context: context),
                  const SizedBox(height: 32),
                  if (isDesktop)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildCategories(),
                              const SizedBox(height: 24),
                              _buildMarketplaceGrid(isDesktop: true),
                            ],
                          ),
                        ),
                        const SizedBox(width: 32),
                        const Expanded(
                          flex: 1,
                          child: AnalyticsPanel(),
                        ),
                      ],
                    )
                  else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildCategories(),
                        const SizedBox(height: 16),
                        _buildMarketplaceGrid(isDesktop: false),
                        const SizedBox(height: 32),
                        const AnalyticsPanel(),
                      ],
                    ),
                  const SizedBox(height: 32),
                  const SustainabilityImpactPanel(),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader({required bool isDesktop, required BuildContext context}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.black12),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: 'Buscar materiales, centros o urgencia...',
                    hintStyle: TextStyle(color: Colors.black38, fontSize: 14),
                    prefixIcon: Icon(Icons.search, color: Colors.black45),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            const Icon(Icons.notifications_none, color: Colors.black54),
            const SizedBox(width: 12),
            const Icon(Icons.settings_outlined, color: Colors.black54),
            const SizedBox(width: 12),
            const Icon(Icons.help_outline, color: Colors.black54),
            if (isDesktop) ...[
              const SizedBox(width: 24),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Eco Ledger OS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  Text('ADMINISTRADOR', style: TextStyle(fontSize: 10, color: Colors.black54)),
                ],
              ),
              const SizedBox(width: 12),
              const CircleAvatar(
                radius: 18,
                backgroundColor: Color(0xFF0C2B20),
                child: Icon(Icons.person, color: Colors.white, size: 20),
              ),
            ],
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
        ),
        const SizedBox(height: 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Mercado de Residuos',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0C2B20),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Gestiona flujos de residuos industriales especializados y conecta con\ncentros de reciclaje de alta demanda.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            if (isDesktop)
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add_circle_outline, color: Colors.white, size: 20),
                label: const Text(
                  'Publicar Residuo',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0C2B20),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
          ],
        ),
        if (!isDesktop) ...[
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add_circle_outline, color: Colors.white, size: 20),
              label: const Text(
                'Publicar Residuo',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0C2B20),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildCategories() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _CategoryChip(label: 'Todos los\nMateriales', isSelected: true),
          const SizedBox(width: 8),
          _CategoryChip(label: 'Aceite\nVegetal', isSelected: false),
          const SizedBox(width: 8),
          _CategoryChip(label: 'Electrónicos', isSelected: false),
          const SizedBox(width: 8),
          _CategoryChip(label: 'Tarimas', isSelected: false),
          const SizedBox(width: 16),
          const Row(
            children: [
              Icon(Icons.sort, size: 16, color: Colors.black54),
              SizedBox(width: 4),
              Text('Ordenar por:', style: TextStyle(fontSize: 12, color: Colors.black54)),
              SizedBox(width: 4),
              Text('Urgencia', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildMarketplaceGrid({required bool isDesktop}) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      alignment: WrapAlignment.start,
      children: [
        _MarketItemCard(
          title: 'Aceite Vegetal Usado',
          lotId: '#VO-9921',
          grade: 'Grado Bio-Combustible',
          quantity: '2,400',
          unit: 'L',
          location: 'Rotterdam',
          badgeText: 'ALTA URGENCIA',
          badgeColor: const Color(0xFFFFEBEE),
          badgeTextColor: const Color(0xFFD32F2F),
          icon: Icons.water_drop,
          iconBgColor: const Color(0xFFC8E6C9),
          buttonColor: const Color(0xFF0C2B20),
          buttonTextColor: Colors.white,
          isDesktop: isDesktop,
        ),
        _MarketItemCard(
          title: 'Residuos Electrónicos Mixtos',
          lotId: '#EW-4402',
          grade: 'Placas de Circuito e TIC',
          quantity: '850',
          unit: 'kg',
          location: 'Berlín',
          badgeText: 'RUTINA',
          badgeColor: const Color(0xFFEEEEEE),
          badgeTextColor: Colors.black54,
          icon: Icons.computer,
          iconBgColor: const Color(0xFFE3F2FD),
          buttonColor: const Color(0xFFF5F5F5),
          buttonTextColor: Colors.black87,
          isDesktop: isDesktop,
        ),
        _MarketItemCard(
          title: 'Tarimas Euro Estándar',
          lotId: '#PL-1182',
          grade: 'Grado B Reciclado',
          quantity: '420',
          unit: 'unidades',
          location: 'Lyon',
          badgeText: 'ESTÁNDAR',
          badgeColor: const Color(0xFFFFF3E0),
          badgeTextColor: const Color(0xFFE65100),
          icon: Icons.inventory_2,
          iconBgColor: const Color(0xFFFFCC80),
          buttonColor: const Color(0xFFF5F5F5),
          buttonTextColor: Colors.black87,
          isDesktop: isDesktop,
        ),
        _NewItemCard(isDesktop: isDesktop),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _CategoryChip({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF0C2B20) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: isSelected ? null : Border.all(color: Colors.black12),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _MarketItemCard extends StatelessWidget {
  final String title;
  final String lotId;
  final String grade;
  final String quantity;
  final String unit;
  final String location;
  final String badgeText;
  final Color badgeColor;
  final Color badgeTextColor;
  final IconData icon;
  final Color iconBgColor;
  final Color buttonColor;
  final Color buttonTextColor;
  final bool isDesktop;

  const _MarketItemCard({
    required this.title,
    required this.lotId,
    required this.grade,
    required this.quantity,
    required this.unit,
    required this.location,
    required this.badgeText,
    required this.badgeColor,
    required this.badgeTextColor,
    required this.icon,
    required this.iconBgColor,
    required this.buttonColor,
    required this.buttonTextColor,
    required this.isDesktop,
  });

  @override
  Widget build(BuildContext context) {
    double width = isDesktop ? 260 : double.infinity;
    return Container(
      width: width,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.black87, size: 20),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  badgeText,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: badgeTextColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 4),
          Text(
            'ID de Lote: $lotId • $grade',
            style: const TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F9F8),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('CANTIDAD', style: TextStyle(fontSize: 9, color: Colors.black54, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(quantity, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(width: 2),
                          Text(unit, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F9F8),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('UBICACIÓN', style: TextStyle(fontSize: 9, color: Colors.black54, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(location, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonColor,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Ver Ofertas', style: TextStyle(color: buttonTextColor, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 8),
                  Icon(Icons.arrow_forward, color: buttonTextColor, size: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NewItemCard extends StatelessWidget {
  final bool isDesktop;
  const _NewItemCard({required this.isDesktop});

  @override
  Widget build(BuildContext context) {
    double width = isDesktop ? 260 : double.infinity;
    return Container(
      width: width,
      height: 300, // Matching approx height of items
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.black12, style: BorderStyle.solid), // In a real app we might use a dashed border painter. For now solid or simple rounded is ok.
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.black12,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.add, color: Colors.black54),
          ),
          const SizedBox(height: 16),
          const Text('Publicar Nuevo Residuo', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 8),
          const Text('Únete a más de 1,200 flujos\nempresariales activos', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.black54)),
        ],
      ),
    );
  }
}

class AnalyticsPanel extends StatelessWidget {
  const AnalyticsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF0C2B20),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Mercado de\nCompra',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                ),
              ),
              Icon(Icons.trending_up, color: Colors.greenAccent[400]),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Se detectan picos de demanda actuales en Europa Central para biomasa refinada y recuperación de metales preciosos.',
            style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.5),
          ),
          const SizedBox(height: 32),
          _buildStatRow('MAYOR DEMANDA', '+14%', 'Celdas de Litio', 0.8, '12', '€2.4/kg', Colors.greenAccent[400]!),
          const SizedBox(height: 24),
          _buildStatRow('MERCADO ESTABLE', '+2.4%', 'Vidrio Industrial', 0.32, '45', '€0.15/kg', Colors.white),
          const SizedBox(height: 24),
          _buildStatRow('ALERTA DE ESCASEZ', '+22%', 'Pellets de HDPE', 0.92, '8', '€1.8/kg', Colors.orange),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF0C2B20),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Explorar Centros de Compra', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(String overtitle, String percent, String format, double progress, String places, String price, Color trackColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(overtitle, style: const TextStyle(color: Colors.white54, fontSize: 9, fontWeight: FontWeight.bold)),
            Text(percent, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 4),
        Text(format, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.white24,
                valueColor: AlwaysStoppedAnimation<Color>(trackColor),
                minHeight: 4,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 8),
            Text('${(progress * 100).toInt()}% de Capacidad', style: const TextStyle(color: Colors.white54, fontSize: 9)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Centros de\nCompra', style: TextStyle(color: Colors.white54, fontSize: 10, height: 1.2)),
                const SizedBox(height: 2),
                Text(places, style: const TextStyle(color: Colors.white, fontSize: 14)),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Precio Promedio', style: TextStyle(color: Colors.white54, fontSize: 10)),
                const SizedBox(height: 2),
                Text(price, style: const TextStyle(color: Colors.white, fontSize: 14)),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class SustainabilityImpactPanel extends StatelessWidget {
  const SustainabilityImpactPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2F1),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('IMPACTO DE SOSTENIBILIDAD', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black54, letterSpacing: 1.2)),
                const SizedBox(height: 16),
                const Text(
                  'Tu actividad en el mercado\nha desviado 124 toneladas de\nCO2 este trimestre.',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0C2B20), height: 1.3),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('12.4k', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0C2B20))),
                        const Text('Toneladas Recicladas', style: TextStyle(fontSize: 12, color: Colors.black54)),
                      ],
                    ),
                    const SizedBox(width: 40),
                    Container(width: 1, height: 40, color: Colors.black12),
                    const SizedBox(width: 40),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('€42.1k', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0C2B20))),
                        const Text('Valor Recuperado', style: TextStyle(fontSize: 12, color: Colors.black54)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (MediaQuery.of(context).size.width > 700)
            Container(
              width: 240,
              height: 160,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.grey[300],
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF66BB6A), Color(0xFF2E7D32)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
