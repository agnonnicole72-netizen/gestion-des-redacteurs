import 'package:flutter/material.dart';

class SectionIcone extends StatelessWidget {
  final VoidCallback? onTel;
  final VoidCallback? onMail;
  final VoidCallback? onPartage;

  const SectionIcone({
    super.key,
    this.onTel,
    this.onMail,
    this.onPartage,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _ActionItem(icon: Icons.call, label: 'TEL', color: color, onTap: onTel),
          _ActionItem(icon: Icons.mail, label: 'MAIL', color: color, onTap: onMail),
          _ActionItem(icon: Icons.share, label: 'PARTAGE', color: color, onTap: onPartage),
        ],
      ),
    );
  }
}

class _ActionItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;

  const _ActionItem({
    required this.icon,
    required this.label,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
