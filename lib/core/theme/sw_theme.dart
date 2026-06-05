import 'package:flutter/material.dart';

/// Sumi & Washi (SW) — Core design tokens
class SW {
  static const Color ink       = Color(0xFF1A1714);
  static const Color inkMute   = Color(0xFF6B6862);
  static const Color inkSoft   = Color(0xFF807D75);
  static const Color inkLight  = Color(0xFF9C9A95);
  static const Color paper     = Color(0xFFF1ECE0);
  static const Color paperDeep = Color(0xFFE8E2D0); // slightly deeper paper
  static const Color glass     = Color(0xCCF1ECE0);
  static const Color rule      = Color(0xFFD4D0C5);
  static const Color ruleSoft  = Color(0xFFE4E0D5); // lighter divider
  static const Color shu       = Color(0xFFD93F2B); // Vermilion red
  static const Color shuDeep   = Color(0xFFB8321F); // Deeper vermilion

  // Font family aliases
  static const String serif   = 'Georgia';
  static const String sans    = 'Roboto';
  static const String mono    = 'Courier';
  static const String serifJP = 'Georgia'; // swap for Noto Serif JP later
}

// ─────────────────────────────────────────────────────────────────────
// WashiBg — ivory paper background container
// ─────────────────────────────────────────────────────────────────────
class WashiBg extends StatelessWidget {
  final Widget child;
  const WashiBg({super.key, required this.child});

  @override
  Widget build(BuildContext context) => Container(color: SW.paper, child: child);
}

// ─────────────────────────────────────────────────────────────────────
// GlassCard — frosted glass panel
// ─────────────────────────────────────────────────────────────────────
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  const GlassCard({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: SW.glass,
        border: Border.all(color: SW.rule),
      ),
      child: child,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// Hanko — shu ink circular stamp
// ─────────────────────────────────────────────────────────────────────
class Hanko extends StatelessWidget {
  final String text;
  final double size;
  final double tilt;
  final double fontSize;

  const Hanko(this.text, {super.key, required this.size, required this.tilt, this.fontSize = 20});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: tilt * 3.14159 / 180,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          border: Border.all(color: SW.shu, width: 2),
          borderRadius: BorderRadius.circular(size / 2),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            color: SW.shu,
            fontFamily: SW.serifJP,
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            height: 1.1,
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// Eyebrow — small uppercase label
// ─────────────────────────────────────────────────────────────────────
class Eyebrow extends StatelessWidget {
  final String text;
  final Color? color;
  const Eyebrow(this.text, {super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontFamily: SW.sans,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: color ?? SW.inkMute,
        letterSpacing: 1.2,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// VertLabel — rotated bordered label (washi tape style)
// ─────────────────────────────────────────────────────────────────────
class VertLabel extends StatelessWidget {
  final String text;
  final double size;
  const VertLabel(this.text, {super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return RotatedBox(
      quarterTurns: 1,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(border: Border.all(color: SW.inkMute)),
        child: Text(
          text,
          style: TextStyle(fontFamily: SW.serifJP, fontSize: size, color: SW.inkMute, letterSpacing: 2),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// PillBtn — full-width pill button (primary or outline)
// ─────────────────────────────────────────────────────────────────────
class PillBtn extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final bool primary;

  const PillBtn({super.key, required this.child, this.onTap, this.primary = false});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        decoration: BoxDecoration(
          color: primary ? SW.ink : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
          border: primary ? null : Border.all(color: SW.ink),
        ),
        child: DefaultTextStyle(
          style: TextStyle(
            color: primary ? SW.paper : SW.ink,
            fontFamily: SW.sans,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              child,
              Icon(Icons.arrow_forward_ios, color: primary ? SW.paper : SW.ink, size: 14),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// Rule — single-pixel hairline divider
// ─────────────────────────────────────────────────────────────────────
class Rule extends StatelessWidget {
  final Color color;
  const Rule({super.key, this.color = SW.rule});

  @override
  Widget build(BuildContext context) {
    return Container(height: 1, width: double.infinity, color: color);
  }
}
