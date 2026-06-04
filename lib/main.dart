import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'providers/recipe_provider.dart';
import 'screens/main_wrapper.dart';

void main() => runApp(MultiProvider(
  providers: [ChangeNotifierProvider(create: (_) => RecipeProvider()..fetchRecipes())],
  child: const MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen()),
));

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainWrapper())));
  }
  @override
  Widget build(BuildContext context) => Scaffold(body: Center(child: Lottie.asset('assets/animations/loading.json')));
}