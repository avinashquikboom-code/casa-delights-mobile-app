import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
// import '../../../core/network/api_client.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../auth/presentation/auth_provider.dart';
import '../data/catalog_providers.dart';

class ProductDetailScreen extends ConsumerStatefulWidget {
  final String slug;
  const ProductDetailScreen({super.key, required this.slug});

  @override
  ConsumerState<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends ConsumerState<ProductDetailScreen> {
  int _selectedVariantIdx = 0;
  bool _adding = false;

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(productDetailProvider(widget.slug));
    final auth = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Tasting Details')),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (p) {
          final variants = (p['variants'] as List).cast<Map<String, dynamic>>();
          final variant = variants[_selectedVariantIdx.clamp(0, variants.length - 1)];
          final imgUrl = (p['images'] as List?)?.isNotEmpty == true ? p['images'][0]['url'] as String? : null;

          return Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    Image.asset(mapAssetImage(imgUrl), height: 290, width: double.infinity, fit: BoxFit.cover),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p['name'] as String? ?? '',
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.chocolate),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            formatInr(num.tryParse(variant['price'].toString())),
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.coffee),
                          ),
                          const SizedBox(height: 12),
                          Text(p['description'] as String? ?? '', style: const TextStyle(height: 1.5)),
                          const SizedBox(height: 20),
                          const Text('Select Box Size', style: TextStyle(fontWeight: FontWeight.w700)),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: List.generate(variants.length, (i) {
                              final v = variants[i];
                              final active = i == _selectedVariantIdx;
                              return ChoiceChip(
                                label: Text('${v['name']} · ${formatInr(num.tryParse(v['price'].toString()))}'),
                                selected: active,
                                selectedColor: AppColors.chocolate,
                                labelStyle: TextStyle(
                                  color: active ? AppColors.gold : AppColors.chocolate,
                                  fontWeight: FontWeight.w600,
                                ),
                                onSelected: (_) => setState(() => _selectedVariantIdx = i),
                              );
                            }),
                          ),
                          if (p['ingredients'] != null) ...[
                            const SizedBox(height: 20),
                            const Text('Ingredients', style: TextStyle(fontWeight: FontWeight.w700)),
                            const SizedBox(height: 4),
                            Text(p['ingredients'] as String, style: TextStyle(fontSize: 13, color: AppColors.chocolate.withValues(alpha: 0.75))),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.creamSoft,
                  border: Border(top: BorderSide(color: AppColors.chocolate.withValues(alpha: 0.1))),
                ),
                child: SafeArea(
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _adding
                              ? null
                              : () async {
                                  if (!auth.isAuthenticated) {
                                    context.push('/login');
                                    return;
                                  }
                                  setState(() => _adding = true);
                                  try {
                                    // TODO(api): Uncomment when connecting live backend.
                                    // await ref.read(dioProvider).post('/cart/items', data: {
                                    //   'productId': p['id'],
                                    //   'variantId': variant['id'],
                                    //   'quantity': 1,
                                    // });
                                    await Future.delayed(const Duration(milliseconds: 250));
                                    ref.invalidate(cartProvider);
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('${p['name']} added to bag')),
                                      );
                                    }
                                  } finally {
                                    if (mounted) setState(() => _adding = false);
                                  }
                                },
                          icon: const Icon(Icons.shopping_bag_outlined),
                          label: Text(_adding ? 'Adding...' : 'Add to Bag'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
