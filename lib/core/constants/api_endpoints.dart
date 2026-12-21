/// CASA DELIGHTS — REST API Endpoint Contracts & Technical Constants
class ApiEndpoints {
  const ApiEndpoints._();

  static const String apiVersion = '/api/v1';

  static const String health = '$apiVersion/health';
  static const String register = '$apiVersion/auth/register';
  static const String login = '$apiVersion/auth/login';
  static const String otpSend = '$apiVersion/auth/otp/send';
  static const String otpVerify = '$apiVersion/auth/otp/verify';
  static const String refresh = '$apiVersion/auth/refresh';
  static const String logout = '$apiVersion/auth/logout';
  static const String me = '$apiVersion/auth/me';

  static const String categories = '$apiVersion/categories';
  static const String products = '$apiVersion/products';
  static const String cart = '$apiVersion/cart';
  static const String wishlist = '$apiVersion/wishlist';
  static const String addresses = '$apiVersion/addresses';
  static const String orders = '$apiVersion/orders';
  static const String razorpayOrder = '$apiVersion/payments/razorpay/order';
  static const String razorpayVerify = '$apiVersion/payments/razorpay/verify';
  static const String serviceability = '$apiVersion/shipments/serviceability';
  static const String coupons = '$apiVersion/coupons';
  static const String banners = '$apiVersion/banners';
  static const String reviews = '$apiVersion/reviews';
  static const String notifications = '$apiVersion/notifications/my';
  static const String support = '$apiVersion/support';
}
