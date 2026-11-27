import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AsyncGate<T> extends StatelessWidget {
  const AsyncGate({
    super.key,
    required this.value,
    required this.builder,
    this.empty,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) builder;
  final Widget? empty;

  @override
  Widget build(BuildContext context) {
    return value.when(
      data: (data) {
        if (empty != null && _isEmpty(data)) return empty!;
        return builder(data);
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text('Could not load data: $error'),
        ),
      ),
    );
  }

  bool _isEmpty(T value) =>
      value is Iterable ? value.isEmpty : value is Map && value.isEmpty;
}
