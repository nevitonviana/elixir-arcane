import 'package:flutter/material.dart';


class GoodPractices extends StatelessWidget {
  const GoodPractices({super.key});

  @override
  Widget build(BuildContext context) {
    return             Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF252A40),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb_outline, color: Color(0xFFF2A840)),
              SizedBox(width: 8),
              Text(
                'Dicas para uma boa poção:',
                style: TextStyle(
                  color: Color(0xFFF2A840),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            '• Use medidas precisas (ml, unidades)\n• Liste ingredientes na ordem de uso\n• Descreva claramente cada passo\n• Adicione dicas especiais se necessário',
            style: TextStyle(
              color: Color(0xFF7E4D4C),
              fontSize: 14,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
