import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_providers.g.dart';

@Riverpod(name: 'themeProvider')
class _Theme extends _$Theme {
  @override
  ThemeMode build() => .dark;

  void toggle() {
    state = state == .light ? .dark : .light;
  }

  // TODO: Read and write to prefs
}
