import 'package:finac/src/feactures/home/presentation/state/controllerNotifier/generic_slider_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

final genericSliderControllerProvider = StateNotifierProvider.autoDispose
    .family<
      GenericSliderController,
      Animation<Offset>,
      (TickerProvider, Map<String,dynamic>)
    >(
      (ref, args) => GenericSliderController(
        ref,args.$1,args.$2),
    );
