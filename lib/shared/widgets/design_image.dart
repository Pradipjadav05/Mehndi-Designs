import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class DesignImage extends StatelessWidget {
  const DesignImage({
    required this.imageUrl,
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
    this.icon = Icons.spa_outlined,
    super.key,
  });

  final String imageUrl;
  final BorderRadius borderRadius;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    if (imageUrl.isEmpty) {
      return _FallbackImage(icon: icon, borderRadius: borderRadius);
    }

    return ClipRRect(
      borderRadius: borderRadius,
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        placeholder: (context, url) {
          return Shimmer.fromColors(
            baseColor: scheme.surfaceContainerHighest,
            highlightColor: scheme.surface,
            child: ColoredBox(color: scheme.surfaceContainerHighest),
          );
        },
        errorWidget: (context, url, error) {
          return _FallbackImage(icon: icon, borderRadius: BorderRadius.zero);
        },
      ),
    );
  }
}

class _FallbackImage extends StatelessWidget {
  const _FallbackImage({required this.icon, required this.borderRadius});

  final IconData icon;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: borderRadius,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.secondaryContainer,
          borderRadius: borderRadius,
        ),
        child: Center(
          child: Icon(icon, color: scheme.onSecondaryContainer, size: 36),
        ),
      ),
    );
  }
}
