// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'async_local_notifications.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(asyncLocalNotifications)
const asyncLocalNotificationsProvider = AsyncLocalNotificationsProvider._();

final class AsyncLocalNotificationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<FlutterLocalNotificationsPlugin>,
          FlutterLocalNotificationsPlugin,
          FutureOr<FlutterLocalNotificationsPlugin>
        >
    with
        $FutureModifier<FlutterLocalNotificationsPlugin>,
        $FutureProvider<FlutterLocalNotificationsPlugin> {
  const AsyncLocalNotificationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'asyncLocalNotificationsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$asyncLocalNotificationsHash();

  @$internal
  @override
  $FutureProviderElement<FlutterLocalNotificationsPlugin> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<FlutterLocalNotificationsPlugin> create(Ref ref) {
    return asyncLocalNotifications(ref);
  }
}

String _$asyncLocalNotificationsHash() =>
    r'b4851908efd88c30939c758cd2de0afec2c1f579';
