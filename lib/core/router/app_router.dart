import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/auth/presentation/onboarding_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/otp_screen.dart';
import '../../features/catalog/presentation/home_screen.dart';
import '../../features/catalog/presentation/categories_screen.dart';
import '../../features/catalog/presentation/product_detail_screen.dart';
import '../../features/cart/presentation/cart_screen.dart';
import '../../features/orders/presentation/orders_screen.dart';
import '../../features/account/presentation/account_screens.dart';

GoRouter createAppRouter({String initialLocation = '/splash'}) => GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(path: '/splash', builder: (_, __) => const SplashScreen()),
        GoRoute(
          path: '/onboarding',
          builder: (_, __) => const OnboardingScreen(),
        ),
        GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
        GoRoute(path: '/otp', builder: (_, __) => const OtpScreen()),
        GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
        GoRoute(
          path: '/categories',
          builder: (_, __) => const CategoriesScreen(),
        ),
        GoRoute(
          path: '/products',
          builder: (_, state) => ProductListScreen(
            categorySlug: state.uri.queryParameters['category'],
          ),
        ),
        GoRoute(
          path: '/product/:slug',
          builder: (_, state) =>
              ProductDetailScreen(slug: state.pathParameters['slug']!),
        ),
        GoRoute(path: '/cart', builder: (_, __) => const CartScreen()),
        GoRoute(
          path: '/order-success',
          builder: (_, state) => OrderSuccessScreen(
            orderNumber: state.uri.queryParameters['no'] ?? 'CD-ORDER',
          ),
        ),
        GoRoute(path: '/orders', builder: (_, __) => const OrdersScreen()),
        GoRoute(path: '/wishlist', builder: (_, __) => const WishlistScreen()),
        GoRoute(
          path: '/addresses',
          builder: (_, __) => const AddressesScreen(),
        ),
        GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
        GoRoute(
          path: '/notifications',
          builder: (_, __) => const NotificationsScreen(),
        ),
        GoRoute(path: '/support', builder: (_, __) => const SupportScreen()),
      ],
    );

final appRouter = createAppRouter();
