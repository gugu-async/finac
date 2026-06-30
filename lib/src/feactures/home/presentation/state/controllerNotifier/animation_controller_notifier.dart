
import 'package:finac/src/feactures/home/models/animation_model.dart';
import 'package:flutter_riverpod/legacy.dart';

class AnimationControllerNotifier extends StateNotifier<AnimationModel> {
  AnimationControllerNotifier() : super(AnimationModel());

  Future<void> toggleAnimations() async {
    state = state.copyWith(showNavigationBar: true);
  }

  Future<void> setShowNavigationBar(bool it) async {
    state = state.copyWith(showNavigationBar: it);
  }

  Future<void> setShowBoxListTransactions() async {
    state = state.copyWith(showBoxListTransactions: true);
    // setShowAd();
  }

  Future<void> setShowListTransactions() async =>
      state = state.copyWith(showListTransactions: true);

  Future<void> setShowAd() async {
    state = state.copyWith(showAd: true);
    setShowCounter();
  }

  Future<void> setShowAdText() async =>
      state = state.copyWith(showAdText: true);

  Future<void> setShowAdIcon() async =>
      state = state.copyWith(showAdIcon: true);

  Future<void> setShowMainOperations() async =>
      state = state.copyWith(showMainOperations: true);

  Future<void> setShowCounter() async =>
      state = state.copyWith(showCounter: true);

  Future<void> setShowPerfil() async =>
      state = state.copyWith(showPerfil: true);

  Future<void> recoverValues() async {
    state = AnimationModel();
    toggleAnimations();
  }

  Future<void> showNavigationBar(bool it) async =>
      state = state.copyWith(showNavigationBar: it);
}

// Provider global para la animación
final animationControllerProvider =
    StateNotifierProvider<AnimationControllerNotifier, AnimationModel>((ref) {
      return AnimationControllerNotifier();
    });
