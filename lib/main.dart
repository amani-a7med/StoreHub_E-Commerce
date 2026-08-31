import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'core/utils/app_colors.dart';
import 'core/utils/widgets.dart';

import 'auth/cubit/auth_cubit.dart';
import 'auth/data/repo/auth_repo.dart';
import 'auth/presentation/login_screen.dart';

import 'home/cubit/products_cubit.dart';
import 'home/data/repo/products_repo.dart';

import 'cart/cubit/cart_cubit.dart';
import 'cart/data/repo/cart_repo_db.dart';

import 'wishlist/cubit/wishlist_cubit.dart';
import 'wishlist/data/repo/wishlist_repo_db.dart';

import 'orders_profile/cubit/orders_cubit.dart';
import 'orders_profile/data/repo/orders_repo_firestore.dart';
import 'orders_profile/cubit/profile_cubit.dart';
import 'orders_profile/data/repo/profile_repo_firestore.dart';

import 'root_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      // options: DefaultFirebaseOptions.currentPlatform,
      );
  runApp(const StoreHubApp());
}

class StoreHubApp extends StatelessWidget {
  const StoreHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit(AuthRepo())),
        BlocProvider(create: (_) => ProductsCubit(ProductsRepo())),
        BlocProvider(create: (_) => CartCubit(CartRepoDb())),
        BlocProvider(create: (_) => WishlistCubit(WishlistRepoDb())),
        BlocProvider(
            create: (_) => OrdersCubit(OrdersRepoFirestore(), CartRepoDb())),
        BlocProvider(create: (_) => ProfileCubit(ProfileRepoFirestore())),
      ],
      child: MaterialApp(
        title: 'StoreHub',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: AppColors.primary,
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
          scaffoldBackgroundColor: AppColors.background,
          useMaterial3: true,
        ),
        home: const AuthGate(),
      ),
    );
  }
}

/// Decides the initial screen based on Firebase auth state,
/// and keeps listening so login/logout navigates automatically.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: AppLoader());
        }
        if (snapshot.hasData) {
          return const RootScreen();
        }
        return const LoginScreen();
      },
    );
  }
}
