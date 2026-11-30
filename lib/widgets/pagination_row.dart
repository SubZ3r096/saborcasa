import 'package:flutter/material.dart';
import 'package:saborcasa/share/app_theme.dart';
import 'package:saborcasa/widgets/filterchip_saborcasa.dart';

class PaginationRow extends StatelessWidget {
  final int currentPage;
  final VoidCallback onNext;
  final VoidCallback? onPrev;

  const PaginationRow({super.key, required this.currentPage, required this.onNext, this.onPrev});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        FilterchipSaborcasa(label: 'Todos', isSelected: true, onTap: () {}),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text('$currentPage', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
        ),
        const SizedBox(width: 6),
        GestureDetector(
          onTap: onNext,
          child: const Icon(Icons.arrow_forward, color: AppColors.primary, size: 22),
        ),
      ],
    );
  }
}
