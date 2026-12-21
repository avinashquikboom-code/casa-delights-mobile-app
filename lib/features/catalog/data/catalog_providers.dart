import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../core/network/api_client.dart';

// ---------------------------------------------------------------------------
// OFFLINE MOCK DATA (API integration temporarily commented out for UI preview)
// TODO(api): Uncomment Dio calls in each provider below when connecting live API.
// ---------------------------------------------------------------------------

final List<Map<String, dynamic>> _mockCategories = [
  {
    'id': 'cat-1',
    'name': 'Signature Cookies',
    'slug': 'signature-cookies',
    'description': 'Thick, gooey, hand-scooped bakery classics baked fresh daily.',
    'imageUrl': '/images/choco-chunk.jpg',
  },
  {
    'id': 'cat-2',
    'name': 'Stuffed Delights',
    'slug': 'stuffed-delights',
    'description': 'Crisp golden edges wrapped around molten Biscoff & cream cheese cores.',
    'imageUrl': '/images/biscoff-swirl.jpg',
  },
  {
    'id': 'cat-3',
    'name': 'Luxury Gift Boxes',
    'slug': 'gift-boxes',
    'description': 'Gold-foiled keepsake boxes curated for unforgettable celebrations.',
    'imageUrl': '/images/gift-box.jpg',
  },
  {
    'id': 'cat-4',
    'name': 'Brownies & Bars',
    'slug': 'brownies-bars',
    'description': 'Fudgy Belgian dark chocolate espresso brownies with toasted walnuts.',
    'imageUrl': '/images/brownies-box.jpg',
  },
];

