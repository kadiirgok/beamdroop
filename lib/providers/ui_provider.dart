import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'ui_provider.g.dart';

/// Provider for currently selected file to send
@riverpod
class SelectedFile extends _$SelectedFile {
  @override
  File? build() => null;

  void setFile(File? file) {
    state = file;
  }

  void clear() {
    state = null;
  }
}

/// Provider for receiver ID input
@riverpod
class ReceiverIdInput extends _$ReceiverIdInput {
  @override
  String build() => '';

  void setValue(String value) {
    // Only allow numeric input and max 6 digits
    if (value.length <= 6 && RegExp(r'^\d*$').hasMatch(value)) {
      state = value;
    }
  }

  void clear() {
    state = '';
  }

  bool get isValid => state.length == 6;
}
