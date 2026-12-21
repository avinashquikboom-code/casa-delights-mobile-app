import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../auth/presentation/auth_provider.dart';
import '../../catalog/data/catalog_providers.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    if (!auth.isAuthenticated) {
      return Scaffold(
        appBar: AppBar(title: const Text('My Orders')),
        body: Center(child: ElevatedButton(onPressed: () => context.push('/login'), child: const Text('Sign In to View Orders'))),
      );
    }

    final ordersAsync = ref.watch(myOrdersProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: ordersAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (orders) => orders.isEmpty
            ? const Center(child: Text('No orders placed yet.'))
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: orders.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, i) {
                  final o = orders[i];
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(o['orderNumber'] as String? ?? '', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(color: AppColors.gold.withValues(alpha: 0.25), borderRadius: BorderRadius.circular(14)),
                                child: Text(o['status'] as String? ?? '', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.coffee)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(formatInr(num.tryParse(o['totalAmount'].toString())), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                          if (o['shipment']?['awbCode'] != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text('AWB: ${o['shipment']['awbCode']} (${o['shipment']['courierName']})', style: const TextStyle(fontSize: 12, color: AppColors.coffee)),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
