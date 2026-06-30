
import 'package:flutter_riverpod/legacy.dart';

class CircleBorderNotifier extends StateNotifier<bool> {
  CircleBorderNotifier() : super(false);

  void showBorder() {
    state = true;
    Future.delayed(const Duration(milliseconds: 300), () {
      state = false;
    });
  }
}

final circleBorderProvider =
    StateNotifierProvider.family<CircleBorderNotifier, bool, String>(
  (ref, id) => CircleBorderNotifier(),
);
