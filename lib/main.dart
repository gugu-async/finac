import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:finac/src/core/utils/state/theme_provider.dart';
import 'package:finac/src/feactures/home/presentation/state/controllerNotifier/animation_controller_notifier.dart';
import 'package:finac/src/core/theme/app_theme.dart';
import 'package:finac/src/feactures/home/presentation/screens/home_screen.dart';

void main() => runApp(ProviderScope(child: MyApp()));

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => Future.delayed(Duration(milliseconds: 1500), () {
        ref.read(animationControllerProvider.notifier).toggleAnimations();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme:ref.watch(isDarkModeProvider)? AppTheme.dark:AppTheme.light,
      home: HomeScreen(),
    );
  }
}
