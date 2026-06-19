import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mehndi_designs/core/constants/app_constants.dart';
import 'package:mehndi_designs/core/constants/mehndi_categories.dart';
import 'package:mehndi_designs/core/theme/app_theme.dart';
import 'package:mehndi_designs/features/category/data/models/mehndi_category_model.dart';
import 'package:mehndi_designs/features/details/data/models/mehndi_design_model.dart';

void main() {
  test('app setup exposes production defaults', () {
    expect(AppConstants.appName, 'Mehndi Designs');
    expect(MehndiCategories.values, hasLength(20));
    expect(MehndiCategories.values, contains('Bridal Mehndi Design'));
  });

  test('theme uses Material 3 for light and dark modes', () {
    final lightTheme = AppTheme.light();
    final darkTheme = AppTheme.dark();

    expect(lightTheme.useMaterial3, isTrue);
    expect(darkTheme.useMaterial3, isTrue);
    expect(lightTheme.colorScheme.brightness, Brightness.light);
    expect(darkTheme.colorScheme.brightness, Brightness.dark);
  });

  test('category model maps Firestore fields safely', () {
    final category = MehndiCategoryModel.fromMap('bridal', {
      'name': 'Bridal Mehndi Design',
      'image': 'https://example.com/bridal.jpg',
      'order': 3,
      'status': true,
    });

    expect(category.id, 'bridal');
    expect(category.name, 'Bridal Mehndi Design');
    expect(category.toMap()['status'], isTrue);
  });

  test('design model maps admin panel schema safely', () {
    final createdAt = DateTime(2026, 1, 15);
    final design = MehndiDesignModel.fromMap('design-1', {
      'title': 'Arabic Floral Mehndi',
      'imageUrl': 'https://example.com/design.jpg',
      'categoryId': 'arabic',
      'categoryName': 'Arabic Mehndi Design',
      'tags': ['arabic', 'floral'],
      'views': 12,
      'likes': 5,
      'downloads': 2,
      'isTrending': true,
      'isFeatured': false,
      'createdAt': createdAt.toIso8601String(),
    });

    expect(design.id, 'design-1');
    expect(design.tags, contains('arabic'));
    expect(design.isTrending, isTrue);
    expect(design.createdAt, createdAt);
  });
}
