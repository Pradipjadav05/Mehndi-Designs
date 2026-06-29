import 'package:flutter/material.dart';

import '../../../details/domain/entities/mehndi_design.dart';
import 'design_card.dart';

class HorizontalDesignList extends StatelessWidget {
  const HorizontalDesignList({
    required this.designs,
    this.compact = true,
    this.onDesignTap,
    this.heroTagPrefix,
    super.key,
  });

  final List<MehndiDesign> designs;
  final bool compact;
  final void Function(MehndiDesign design, String heroTag)? onDesignTap;
  final String? heroTagPrefix;

  @override
  Widget build(BuildContext context) {
    if (designs.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: compact ? 188 : 220,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: designs.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final design = designs[index];
          final tagPrefix = heroTagPrefix ?? 'design';
          final heroTag = '$tagPrefix-${design.id}';
          return SizedBox(
            width: compact ? 142 : 164,
            child: DesignCard(
              design: design,
              compact: compact,
              heroTag: heroTag,
              onTap: () => onDesignTap?.call(design, heroTag),
            ),
          );
        },
      ),
    );
  }
}
