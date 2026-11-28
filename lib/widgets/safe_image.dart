import 'dart:math' as math;
import 'package:flutter/material.dart';

/// An image widget that safely loads asset images with a fallback placeholder.
/// Never throws unhandled exceptions when an asset is missing.
class SafeImage extends StatelessWidget {
  final String assetPath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final IconData placeholderIcon;
  final String? placeholderLabel;
  final bool isBookCover;

  const SafeImage({
    super.key,
    required this.assetPath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.placeholderIcon = Icons.menu_book_rounded,
    this.placeholderLabel,
    this.isBookCover = false,
  });

  Widget _buildPlaceholder(BuildContext context) {
    final theme = Theme.of(context);
    if (isBookCover) {
      const coverColors = [
        Color(0xFF334F58),
        Color(0xFF984E3F),
        Color(0xFF3D4B65),
        Color(0xFF806345),
        Color(0xFF5C6954),
        Color(0xFF69566C),
      ];
      final index = assetPath.codeUnits.fold<int>(0, (sum, c) => sum + c) %
          coverColors.length;
      return Container(
        width: width,
        height: height,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: coverColors[index],
          borderRadius: borderRadius ?? BorderRadius.zero,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final small = constraints.maxWidth < 100;
            return Stack(
              fit: StackFit.expand,
              children: [
                Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  child: Container(
                    width: 5,
                    color: Colors.black.withValues(alpha: 0.16),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(small ? 9 : 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.auto_stories_outlined,
                        color: const Color(0xFFFFE7C8).withValues(alpha: 0.8),
                        size: small ? 19 : 26,
                      ),
                      SizedBox(height: small ? 5 : 10),
                      Flexible(
                        child: Text(
                          placeholderLabel ?? 'Book',
                          textAlign: TextAlign.center,
                          maxLines: small ? 3 : 4,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'serif',
                            fontSize: small ? 11 : 17,
                            height: 1.15,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFFFFF8EC),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      );
    }
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.08),
        borderRadius: borderRadius ?? BorderRadius.zero,
        border: Border.all(
          color: theme.colorScheme.primary.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final shortestSide = math.min(
            constraints.maxWidth,
            constraints.maxHeight,
          );
          final iconSize = shortestSide.isFinite
              ? (shortestSide * 0.6).clamp(0.0, 36.0).toDouble()
              : 36.0;
          final showLabel = placeholderLabel != null && shortestSide >= 60;

          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  placeholderIcon,
                  size: iconSize,
                  color: theme.colorScheme.primary.withValues(alpha: 0.65),
                ),
                if (showLabel) ...[
                  const SizedBox(height: 4),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Text(
                      placeholderLabel!,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.primary.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (assetPath.isEmpty) {
      return _buildPlaceholder(context);
    }

    Widget imageWidget = Image.asset(
      assetPath,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return _buildPlaceholder(context);
      },
    );

    if (borderRadius != null) {
      imageWidget = ClipRRect(
        borderRadius: borderRadius!,
        child: imageWidget,
      );
    }

    return imageWidget;
  }
}
