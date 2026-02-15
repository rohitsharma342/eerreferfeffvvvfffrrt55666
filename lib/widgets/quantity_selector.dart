import 'package:flutter/material.dart';
import '../config/theme.dart';

class QuantitySelector extends StatelessWidget {
  final int quantity;
  final int maxQuantity;
  final Function(int)? onChanged;
  final bool compact;

  const QuantitySelector({
    super.key,
    required this.quantity,
    required this.maxQuantity,
    this.onChanged,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDisabled = onChanged == null;
    final buttonSize = compact ? 28.0 : 36.0;
    final fontSize = compact ? 14.0 : 16.0;

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildButton(
            icon: Icons.remove,
            onPressed: isDisabled || quantity <= 1
                ? null
                : () => onChanged!(quantity - 1),
            size: buttonSize,
          ),
          Container(
            constraints: BoxConstraints(minWidth: compact ? 32 : 40),
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              quantity.toString(),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          _buildButton(
            icon: Icons.add,
            onPressed: isDisabled || quantity >= maxQuantity
                ? null
                : () => onChanged!(quantity + 1),
            size: buttonSize,
          ),
        ],
      ),
    );
  }

  Widget _buildButton({
    required IconData icon,
    required VoidCallback? onPressed,
    required double size,
  }) {
    return SizedBox(
      width: size,
      height: size,
      child: IconButton(
        onPressed: onPressed,
        padding: EdgeInsets.zero,
        icon: Icon(
          icon,
          size: size * 0.5,
          color: onPressed == null
              ? AppTheme.textSecondary.withOpacity(0.3)
              : AppTheme.primaryColor,
        ),
      ),
    );
  }
}