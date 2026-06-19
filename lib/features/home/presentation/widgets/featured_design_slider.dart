import 'package:flutter/material.dart';

import '../../../../shared/widgets/design_image.dart';
import '../../../details/domain/entities/mehndi_design.dart';

class FeaturedDesignSlider extends StatelessWidget {
  const FeaturedDesignSlider({
    required this.designs,
    this.onDesignTap,
    super.key,
  });

  final List<MehndiDesign> designs;
  final ValueChanged<MehndiDesign>? onDesignTap;

  @override
  Widget build(BuildContext context) {
    if (designs.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: 230,
      child: PageView.builder(
        controller: PageController(viewportFraction: 0.88),
        itemCount: designs.length,
        itemBuilder: (context, index) {
          final design = designs[index];
          return Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 16 : 6,
              right: index == designs.length - 1 ? 16 : 6,
            ),
            child: _FeaturedDesignCard(
              design: design,
              onTap: () => onDesignTap?.call(design),
            ),
          );
        },
      ),
    );
  }
}

class _FeaturedDesignCard extends StatelessWidget {
  const _FeaturedDesignCard({required this.design, required this.onTap});

  final MehndiDesign design;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: 'design-${design.id}',
              child: DesignImage(
                imageUrl: design.imageUrl,
                borderRadius: BorderRadius.zero,
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.72),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    design.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    design.categoryName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.86),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
