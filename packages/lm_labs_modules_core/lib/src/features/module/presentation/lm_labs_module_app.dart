import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/misc.dart';
import 'package:lm_labs_modules_core/lm_labs_modules.dart';
import 'package:lm_labs_modules_core/src/features/module/application/init_modules.dart';
import 'package:lm_labs_utils/main.dart';

/// A specialized app widget that manages feature modules lifecycle (init/dispose)
/// and wraps the main app with module overrides and initialization logic.
class LmLabsModuleApp extends ConsumerWidget {
  /// The list of feature modules to manage.
  final List<LmLabsModule> modules;

  /// The main app builder (like in LLApp). May be null for router variant.
  final WidgetBuilder? appBuilder;

  /// The router provider for MaterialApp.router variant.
  final ProviderBase<RouterConfig<Object>>? routerProvider;

  /// Supported locales for localization.
  final Iterable<Locale> supportedLocales;

  /// Delegates for localization.
  final Iterable<LocalizationsDelegate<dynamic>> localizationsDelegates;

  /// Optional error, loading, and retry handlers (for custom variant).
  final void Function(WidgetRef, ProviderListenable<AsyncValue<void>>)? onRetry;
  final Widget Function(BuildContext, ThemeData?)? loadingBuilder;
  final Widget Function(
    BuildContext context,
    Object error,
    StackTrace? stackTrace,
    VoidCallback onRetry,
    ThemeData? theme,
  )?
  errorBuilder;
  final ThemeData? theme;

  /// Default constructor (classic app)
  const LmLabsModuleApp({
    required this.appBuilder,
    required this.modules,
    this.supportedLocales = const [],
    this.localizationsDelegates = const [],
    this.theme,
    super.key,
  }) : routerProvider = null,
       onRetry = null,
       loadingBuilder = null,
       errorBuilder = null;

  /// Custom constructor (for custom error/loading/retry handling)
  const LmLabsModuleApp.custom({
    required this.appBuilder,
    required this.modules,
    this.supportedLocales = const [],
    this.localizationsDelegates = const [],
    this.onRetry,
    this.loadingBuilder,
    this.errorBuilder,
    this.theme,
    super.key,
  }) : routerProvider = null;

  /// Router constructor (for MaterialApp.router)
  const LmLabsModuleApp.router({
    required this.modules,
    required this.routerProvider,
    this.supportedLocales = const [],
    this.localizationsDelegates = const [],
    this.theme,
    super.key,
  }) : appBuilder = null,
       onRetry = null,
       loadingBuilder = null,
       errorBuilder = null;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Compose the correct LLApp variant
    final Widget child;
    if (routerProvider != null) {
      child = LLApp.router(
        initAppProvider: initModulesProvider(modules: modules),
        onInitAppRetry: () {
          ref.invalidate(initModulesProvider(modules: modules));
        },
        routerProvider: routerProvider!,
        supportedLocales: supportedLocales,
        localizationsDelegates: localizationsDelegates,
        key: key,
        theme: theme,
      );
    } else if (onRetry != null ||
        loadingBuilder != null ||
        errorBuilder != null) {
      final faa = initModulesProvider(modules: modules);

      ref.invalidate(faa);
      child = LLApp.custom(
        appBuilder: appBuilder!,
        initAppProvider: initModulesProvider(modules: modules),
        supportedLocales: supportedLocales,
        localizationsDelegates: localizationsDelegates,
        onInitAppRetry: () {
          ref.invalidate(initModulesProvider(modules: modules));
        },
        loadingBuilder: loadingBuilder ?? LLApp.defaultLoadingBuilder,
        errorBuilder: errorBuilder ?? LLApp.defaultErrorBuilder,
        key: key,
        theme: theme,
      );
    } else {
      child = LLApp(
        appBuilder: appBuilder!,
        initAppProvider: initModulesProvider(modules: modules),
        onInitAppRetry: () {
          ref.invalidate(initModulesProvider(modules: modules));
        },
        supportedLocales: supportedLocales,
        localizationsDelegates: localizationsDelegates,
        key: key,
        theme: theme,
      );
    }

    return child;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(IterableProperty<LmLabsModule>('modules', modules))
      ..add(ObjectFlagProperty<WidgetBuilder>.has('appBuilder', appBuilder))
      ..add(IterableProperty<Locale>('supportedLocales', supportedLocales))
      ..add(
        IterableProperty<LocalizationsDelegate>(
          'localizationsDelegates',
          localizationsDelegates,
        ),
      )
      ..add(
        ObjectFlagProperty<ProviderBase<RouterConfig<Object>>>.has(
          'routerProvider',
          routerProvider,
        ),
      )
      ..add(
        ObjectFlagProperty<void Function(WidgetRef, FutureProvider<void>)>.has(
          'onRetry',
          onRetry,
        ),
      )
      ..add(
        ObjectFlagProperty<
          Widget Function(BuildContext p1, ThemeData? p2)?
        >.has('loadingBuilder', loadingBuilder),
      )
      ..add(
        ObjectFlagProperty<
          Widget Function(
            BuildContext context,
            Object error,
            StackTrace? stackTrace,
            VoidCallback onRetry,
            ThemeData? theme,
          )?
        >.has('errorBuilder', errorBuilder),
      )
      ..add(DiagnosticsProperty<ThemeData?>('theme', theme));
  }
}
