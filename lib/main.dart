import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'core/providers/theme_provider.dart';
import 'features/auth/viewmodels/auth_viewmodel.dart';
import 'features/auth/views/splash_screen.dart';
import 'features/auth/views/login_screen.dart';
import 'features/auth/views/signup_screen.dart';
import 'features/auth/views/forgot_password_screen.dart';

import 'features/home/viewmodels/home_viewmodel.dart';
import 'features/home/views/home_screen.dart';
import 'features/home/views/search_screen.dart';
import 'features/home/views/product_detail_screen.dart';
import 'features/home/models/product.dart';

import 'features/cart/viewmodels/cart_viewmodel.dart';
import 'features/cart/views/cart_screen.dart';

import 'features/checkout/viewmodels/checkout_viewmodel.dart';
import 'features/checkout/views/checkout_screen.dart';
import 'features/checkout/views/confirmation_screen.dart';

import 'features/profile/views/profile_screen.dart';
import 'features/profile/views/orders_screen.dart';
import 'features/profile/views/order_detail_screen.dart';
import 'features/profile/views/addresses_screen.dart';
import 'features/profile/views/payment_methods_screen.dart';
import 'features/profile/views/settings_screen.dart';
import 'features/profile/views/help_center_screen.dart';
import 'features/profile/views/contact_screen.dart';
import 'features/profile/views/privacy_policy_screen.dart';
import 'features/profile/views/terms_of_service_screen.dart';
import 'features/profile/views/change_password_screen.dart';

void main() {
  runApp(const VistaliaApp());
}

class VistaliaApp extends StatelessWidget {
  const VistaliaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
        ChangeNotifierProvider(create: (_) => CartViewModel()),
        ChangeNotifierProvider(create: (_) => CheckoutViewModel()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp.router(
            title: 'Vistalia',
            theme: themeProvider.currentTheme,
            debugShowCheckedModeBanner: false,
            routerConfig: _router,
          );
        },
      ),
    );
  }
}

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignUpScreen(),
    ),
    GoRoute(
      path: '/forgot-password',
      builder: (context, state) => const ForgotPasswordScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/search',
      builder: (context, state) => const SearchScreen(),
    ),
    GoRoute(
      path: '/product/:id',
      builder: (context, state) {
        final product = state.extra as Product;
        return ProductDetailScreen(product: product);
      },
    ),
    GoRoute(
      path: '/cart',
      builder: (context, state) => const CartScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/checkout',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return CheckoutScreen(
          isBuyNow: extra?['isBuyNow'] ?? false,
          buyNowAmount: extra?['amount'],
        );
      },
    ),
    GoRoute(
      path: '/orders',
      builder: (context, state) => const OrdersScreen(),
    ),
    GoRoute(
      path: '/addresses',
      builder: (context, state) => const AddressesScreen(),
    ),
    GoRoute(
      path: '/payment-methods',
      builder: (context, state) => const PaymentMethodsScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/order/:id',
      builder: (context, state) {
        final orderId = state.pathParameters['id']!;
        final orderData = state.extra as Map<String, dynamic>;
        return OrderDetailScreen(orderId: orderId, orderData: orderData);
      },
    ),
    GoRoute(
      path: '/help',
      builder: (context, state) => const HelpCenterScreen(),
    ),
    GoRoute(
      path: '/contact',
      builder: (context, state) => const ContactScreen(),
    ),
    GoRoute(
      path: '/privacy',
      builder: (context, state) => const PrivacyPolicyScreen(),
    ),
    GoRoute(
      path: '/terms',
      builder: (context, state) => const TermsOfServiceScreen(),
    ),
    GoRoute(
      path: '/change-password',
      builder: (context, state) => const ChangePasswordScreen(),
    ),
    GoRoute(
      path: '/confirmation',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;
        return ConfirmationScreen(
          orderId: extra['orderId'] as String,
          totalAmount: extra['totalAmount'] as double,
        );
      },
    ),
  ],
);
