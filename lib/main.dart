import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_store/core/cache/cache_user_repo.dart';
import 'package:online_store/feature/auth/cubit/appauth_cubit.dart';
import 'package:online_store/feature/auth/presentation/screens/on_board_screen.dart';
import 'package:online_store/feature/home/presentation/screens/home_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheUserRepo.init();
  await Supabase.initialize(
    url: "https://azxoqcsyzjbhtjfbusik.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImF6eG9xY3N5empiaHRqZmJ1c2lrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjcyMDA1MzcsImV4cCI6MjA4Mjc3NjUzN30.3lki6-LTl9tN1XC5Vskh9T9lSrvlZdOoay_GFtPjVk4",
  );

  runApp(const OnlineStore());
}

class OnlineStore extends StatelessWidget {
  const OnlineStore({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final bool isLoggin = CacheUserRepo.isLoggedIn();
    return BlocProvider(
      create: (context) => AppauthCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Online Store',
        home: isLoggin ? HomeScreen() : OnBoardScreen(),
      ),
    );
  }
}
