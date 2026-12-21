import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../auth/presentation/auth_provider.dart';
import '../../catalog/data/catalog_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: AppColors.chocolate,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: auth.isAuthenticated
                  ? Row(
                      children: [
                        const CircleAvatar(
                          radius: 28,
                          backgroundColor: AppColors.gold,
                          child: Icon(Icons.person, color: AppColors.chocolateDeep, size: 28),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(auth.user!.name, style: const TextStyle(color: AppColors.cream, fontSize: 18, fontWeight: FontWeight.w700)),
                              Text(auth.user!.email, style: TextStyle(color: AppColors.cream.withValues(alpha: 0.7), fontSize: 12)),
                              const SizedBox(height: 4),
                              Text('${auth.user!.loyaltyPoints} Reward Points', style: const TextStyle(color: AppColors.goldLight, fontSize: 12, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        const Text('Guest Account', style: TextStyle(color: AppColors.cream, fontSize: 18, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 10),
                        ElevatedButton(onPressed: () => context.push('/login'), child: const Text('Sign In / Join')),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 14),
          _menuTile(Icons.shopping_bag_outlined, 'My Orders', () => context.push('/orders')),
          _menuTile(Icons.favorite_border, 'Wishlist', () => context.push('/wishlist')),
          _menuTile(Icons.location_on_outlined, 'Saved Addresses', () => context.push('/addresses')),
          _menuTile(Icons.notifications_outlined, 'Notifications', () => context.push('/notifications')),
          _menuTile(Icons.support_agent_outlined, 'Concierge & Support', () => context.push('/support')),
          if (auth.isAuthenticated)
            _menuTile(Icons.logout, 'Logout', () async {
              await ref.read(authProvider.notifier).logout();
              if (context.mounted) context.go('/home');
            }),
        ],
      ),
    );
  }

  Widget _menuTile(IconData icon, String title, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: AppColors.coffee),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.chevron_right, color: AppColors.gold),
        onTap: onTap,
      ),
    );
  }
}

class WishlistScreen extends ConsumerWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(wishlistProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const Center(child: Text('Sign in to view your wishlist.')),
        data: (items) => items.isEmpty
            ? const Center(child: Text('No saved delights yet.'))
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: items.length,
                itemBuilder: (context, i) {
                  final p = items[i]['product'] as Map<String, dynamic>;
                  final imgUrl = (p['images'] as List?)?.isNotEmpty == true ? p['images'][0]['url'] as String? : null;
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(mapAssetImage(imgUrl), width: 52, height: 52, fit: BoxFit.cover),
                      ),
                      title: Text(p['name'] as String? ?? ''),
                      subtitle: Text(formatInr(num.tryParse(p['basePrice'].toString()))),
                      onTap: () => context.push('/product/${p['slug']}'),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class AddressesScreen extends ConsumerWidget {
  const AddressesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(addressesProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Addresses')),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const Center(child: Text('Sign in to manage addresses.')),
        data: (list) => list.isEmpty
            ? const Center(child: Text('No saved addresses yet.'))
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: list.length,
                itemBuilder: (context, i) {
                  final a = list[i];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: const Icon(Icons.location_on, color: AppColors.gold),
                      title: Text('${a['fullName']} (${a['label']})'),
                      subtitle: Text('${a['line1']}, ${a['city']}, ${a['state']} - ${a['pincode']}'),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(notificationsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const Center(child: Text('Sign in to view notifications.')),
        data: (list) => list.isEmpty
            ? const Center(child: Text('All caught up!'))
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: list.length,
                itemBuilder: (context, i) {
                  final n = list[i];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: const Icon(Icons.notifications_active_outlined, color: AppColors.gold),
                      title: Text(n['title'] as String? ?? ''),
                      subtitle: Text(n['message'] as String? ?? ''),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Concierge & Support')),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('CASA DELIGHTS Concierge', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                SizedBox(height: 12),
                Text('Email: concierge@casadelights.in'),
                SizedBox(height: 6),
                Text('Phone: +91 22 4890 2211'),
                SizedBox(height: 6),
                Text('Kitchen: Pali Hill, Bandra West, Mumbai 400050'),
                SizedBox(height: 6),
                Text('Hours: Tue – Sun · 10:00 AM – 8:00 PM IST'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
