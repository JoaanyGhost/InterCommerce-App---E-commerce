import 'package:flutter/material.dart';
import '../../../../core/utils/extensions.dart';

class CartSummary extends StatelessWidget {
  final double subtotal;
  final double tax;
  final double discount;
  final VoidCallback? onCheckout;

  const CartSummary({
    super.key,
    required this.subtotal,
    this.tax = 0,
    this.discount = 0,
    this.onCheckout,
  });

  double get total => subtotal + tax - discount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Summary Details
            _buildSummaryRow('Subtotal', subtotal.toCurrency()),
            if (tax > 0) ...[
              const SizedBox(height: 8),
              _buildSummaryRow('IVA (19%)', tax.toCurrency()),
            ],
            if (discount > 0) ...[
              const SizedBox(height: 8),
              _buildSummaryRow(
                'Descuento',
                '-${discount.toCurrency()}',
                color: Colors.green,
              ),
            ],
            const Divider(height: 24),

            // Total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total',
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  total.toCurrency(),
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: context.colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Checkout Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onCheckout,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'Proceder al pago',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 14, color: color ?? Colors.grey[700]),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: color ?? Colors.black87,
          ),
        ),
      ],
    );
  }
}
