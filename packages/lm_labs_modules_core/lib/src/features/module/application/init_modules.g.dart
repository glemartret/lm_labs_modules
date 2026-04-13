// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'init_modules.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(initModules)
final initModulesProvider = InitModulesFamily._();

final class InitModulesProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  InitModulesProvider._({
    required InitModulesFamily super.from,
    required List<LmLabsModule> super.argument,
  }) : super(
         retry: null,
         name: r'initModulesProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$initModulesHash();

  @override
  String toString() {
    return r'initModulesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    final argument = this.argument as List<LmLabsModule>;
    return initModules(ref, modules: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is InitModulesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$initModulesHash() => r'17c3b29f0c5e06706f0aaea1b959f35105b553e1';

final class InitModulesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<void>, List<LmLabsModule>> {
  InitModulesFamily._()
    : super(
        retry: null,
        name: r'initModulesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  InitModulesProvider call({List<LmLabsModule> modules = const []}) =>
      InitModulesProvider._(argument: modules, from: this);

  @override
  String toString() => r'initModulesProvider';
}
