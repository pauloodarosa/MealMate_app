import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/product.dart';

class ProductOptionTile extends StatelessWidget {
  const ProductOptionTile({
    super.key,
    required this.product,
    required this.isCheapest,
  });

  final Product product;
  final bool isCheapest;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isCheapest
            ? AppColors.cheapest.withValues(alpha: 0.5)
            : AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCheapest ? AppColors.cheapestBorder : Colors.grey.shade200,
          width: isCheapest ? 2 : 1,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      product.supermarket.label,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    if (isCheapest) ...[
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.star,
                        size: 14,
                        color: AppColors.primary,
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                Formatters.currency(product.price),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isCheapest ? AppColors.primary : AppColors.textPrimary,
                ),
              ),
              Text(
                '${product.unit} · ${Formatters.currency(product.pricePerUnit)}/u',
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
