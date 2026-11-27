import 'package:json_annotation/json_annotation.dart';

enum SyncStatus {
  @JsonValue('pending')
  pending('pending'),
  @JsonValue('synced')
  synced('synced'),
  @JsonValue('failed')
  failed('failed'),
  @JsonValue('deleted')
  deleted('deleted');

  const SyncStatus(this.value);

  final String value;

  static SyncStatus fromValue(String? value) => SyncStatus.values.firstWhere(
        (status) => status.value == value,
        orElse: () => SyncStatus.pending,
      );
}
