import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palindromapp/core/theme/app_theme.dart';
import 'package:palindromapp/features/palindrome_checker/presentation/cubit/palindrome_cubit.dart'; // Import PalindromeCubit
import 'package:palindromapp/features/palindrome_checker/presentation/pages/palindrome_page.dart'; // Import PalindromePage
import 'package:palindromapp/injection_container.dart' as di; // di as in dependency injection

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init(); // Initialize GetIt
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<PalindromeCubit>(), // Use PalindromeCubit here
      child: MaterialApp(
        title: 'Palindrome App',
        theme: appTheme, // Use the defined appTheme
        debugShowCheckedModeBanner: false, // Hide the debug banner
        home: const PalindromePage(), // Use PalindromePage as home
      ),
    );
  }
}
