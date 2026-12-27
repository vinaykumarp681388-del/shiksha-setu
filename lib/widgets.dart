import 'package:flutter/material.dart';

import 'app_state.dart';

// Shared Material 3 high-contrast child-friendly palette.
const Color kIndigo = Color(0xFF3949AB);
const Color kBg = Color(0xFFF4F6FB);
const Color kGreen = Color(0xFF2E7D32);
const Color kOrange = Color(0xFFE65100);
const Color kRed = Color(0xFFC62828);

/// Standard large, rounded, child-friendly button style.
final ButtonStyle kBigButton = ElevatedButton.styleFrom(
  backgroundColor: kIndigo,
  foregroundColor: Colors.white,
  minimumSize: const Size(120, 54),
  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
  elevation: 2,
  textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
);

/// Shared page shell with an AppBar containing the Kannada/English toggle
/// and a responsive centered body (`maxWidth: 900`).
class AppPage extends StatelessWidget {
  final String title;
  final Widget body;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final Color? backgroundColor;
  final Color? appBarColor;
  final bool centerTitle;

  const AppPage({
    super.key,
    required this.title,
    required this.body,
    this.actions,
    this.floatingActionButton,
    this.backgroundColor,
    this.appBarColor,
    this.centerTitle = false,
  });

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    return Scaffold(
      backgroundColor: backgroundColor ?? kBg,
      appBar: AppBar(
        backgroundColor: appBarColor ?? kIndigo,
        foregroundColor: Colors.white,
        centerTitle: centerTitle,
        elevation: 0,
        title: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          ...?actions,
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            child: TextButton.icon(
              onPressed: app.toggleLang,
              style: TextButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.2),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: const BorderSide(color: Colors.white70, width: 1.2),
                ),
              ),
              icon: const Icon(Icons.translate_rounded, size: 18),
              label: Text(
                app.t('lang_toggle'),
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: body,
          ),
        ),
      ),
      floatingActionButton: floatingActionButton,
    );
  }
}

/// Rounded card container with optional color, border, padding, and tap ripple.
class SoftCard extends StatelessWidget {
  final Widget child;
  final Color? color;
  final Color? borderColor;
  final double borderWidth;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final double radius;

  const SoftCard({
    super.key,
    required this.child,
    this.color,
    this.borderColor,
    this.borderWidth = 1.2,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.radius = 20,
  });

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: BorderSide(
        color: borderColor ?? const Color(0xFFE0E5F2),
        width: borderWidth,
      ),
    );

    return Material(
      color: color ?? Colors.white,
      shape: shape,
      elevation: 1.5,
      shadowColor: Colors.black.withValues(alpha: 0.08),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: Padding(
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}

/// Circular badge displaying a student's emoji avatar.
class AvatarBadge extends StatelessWidget {
  final String emoji;
  final double size;
  final Color? backgroundColor;
  final Color? borderColor;

  const AvatarBadge({
    super.key,
    required this.emoji,
    this.size = 56,
    this.backgroundColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor ?? kIndigo.withValues(alpha: 0.12),
        shape: BoxShape.circle,
        border: Border.all(
          color: borderColor ?? kIndigo.withValues(alpha: 0.3),
          width: 2,
        ),
      ),
      child: Text(
        emoji,
        style: TextStyle(fontSize: size * 0.52),
      ),
    );
  }
}

/// Compact pill displaying a star icon and numeric score.
class ScoreChip extends StatelessWidget {
  final int score;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const ScoreChip({
    super.key,
    required this.score,
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final fg = foregroundColor ?? const Color(0xFF7A4F00);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor ?? const Color(0xFFFFF3CD),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFFFD54F), width: 1.2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_rounded, color: Color(0xFFFFA000), size: 20),
          const SizedBox(width: 4),
          Text(
            '$score',
            style: TextStyle(
              color: fg,
              fontWeight: FontWeight.w800,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}

/// Smooth rounded linear progress bar showing percentage completion for a subject.
class SubjectProgressBar extends StatelessWidget {
  final double progress;
  final Color color;
  final double height;
  final bool showLabel;

  const SubjectProgressBar({
    super.key,
    required this.progress,
    this.color = kIndigo,
    this.height = 10,
    this.showLabel = false,
  });

  @override
  Widget build(BuildContext context) {
    final clamped = progress.clamp(0.0, 1.0);
    final pct = (clamped * 100).round();

    final bar = ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: LinearProgressIndicator(
        value: clamped,
        minHeight: height,
        backgroundColor: color.withValues(alpha: 0.14),
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    );

    if (!showLabel) {
      return bar;
    }

    return Row(
      children: [
        Expanded(child: bar),
        const SizedBox(width: 8),
        Text(
          '$pct%',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    );
  }
}
