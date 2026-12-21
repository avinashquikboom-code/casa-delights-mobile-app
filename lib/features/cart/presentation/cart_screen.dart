import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
// import '../../../core/network/api_client.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../auth/presentation/auth_provider.dart';
import '../../catalog/data/catalog_providers.dart';

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  bool _placing = false;
  String _paymentMethod = 'RAZORPAY';

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);
    if (!auth.isAuthenticated) {
      return Scaffold(
        appBar: AppBar(title: const Text('My Bag')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.shopping_bag_outlined, size: 56, color: AppColors.gold),
              const SizedBox(height: 12),
              const Text('Sign in to view your shopping bag', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: () => context.push('/login'), child: const Text('Sign In')),
            ],
          ),
        ),
      );
    }

    final cartAsync = ref.watch(cartProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My Bag & Checkout')),
      body: cartAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (cart) {
          final items = (cart['items'] as List).cast<Map<String, dynamic>>();
          if (items.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.cookie_outlined, size: 56, color: AppColors.gold),
                  const SizedBox(height: 12),
                  const Text('Your bag is empty', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: () => context.go('/home'), child: const Text('Explore Cookies')),
                ],
              ),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    ...items.map((item) => Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(mapAssetImage(item['imageUrl'] as String?), width: 52, height: 52, fit: BoxFit.cover),
                            ),
                            title: Text(item['productName'] as String? ?? '', style: const TextStyle(fontWeight: FontWeight.w700)),
                            subtitle: Text('${item['variantName']} × ${item['quantity']}'),
                            trailing: Text(formatInr(item['lineTotal'] as num?), style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.coffee)),
                          ),
                        )),
                    const SizedBox(height: 12),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Payment Method', style: TextStyle(fontWeight: FontWeight.w700)),
                            RadioListTile<String>(
                              value: 'RAZORPAY',
                              groupValue: _paymentMethod,
                              title: const Text('UPI / Cards / Razorpay'),
                              onChanged: (v) => setState(() => _paymentMethod = v!),
                            ),
                            RadioListTile<String>(
                              value: 'COD',
                              groupValue: _paymentMethod,
                              title: const Text('Cash on Delivery'),
                              onChanged: (v) => setState(() => _paymentMethod = v!),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(color: AppColors.creamSoft),
                child: SafeArea(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Payable', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                          Text(formatInr(cart['totalAmount'] as num?), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.chocolate)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _placing
                              ? null
                              : () async {
                                  setState(() => _placing = true);
                                  try {
                                    // TODO(api): Uncomment when connecting live backend.
                                    // final dio = ref.read(dioProvider);
                                    // final orderRes = await dio.post('/orders', data: {
                                    //   'paymentMethod': _paymentMethod,
                                    //   'idempotencyKey': 'mob-${DateTime.now().millisecondsSinceEpoch}',
                                    //   'shippingAddress': {
                                    //     'fullName': auth.user!.name,
                                    //     'phone': auth.user!.phone ?? '9820044556',
                                    //     'line1': '1402 Sea Breeze Residency, Bandra West',
                                    //     'city': 'Mumbai',
                                    //     'state': 'Maharashtra',
                                    //     'pincode': '400050',
                                    //     'country': 'India',
                                    //   },
                                    // });
                                    // final order = orderRes.data['data'] as Map<String, dynamic>;
                                    // if (_paymentMethod == 'RAZORPAY') {
                                    //   final rzp = await dio.post('/payments/razorpay/order', data: {'orderId': order['id']});
                                    //   await dio.post('/payments/razorpay/verify', data: {
                                    //     'orderId': order['id'],
                                    //     'razorpayOrderId': rzp.data['data']['razorpayOrderId'],
                                    //     'razorpayPaymentId': 'pay_mob_${DateTime.now().millisecondsSinceEpoch}',
                                    //     'razorpaySignature': 'sandbox_mobile_verified',
                                    //   });
                                    // }
                                    await Future.delayed(const Duration(milliseconds: 350));
                                    final demoOrderNo = 'CD-DEMO-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
                                    ref.invalidate(cartProvider);
                                    ref.invalidate(myOrdersProvider);
                                    if (context.mounted) {
                                      context.go('/order-success?no=$demoOrderNo');
                                    }
                                  } catch (e) {
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Checkout failed: $e')));
                                    }
                                  } finally {
                                    if (mounted) setState(() => _placing = false);
                                  }
                                },
                          child: Text(_placing ? 'Processing...' : 'Place Order'),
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

class OrderSuccessScreen extends StatelessWidget {
  final String orderNumber;
  const OrderSuccessScreen({super.key, required this.orderNumber});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.chocolateDeep,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle, color: AppColors.gold, size: 78),
              const SizedBox(height: 18),
              const Text('Order Confirmed!', style: TextStyle(color: AppColors.cream, fontSize: 28, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Text(orderNumber, style: const TextStyle(color: AppColors.goldLight, fontSize: 16, letterSpacing: 1.4)),
              const SizedBox(height: 28),
              ElevatedButton(onPressed: () => context.go('/orders'), child: const Text('Track My Order')),
              const SizedBox(height: 10),
              TextButton(onPressed: () => context.go('/home'), child: const Text('Back to Home', style: TextStyle(color: AppColors.cream))),
            ],
          ),
        ),
      ),
    );
  }
}
