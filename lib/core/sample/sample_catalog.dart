import '../../features/category/domain/entities/mehndi_category.dart';
import '../../features/details/domain/entities/mehndi_design.dart';

class SampleCatalog {
  const SampleCatalog._();

  static final categories = <MehndiCategory>[
    const MehndiCategory(
      id: 'simple',
      name: 'Simple Mehndi Design',
      image: '',
      order: 1,
      isActive: true,
    ),
    const MehndiCategory(
      id: 'arabic',
      name: 'Arabic Mehndi Design',
      image: '',
      order: 2,
      isActive: true,
    ),
    const MehndiCategory(
      id: 'bridal',
      name: 'Bridal Mehndi Design',
      image: '',
      order: 3,
      isActive: true,
    ),
    const MehndiCategory(
      id: 'front-hand',
      name: 'Front Hand Mehndi Design',
      image: '',
      order: 4,
      isActive: true,
    ),
    const MehndiCategory(
      id: 'back-hand',
      name: 'Back Hand Mehndi Design',
      image: '',
      order: 5,
      isActive: true,
    ),
    const MehndiCategory(
      id: 'mandala',
      name: 'Mandala Mehndi Design',
      image: '',
      order: 6,
      isActive: true,
    ),
  ];

  static final designs = <MehndiDesign>[
    MehndiDesign(
      id: 'arabic-floral',
      title: 'Arabic Floral Trail',
      imageUrl:
          'https://images.unsplash.com/photo-1598512752271-33f913a5af13?auto=format&fit=crop&w=900&q=80',
      categoryId: 'arabic',
      categoryName: 'Arabic Mehndi Design',
      tags: const ['arabic', 'floral', 'latest'],
      views: 2450,
      likes: 420,
      downloads: 98,
      isTrending: true,
      isFeatured: true,
      createdAt: DateTime(2026, 2, 11),
    ),
    MehndiDesign(
      id: 'bridal-royal',
      title: 'Royal Bridal Detail',
      imageUrl:
          'https://images.unsplash.com/photo-1583391733956-6c78276477e2?auto=format&fit=crop&w=900&q=80',
      categoryId: 'bridal',
      categoryName: 'Bridal Mehndi Design',
      tags: const ['bridal', 'royal', 'wedding'],
      views: 3810,
      likes: 760,
      downloads: 184,
      isTrending: true,
      isFeatured: true,
      createdAt: DateTime(2026, 2, 9),
    ),
    MehndiDesign(
      id: 'mandala-round',
      title: 'Minimal Mandala Palm',
      imageUrl:
          'https://images.unsplash.com/photo-1602343168117-bb8ffe3e2e9f?auto=format&fit=crop&w=900&q=80',
      categoryId: 'mandala',
      categoryName: 'Mandala Mehndi Design',
      tags: const ['mandala', 'simple', 'palm'],
      views: 1180,
      likes: 210,
      downloads: 66,
      isTrending: false,
      isFeatured: true,
      createdAt: DateTime(2026, 2, 6),
    ),
    MehndiDesign(
      id: 'front-hand-leaves',
      title: 'Front Hand Leafwork',
      imageUrl:
          'https://images.unsplash.com/photo-1596451190630-186aff535bf2?auto=format&fit=crop&w=900&q=80',
      categoryId: 'front-hand',
      categoryName: 'Front Hand Mehndi Design',
      tags: const ['front hand', 'leaf', 'modern'],
      views: 1710,
      likes: 330,
      downloads: 80,
      isTrending: true,
      isFeatured: false,
      createdAt: DateTime(2026, 2, 4),
    ),
    MehndiDesign(
      id: 'simple-fingers',
      title: 'Simple Finger Accents',
      imageUrl:
          'https://images.unsplash.com/photo-1610173827002-62c0f1f05d04?auto=format&fit=crop&w=900&q=80',
      categoryId: 'simple',
      categoryName: 'Simple Mehndi Design',
      tags: const ['simple', 'finger', 'easy'],
      views: 930,
      likes: 144,
      downloads: 39,
      isTrending: false,
      isFeatured: false,
      createdAt: DateTime(2026, 2, 1),
    ),
    MehndiDesign(
      id: 'back-hand-jewel',
      title: 'Back Hand Jewel Pattern',
      imageUrl:
          'https://images.unsplash.com/photo-1594736797933-d0501ba2fe65?auto=format&fit=crop&w=900&q=80',
      categoryId: 'back-hand',
      categoryName: 'Back Hand Mehndi Design',
      tags: const ['back hand', 'stylish', 'jewel'],
      views: 2020,
      likes: 388,
      downloads: 91,
      isTrending: true,
      isFeatured: false,
      createdAt: DateTime(2026, 1, 28),
    ),
  ];

  static List<MehndiDesign> byCategory(String categoryId) {
    return designs
        .where((design) => design.categoryId == categoryId)
        .toList(growable: false);
  }
}
