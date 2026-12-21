import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';

final categoriesProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final dio = ref.watch(dioProvider);
  final res = await dio.get('/categories');
  final list = res.data['data'] as List<dynamic>;
  return list.cast<Map<String, dynamic>>();
});

final bestsellersProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final dio = ref.watch(dioProvider);
  final res = await dio.get('/products', queryParameters: {'bestseller': 'true', 'limit': 8});
  final list = res.data['data']['items'] as List<dynamic>;
  return list.cast<Map<String, dynamic>>();
});

final productsByCategoryProvider = FutureProvider.family<List<Map<String, dynamic>>, String?>((ref, slug) async {
  final dio = ref.watch(dioProvider);
  final res = await dio.get('/products', queryParameters: {
    'limit': 30,
    if (slug != null && slug.isNotEmpty) 'category': slug,
  });
  final list = res.data['data']['items'] as List<dynamic>;
  return list.cast<Map<String, dynamic>>();
});

final productDetailProvider = FutureProvider.family<Map<String, dynamic>, String>((ref, slug) async {
  final dio = ref.watch(dioProvider);
  final res = await dio.get('/products/$slug');
  return res.data['data'] as Map<String, dynamic>;
});

final cartProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final dio = ref.watch(dioProvider);
  final res = await dio.get('/cart');
  return res.data['data'] as Map<String, dynamic>;
});

final myOrdersProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final dio = ref.watch(dioProvider);
  final res = await dio.get('/orders/my');
  final list = res.data['data']['items'] as List<dynamic>;
  return list.cast<Map<String, dynamic>>();
});

final wishlistProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final dio = ref.watch(dioProvider);
  final res = await dio.get('/wishlist');
  final list = res.data['data'] as List<dynamic>;
  return list.cast<Map<String, dynamic>>();
});

final addressesProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final dio = ref.watch(dioProvider);
  final res = await dio.get('/addresses');
  final list = res.data['data'] as List<dynamic>;
  return list.cast<Map<String, dynamic>>();
});

final notificationsProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final dio = ref.watch(dioProvider);
  final res = await dio.get('/notifications/my');
  final list = res.data['data'] as List<dynamic>;
  return list.cast<Map<String, dynamic>>();
});
