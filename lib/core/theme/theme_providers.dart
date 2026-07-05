import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_providers.g.dart';

@riverpod
class Theme extends _$Theme {
  @override
  ThemeMode build() => .light;

  void toggle() {
    state = state == .light ? .dark : .light;
  }

  // TODO: Read and write to prefs
}