final List<Map<String, dynamic>> _mockProducts = [
  {
    'id': 'prod-1',
    'name': 'Belgian Dark Choco Chunk',
    'slug': 'belgian-dark-choco-chunk',
    'categorySlug': 'signature-cookies',
    'badge': 'Bestseller',
    'basePrice': 449,
    'description':
        '48-hour cold-fermented browned butter dough studded with 70% Belgian dark chocolate chunks and flaky Maldon sea salt.',
    'ingredients': 'Cultured browned butter, 70% Belgian dark chocolate, unbleached flour, muscovado sugar, sea salt.',
    'images': [
      {'url': '/images/choco-chunk.jpg'},
    ],
    'variants': [
      {'id': 'v-1a', 'name': 'Box of 4 (360g)', 'price': 449},
      {'id': 'v-1b', 'name': 'Box of 6 (540g)', 'price': 649},
      {'id': 'v-1c', 'name': 'Grand Tin of 12', 'price': 1199},
    ],
  },
  {
    'id': 'prod-2',
    'name': 'Salted Butterscotch Caramel',
    'slug': 'salted-butterscotch-caramel',
    'categorySlug': 'signature-cookies',
    'badge': 'Chef Pick',
    'basePrice': 479,
    'description': 'Toasted brown-butter dough draped in glossy house-made sea salt caramel.',
    'ingredients': 'Brown butter, house caramel, roasted cane sugar, cream, wheat flour, flaky sea salt.',
    'images': [
      {'url': '/images/salted-caramel.jpg'},
    ],
    'variants': [
      {'id': 'v-2a', 'name': 'Box of 4 (360g)', 'price': 479},
      {'id': 'v-2b', 'name': 'Box of 6 (540g)', 'price': 689},
    ],
  },
  {
    'id': 'prod-3',
    'name': 'Royal Pistachio & White Choco',
    'slug': 'royal-pistachio-white-choco',
    'categorySlug': 'signature-cookies',
    'badge': 'Limited',
    'basePrice': 529,
    'description': 'Roasted Iranian pistachios folded with velvety ivory couverture chocolate.',
    'ingredients': 'Roasted pistachios, ivory chocolate, cultured butter, organic flour, vanilla bean paste.',
    'images': [
      {'url': '/images/pistachio-cookie.jpg'},
    ],
    'variants': [
      {'id': 'v-3a', 'name': 'Box of 4 (360g)', 'price': 529},
      {'id': 'v-3b', 'name': 'Box of 6 (540g)', 'price': 749},
    ],
  },
  {
    'id': 'prod-4',
    'name': 'Caramelized Biscoff Swirl',
    'slug': 'caramelized-biscoff-swirl',
    'categorySlug': 'stuffed-delights',
    'badge': 'Fan Favorite',
    'basePrice': 489,
    'description': 'Spiced speculoos cookie core topped with a golden Biscoff swirl & crumble.',
    'ingredients': 'Speculoos cookie butter, cinnamon, dark brown sugar, browned butter, wheat flour.',
    'images': [
      {'url': '/images/biscoff-swirl.jpg'},
    ],
    'variants': [
      {'id': 'v-4a', 'name': 'Box of 4 (400g)', 'price': 489},
      {'id': 'v-4b', 'name': 'Box of 6 (600g)', 'price': 699},
    ],
  },
  {
    'id': 'prod-5',
    'name': 'Crimson Red Velvet Stuffed',
    'slug': 'crimson-red-velvet-stuffed',
    'categorySlug': 'stuffed-delights',
    'badge': 'New',
    'basePrice': 499,
    'description': 'Cocoa-kissed red velvet shell oozing with whipped vanilla cream cheese.',
    'ingredients': 'Dutch-process cocoa, cream cheese, buttermilk, cultured butter, white chocolate chips.',
    'images': [
      {'url': '/images/red-velvet.jpg'},
    ],
    'variants': [
      {'id': 'v-5a', 'name': 'Box of 4 (400g)', 'price': 499},
      {'id': 'v-5b', 'name': 'Box of 6 (600g)', 'price': 719},
    ],
  },
  {
    'id': 'prod-6',
    'name': 'The Heritage Gift Assortment',
    'slug': 'heritage-gift-assortment',
    'categorySlug': 'gift-boxes',
    'badge': 'Luxury Gift',
    'basePrice': 899,
    'description': 'Deep chocolate & gold-foil rigid keepsake box with 6 signature artisanal cookies.',
    'ingredients': 'Assorted 100% eggless artisanal cookie collection.',
    'images': [
      {'url': '/images/gift-box.jpg'},
    ],
    'variants': [
      {'id': 'v-6a', 'name': 'Assorted Box of 6', 'price': 899},
      {'id': 'v-6b', 'name': 'Grand Box of 12', 'price': 1699},
    ],
  },
  {
    'id': 'prod-7',
    'name': 'Espresso Walnut Fudge Brownies',
    'slug': 'espresso-walnut-fudge-brownies',
    'categorySlug': 'brownies-bars',
    'badge': 'Rich Cocoa',
    'basePrice': 549,
    'description': 'Dense, glossy dark chocolate brownies infused with fresh arabica espresso.',
    'ingredients': '70% dark chocolate, arabica espresso, toasted walnuts, cultured butter, cocoa powder.',
    'images': [
      {'url': '/images/brownies-box.jpg'},
    ],
    'variants': [
      {'id': 'v-7a', 'name': 'Box of 4 Squares', 'price': 549},
      {'id': 'v-7b', 'name': 'Box of 8 Squares', 'price': 999},
    ],
  },
  {
    'id': 'prod-8',
    'name': 'Midnight Cocoa Tasting Flight',
    'slug': 'midnight-cocoa-tasting-flight',
    'categorySlug': 'gift-boxes',
    'badge': 'Curated',
    'basePrice': 1249,
    'description': 'Curated tasting trio uniting our hero dark chocolate cookies & fudge brownies.',
    'ingredients': 'Belgian dark couverture, cocoa butter, arabica espresso, brown butter, flaky sea salt.',
    'images': [
      {'url': '/images/hero-cookies.jpg'},
    ],
    'variants': [
      {'id': 'v-8a', 'name': 'Signature Flight (8 pcs)', 'price': 1249},
    ],
  },
];

final categoriesProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  // TODO(api): Uncomment when connecting live backend.
  // final dio = ref.watch(dioProvider);
  // final res = await dio.get('/categories');
  // final list = res.data['data'] as List<dynamic>;
  // return list.cast<Map<String, dynamic>>();
  return _mockCategories;
});

final bestsellersProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  // TODO(api): Uncomment when connecting live backend.
  // final dio = ref.watch(dioProvider);
  // final res = await dio.get('/products', queryParameters: {'bestseller': 'true', 'limit': 8});
  // final list = res.data['data']['items'] as List<dynamic>;
  // return list.cast<Map<String, dynamic>>();
  return _mockProducts;
});

final productsByCategoryProvider =
    FutureProvider.family<List<Map<String, dynamic>>, String?>((ref, slug) async {
  // TODO(api): Uncomment when connecting live backend.
  // final dio = ref.watch(dioProvider);
  // final res = await dio.get('/products', queryParameters: {
  //   'limit': 30,
  //   if (slug != null && slug.isNotEmpty) 'category': slug,
  // });
  // final list = res.data['data']['items'] as List<dynamic>;
  // return list.cast<Map<String, dynamic>>();
  if (slug == null || slug.isEmpty) return _mockProducts;
  return _mockProducts.where((p) => p['categorySlug'] == slug).toList();
});

final productDetailProvider =
    FutureProvider.family<Map<String, dynamic>, String>((ref, slug) async {
  // TODO(api): Uncomment when connecting live backend.
  // final dio = ref.watch(dioProvider);
  // final res = await dio.get('/products/$slug');
  // return res.data['data'] as Map<String, dynamic>;
  return _mockProducts.firstWhere(
    (p) => p['slug'] == slug,
    orElse: () => _mockProducts.first,
  );
});

final cartProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  // TODO(api): Uncomment when connecting live backend.
  // final dio = ref.watch(dioProvider);
  // final res = await dio.get('/cart');
  // return res.data['data'] as Map<String, dynamic>;
  return {
    'items': [
      {
        'productName': 'Belgian Dark Choco Chunk',
        'variantName': 'Box of 4 (360g)',
        'quantity': 1,
        'lineTotal': 449,
        'imageUrl': '/images/choco-chunk.jpg',
      },
    ],
    'totalAmount': 449,
  };
});

final myOrdersProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  // TODO(api): Uncomment when connecting live backend.
  // final dio = ref.watch(dioProvider);
  // final res = await dio.get('/orders/my');
  // final list = res.data['data']['items'] as List<dynamic>;
  // return list.cast<Map<String, dynamic>>();
  return [
    {
      'orderNumber': 'CD-261216-G7H8I9',
      'status': 'SHIPPED',
      'totalAmount': 1058,
      'shipment': {
        'awbCode': 'AWBG7H8I9',
        'courierName': 'BlueDart Express',
      },
    },
  ];
});

final wishlistProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  // TODO(api): Uncomment when connecting live backend.
  // final dio = ref.watch(dioProvider);
  // final res = await dio.get('/wishlist');
  // final list = res.data['data'] as List<dynamic>;
  // return list.cast<Map<String, dynamic>>();
  return [
    {'product': _mockProducts[0]},
    {'product': _mockProducts[5]},
  ];
});

final addressesProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  // TODO(api): Uncomment when connecting live backend.
  // final dio = ref.watch(dioProvider);
  // final res = await dio.get('/addresses');
  // final list = res.data['data'] as List<dynamic>;
  // return list.cast<Map<String, dynamic>>();
  return [
    {
      'fullName': 'Meera Nair',
      'label': 'Home',
      'line1': '1402 Sea Breeze Residency, Bandra West',
      'city': 'Mumbai',
      'state': 'Maharashtra',
      'pincode': '400050',
    },
  ];
});

final notificationsProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  // TODO(api): Uncomment when connecting live backend.
  // final dio = ref.watch(dioProvider);
  // final res = await dio.get('/notifications/my');
  // final list = res.data['data'] as List<dynamic>;
  // return list.cast<Map<String, dynamic>>();
  return [
    {
      'title': 'Welcome to Casa Delights!',
      'message': 'Enjoy 15% off your first luxury cookie box with code CASA15.',
    },
    {
      'title': 'Fresh Batch Out of the Oven',
      'message': 'Royal Pistachio & White Choco cookies are cooling now.',
    },
  ];
});
