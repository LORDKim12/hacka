import 'package:flutter/material.dart';
import 'login_screen.dart';

class GovernmentProfileScreen extends StatelessWidget {
  const GovernmentProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9F8),
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth > 900) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 5,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildHeroCard(),
                                const SizedBox(height: 24),
                                _buildValidationCard(),
                                const SizedBox(height: 24),
                                Row(
                                  children: [
                                    Expanded(child: _buildStatCard('1,428', 'CUPONES CANJEADOS', '+12%', Colors.green)),
                                    const SizedBox(width: 24),
                                    Expanded(child: _buildStatCard('3.2 t', 'RESIDUOS DESVIADOS', 'Top 5%', Colors.orange)),
                                  ],
                                ),
                                const SizedBox(height: 24),
                                _buildLocalMapCard(),
                              ],
                            ),
                          ),
                          const SizedBox(width: 24),
                          Expanded(
                            flex: 3,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildAchievementsCard(),
                                const SizedBox(height: 24),
                                _buildRankingCard(),
                                const SizedBox(height: 24),
                                _buildForecastCard(),
                              ],
                            ),
                          ),
                        ],
                      );
                    }
                    
                    // Mobile layout
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeroCard(),
                        const SizedBox(height: 20),
                        _buildAchievementsCard(),
                        const SizedBox(height: 20),
                        _buildValidationCard(),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(child: _buildStatCard('1,428', 'CUPONES CANJEADOS', '+12%', Colors.green)),
                            const SizedBox(width: 16),
                            Expanded(child: _buildStatCard('3.2 t', 'RESIDUOS DESVIADOS', 'Top 5%', Colors.orange)),
                          ],
                        ),
                        const SizedBox(height: 20),
                        _buildRankingCard(),
                        const SizedBox(height: 20),
                        _buildLocalMapCard(),
                        const SizedBox(height: 20),
                        _buildForecastCard(),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Buscar métricas eco...',
                  hintStyle: TextStyle(color: Colors.black38, fontSize: 14),
                  prefixIcon: Icon(Icons.search, color: Colors.black54, size: 20),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          const Icon(Icons.notifications_none, color: Colors.black54),
          const SizedBox(width: 16),
          const Icon(Icons.settings_outlined, color: Colors.black54),
          const SizedBox(width: 16),
          const Icon(Icons.help_outline, color: Colors.black54),
          const SizedBox(width: 24),
          if (MediaQuery.of(context).size.width > 700)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: const [
                    Text('GreenBite Café', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    Text('SOCIO PREMIUM', style: TextStyle(fontSize: 10, color: Colors.black54, letterSpacing: 1.1)),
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
      ),
    );
  }

  Widget _buildHeroCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Icon(Icons.eco, color: Color(0xFF10B981), size: 40),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 12,
                      runSpacing: 4,
                      children: [
                        const Text(
                          'GreenBite Café',
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFD1FAE5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'CERTIFICADO',
                            style: TextStyle(color: Color(0xFF065F46), fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Pioneros en gastronomía residuo cero en el área metropolitana. Priorizamos el abastecimiento local y el compostaje orgánico en todos los nodos operativos.',
                      style: TextStyle(color: Colors.black54, fontSize: 13, height: 1.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'PROGRESO DEL DISTINTIVO SUSTENTABLE',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black87, letterSpacing: 0.5),
              ),
              Text(
                '84%',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: const LinearProgressIndicator(
              value: 0.84,
              backgroundColor: Color(0xFFE5E7EB),
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF0C2B20)),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Valida 12 cupones más para alcanzar el estatus de "Eco-Lider".',
            style: TextStyle(fontSize: 11, color: Colors.black54, fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }

  Widget _buildValidationCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFE0E7FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.qr_code_scanner, color: Color(0xFF4F46E5), size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Validación de Cupones', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text('Escanea el QR o ingresa el código de recompensa del ciudadano.', style: TextStyle(fontSize: 12, color: Colors.black54)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 450) {
                return Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: _buildCodeTextField(),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 1,
                      child: _buildApplyButton(),
                    ),
                  ],
                );
              } else {
                return Column(
                  children: [
                    _buildCodeTextField(),
                    const SizedBox(height: 12),
                    _buildApplyButton(),
                  ],
                );
              }
            },
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 350) {
                return Row(
                  children: [
                    Expanded(child: _buildScanButton()),
                    const SizedBox(width: 16),
                    Expanded(flex: 2, child: _buildLastValidCard()),
                  ],
                );
              } else {
                return Column(
                  children: [
                    _buildScanButton(),
                    const SizedBox(height: 12),
                    _buildLastValidCard(),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCodeTextField() {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: const [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Ingresa código (ej. ECO-8829)',
                hintStyle: TextStyle(color: Colors.black38, fontSize: 13, fontFamily: 'monospace'),
                border: InputBorder.none,
              ),
            ),
          ),
          Icon(Icons.keyboard, color: Colors.black38, size: 20),
        ],
      ),
    );
  }

  Widget _buildApplyButton() {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.check_circle_outline, size: 18),
      label: const Text('Aplicar Descuento'),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF0C2B20),
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 0,
      ),
    );
  }

  Widget _buildScanButton() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        children: const [
          Icon(Icons.camera_alt_outlined, color: Colors.black54),
          SizedBox(height: 4),
          Text('ESCANEAR QR', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black87), textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildLastValidCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 16,
            backgroundColor: Color(0xFFD1FAE5),
            child: Text('JP', style: TextStyle(color: Color(0xFF065F46), fontSize: 12, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Último: Juan Pérez', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis, maxLines: 1),
                Text('Validado hace 5m', style: TextStyle(fontSize: 10, color: Colors.black54), overflow: TextOverflow.ellipsis, maxLines: 1),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String value, String label, String badge, Color badgeColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: badgeColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  badgeColor == Colors.green ? Icons.eco : Icons.delete_outline,
                  color: badgeColor,
                  size: 20,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  badge,
                  style: TextStyle(color: badgeColor, fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Colors.black54, fontWeight: FontWeight.bold, letterSpacing: 0.5),
          ),
          const SizedBox(height: 12),
          Container(
            height: 3,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: badgeColor == Colors.green ? 7 : 4,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black87,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Expanded(
                  flex: badgeColor == Colors.green ? 3 : 6,
                  child: Container(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1B4332),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Logros Desbloqueados',
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildBadge(Icons.eco, 'ORIGEN', true),
              _buildBadge(Icons.autorenew, 'PRO-CICLO', true),
              _buildBadge(Icons.lock_outline, 'ELITE', false),
            ],
          ),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white30),
              minimumSize: const Size(double.infinity, 40),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Ver Todas las Recompensas', style: TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(IconData icon, String label, bool unlocked) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: unlocked ? Colors.white.withOpacity(0.15) : Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: unlocked ? Colors.white30 : Colors.transparent),
          ),
          child: Icon(
            icon,
            color: unlocked ? Colors.white : Colors.white38,
            size: 28,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: unlocked ? Colors.white : Colors.white38,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildRankingCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Ránking de Socios', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              Icon(Icons.trending_up, color: Colors.black54, size: 20),
            ],
          ),
          const SizedBox(height: 20),
          _buildRankingItem(1, 'Eco-Hub Plaza', '2,102 pts', true),
          const SizedBox(height: 12),
          _buildRankingItem(2, 'GreenBite Café', '1,884 pts', true, isMe: true),
          const SizedBox(height: 12),
          _buildRankingItem(3, 'Bio-Mart Central', '1,540 pts', false),
          const SizedBox(height: 12),
          _buildRankingItem(4, 'Pure Water Org', '1,211 pts', false, isDown: true),
          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 12),
          Center(
            child: TextButton.icon(
              onPressed: () {},
              icon: const Text('Acceso al Ránking Completo', style: TextStyle(color: Colors.black87, fontSize: 12, fontWeight: FontWeight.bold)),
              label: const Icon(Icons.open_in_new, size: 14, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRankingItem(int rank, String name, String points, bool isUp, {bool isMe = false, bool isDown = false}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isMe ? const Color(0xFF0C2B20) : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: isMe ? null : Border.all(color: Colors.black12),
      ),
      child: Row(
        children: [
          Text(
            '#$rank',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              fontStyle: FontStyle.italic,
              color: isMe ? Colors.white : Colors.black54,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: isMe ? Colors.white : Colors.black87,
                  ),
                ),
                Text(
                  points,
                  style: TextStyle(
                    fontSize: 11,
                    color: isMe ? Colors.white70 : Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          if (isMe)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text('TÚ', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
            )
          else if (isUp)
            const Icon(Icons.keyboard_arrow_up, color: Colors.black54, size: 16)
          else if (isDown)
            const Icon(Icons.keyboard_arrow_down, color: Colors.red, size: 16)
          else
            const Icon(Icons.remove, color: Colors.black26, size: 16),
        ],
      ),
    );
  }

  Widget _buildLocalMapCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1B4332),
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1B5E20), Color(0xFF0C2B20)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(radius: 12, backgroundColor: Color(0xFF8B5CF6), child: Text('A', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))),
                    const SizedBox(width: 4),
                    const CircleAvatar(radius: 12, backgroundColor: Color(0xFF10B981), child: Text('B', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))),
                    const SizedBox(width: 4),
                    const CircleAvatar(radius: 12, backgroundColor: Color(0xFFF59E0B), child: Text('C', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))),
                    const SizedBox(width: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD1FAE5),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text('+4k', style: TextStyle(color: Color(0xFF065F46), fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 120),
          const Text(
            'Huella Local',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tu red sostenible es más activa en el Distrito Norte. El 86% de tus usuarios utiliza transporte ecológico.',
            style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildForecastCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pronóstico Trimestral de Sustentabilidad',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, height: 1.3),
          ),
          const SizedBox(height: 24),
          _buildForecastBar('CO2', '-1.2t', 0.8, const Color(0xFF0C2B20)),
          const SizedBox(height: 16),
          _buildForecastBar('H2O', '-400L', 0.6, const Color(0xFF475569)),
          const SizedBox(height: 16),
          _buildForecastBar('ENG', '-85kW', 0.7, Colors.brown),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
            ),
            child: RichText(
              text: const TextSpan(
                style: TextStyle(color: Colors.black87, fontSize: 12, height: 1.5),
                children: [
                  TextSpan(text: 'Visión Experta: ', style: TextStyle(fontWeight: FontWeight.bold)),
                  TextSpan(text: 'Tu incremento en la validación de cupones ha acelerado la economía circular local en un '),
                  TextSpan(text: '18.4%', style: TextStyle(fontWeight: FontWeight.bold)),
                  TextSpan(text: ' desde la última auditoría.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForecastBar(String label, String value, double progress, Color color) {
    return Row(
      children: [
        SizedBox(
          width: 32,
          child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Stack(
            children: [
              Container(
                height: 6,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              FractionallySizedBox(
                widthFactor: progress,
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 48,
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          ),
        ),
      ],
    );
  }
}
