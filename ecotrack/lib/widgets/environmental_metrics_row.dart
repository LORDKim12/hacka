import 'package:flutter/material.dart';

class EnvironmentalMetricsRow extends StatelessWidget {
  const EnvironmentalMetricsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildMetricPill('Aire: Excelente', const Color(0xFFA5D6A7), Colors.black87)),
            const SizedBox(width: 12),
            Expanded(child: _buildMetricPill('Agua: 8.2 pH', Colors.black.withOpacity(0.08), Colors.black87)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildMetricPill('Ruido: 45dB', Colors.black.withOpacity(0.08), Colors.black87)),
            const SizedBox(width: 12),
            Expanded(child: _buildMetricPill('Sol: UV 3', const Color(0xFFFFCA28), Colors.black87)),
          ],
        ),
      ],
    );
  }

  Widget _buildMetricPill(String text, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
      ),
    );
  }
}
