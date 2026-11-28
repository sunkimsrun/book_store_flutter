import 'package:flutter/material.dart';
import '../models/book.dart';
import '../state/app_state.dart';
import 'safe_image.dart';

/// Large card widget used for recommended books horizontal carousel.
class RecommendedCard extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;

  const RecommendedCard({
    super.key,
    required this.book,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = AppStateScope.of(context);
    final isLiked = appState.isLiked(book);

    return Container(
      width: 170,
      margin: const EdgeInsets.only(right: 14),
      child: Material(
        color: theme.colorScheme.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: Color(0xFFEDE7DE)),
          borderRadius: BorderRadius.circular(18),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    SafeImage(
                      assetPath: book.cover,
                      width: double.infinity,
                      height: 160,
                      borderRadius: BorderRadius.circular(12),
                      placeholderIcon: Icons.menu_book,
                      placeholderLabel: book.title,
                      isBookCover: true,
                    ),
                    Positioned(
                      top: 6,
                      right: 6,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.85),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          tooltip: isLiked ? 'Unlike' : 'Like',
                          padding: EdgeInsets.zero,
                          constraints:
                              const BoxConstraints(minWidth: 32, minHeight: 32),
                          icon: Icon(
                            isLiked ? Icons.favorite : Icons.favorite_border,
                            color: isLiked
                                ? Colors.redAccent
                                : Colors.grey.shade700,
                            size: 18,
                          ),
                          onPressed: () => appState.toggleLike(book),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  book.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF222222),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  book.genre,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${book.price.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    Row(
                      children: [
                        SafeImage(
                          assetPath: book.posterAvatar,
                          width: 18,
                          height: 18,
                          borderRadius: BorderRadius.circular(9),
                          placeholderIcon: Icons.person,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
