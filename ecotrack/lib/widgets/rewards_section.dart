import 'package:flutter/material.dart';

class RewardsSection extends StatelessWidget {
  const RewardsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Canjear\nRecompensas',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                height: 1.1,
              ),
            ),
            Row(
              children: [
                _buildChip('Todos', isSelected: false),
                const SizedBox(width: 8),
                _buildChip('Alimentos', isSelected: true),
              ],
            ),
          ],
        ),
        const SizedBox(height: 20),
        _buildRewardCard(
          title: 'Mercado Local Orgánico',
          description: 'Válido en todas tus compras de productos de temporada esta semana.',
          points: '400 pts',
          tag: '-15% Desc.',
          imagePlaceholderColor: const Color(0xFF4DB6AC),
          imageIcon: Icons.storefront,
        ),
        const SizedBox(height: 16),
        _buildRewardCard(
          title: 'Pase Semanal Transporte',
          description: 'Viaja sin límites en toda la red de buses y metro de la ciudad por 7 días.',
          points: '1,200 pts',
          tag: 'Ilimitado',
          tagColor: const Color(0xFFFFB300),
          imagePlaceholderColor: const Color(0xFF546E7A),
          imageIcon: Icons.directions_bus,
        ),
        const SizedBox(height: 16),
        _buildRewardCard(
          title: 'Café Eco-Amigable',
          description: 'Trae tu propio vaso y obtén una bebida gratis al comprar tu café matutino.',
          points: '250 pts',
          tag: '2x1 Eco-Café',
          tagColor: const Color(0xFFFFB300),
          imagePlaceholderColor: const Color(0xFF212121),
          imageIcon: Icons.local_cafe,
        ),
      ],
    );
  }

  Widget _buildChip(String label, {required bool isSelected}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFA5D6A7) : const Color(0xFFE0E0E0),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.black87 : Colors.black54,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          fontSize: 13,
        ),
      ),
    );
  }

  Widget _buildRewardCard({
    required String title,
    required String description,
    required String points,
    required String tag,
    Color tagColor = const Color(0xFFFFCA28),
    required Color imagePlaceholderColor,
    required IconData imageIcon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: Stack(
              children: [
                Container(
                  height: 140,
                  width: double.infinity,
                  color: imagePlaceholderColor,
                  child: Center(
                    child: Icon(
                      imageIcon,
                      size: 60,
                      color: Colors.white.withOpacity(0.5),
                    ),
                  ),
                ),
                Positioned(
                  top: 16,
                  right: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: tagColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      tag,
                      style: const TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.stars,
                          color: Color(0xFF795548), // Bronze/gold color for coin
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          points,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Color(0xFF795548),
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E7D32),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        'Canjear',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
