import 'package:freezed_annotation/freezed_annotation.dart';

part 'remote_config_update.freezed.dart';

@freezed
sealed class RemoteConfigUpdate with _$RemoteConfigUpdate {
  const factory RemoteConfigUpdate({
    required List<String> updatedKeys,
  }) = _RemoteConfigUpdate;
}
