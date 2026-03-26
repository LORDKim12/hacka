import 'package:flutter/material.dart';

class CommunitySection extends StatelessWidget {
  const CommunitySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Comunidad',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Estás en el Top 5% de tu ciudad',
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Row(
                  children: [
                    const Text(
                      'Ver ranking\ncompleto',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Color(0xFF1976D2),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.arrow_forward,
                      color: Color(0xFF1976D2),
                      size: 14,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildRankItem(
          rank: '#14',
          name: 'Tú (Guardián)',
          subtitle: 'Nivel actual: 8',
          points: '2,450 pts',
          imageUrl: 'https://i.pravatar.cc/150?img=11',
          isHighlighted: true,
        ),
        _buildRankItem(
          rank: '#13',
          name: 'Elena M.',
          points: '2,610 pts',
          imageUrl: 'https://i.pravatar.cc/150?img=5',
        ),
        _buildRankItem(
          rank: '#15',
          name: 'Carlos R.',
          points: '2,390 pts',
          imageUrl: 'https://i.pravatar.cc/150?img=8',
        ),
      ],
    );
  }

  Widget _buildRankItem({
    required String rank,
    required String name,
    String? subtitle,
    required String points,
    required String imageUrl,
    bool isHighlighted = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isHighlighted ? const Color(0xFFA5D6A7) : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Text(
            rank,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isHighlighted ? Colors.black87 : Colors.black54,
            ),
          ),
          const SizedBox(width: 16),
          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.grey[400],
            child: const Icon(Icons.person, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontWeight: isHighlighted ? FontWeight.bold : FontWeight.w600,
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ],
            ),
          ),
          Text(
            points,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: isHighlighted ? const Color(0xFF2E7D32) : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
