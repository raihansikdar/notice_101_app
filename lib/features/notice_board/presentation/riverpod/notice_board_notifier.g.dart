// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_board_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(noticeBoardDio)
final noticeBoardDioProvider = NoticeBoardDioProvider._();

final class NoticeBoardDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  NoticeBoardDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeBoardDioProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeBoardDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return noticeBoardDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$noticeBoardDioHash() => r'74ea369a28797b1f1590e189dffd575d865f8781';

@ProviderFor(noticeBoardRemoteDataSource)
final noticeBoardRemoteDataSourceProvider =
    NoticeBoardRemoteDataSourceProvider._();

final class NoticeBoardRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          NoticeBoardRemoteDataSource,
          NoticeBoardRemoteDataSource,
          NoticeBoardRemoteDataSource
        >
    with $Provider<NoticeBoardRemoteDataSource> {
  NoticeBoardRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeBoardRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeBoardRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<NoticeBoardRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticeBoardRemoteDataSource create(Ref ref) {
    return noticeBoardRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeBoardRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeBoardRemoteDataSource>(value),
    );
  }
}

String _$noticeBoardRemoteDataSourceHash() =>
    r'3671efe1aaa14a0ed3229fbe743a75b4cfed8237';

@ProviderFor(noticeBoardLocalDataSource)
final noticeBoardLocalDataSourceProvider =
    NoticeBoardLocalDataSourceProvider._();

final class NoticeBoardLocalDataSourceProvider
    extends
        $FunctionalProvider<
          NoticeBoardLocalDataSource,
          NoticeBoardLocalDataSource,
          NoticeBoardLocalDataSource
        >
    with $Provider<NoticeBoardLocalDataSource> {
  NoticeBoardLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeBoardLocalDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeBoardLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<NoticeBoardLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticeBoardLocalDataSource create(Ref ref) {
    return noticeBoardLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeBoardLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeBoardLocalDataSource>(value),
    );
  }
}

String _$noticeBoardLocalDataSourceHash() =>
    r'bb3f8bcefe6525f7572575855efed47cd0c34fd4';

@ProviderFor(noticeBoardRepository)
final noticeBoardRepositoryProvider = NoticeBoardRepositoryProvider._();

final class NoticeBoardRepositoryProvider
    extends
        $FunctionalProvider<
          NoticeBoardRepository,
          NoticeBoardRepository,
          NoticeBoardRepository
        >
    with $Provider<NoticeBoardRepository> {
  NoticeBoardRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeBoardRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeBoardRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticeBoardRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticeBoardRepository create(Ref ref) {
    return noticeBoardRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeBoardRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeBoardRepository>(value),
    );
  }
}

String _$noticeBoardRepositoryHash() =>
    r'7b699162486c029013e6314444e34750154b28a5';

@ProviderFor(noticeBoardUseCase)
final noticeBoardUseCaseProvider = NoticeBoardUseCaseProvider._();

final class NoticeBoardUseCaseProvider
    extends
        $FunctionalProvider<
          NoticeBoardUseCase,
          NoticeBoardUseCase,
          NoticeBoardUseCase
        >
    with $Provider<NoticeBoardUseCase> {
  NoticeBoardUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeBoardUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeBoardUseCaseHash();

  @$internal
  @override
  $ProviderElement<NoticeBoardUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticeBoardUseCase create(Ref ref) {
    return noticeBoardUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeBoardUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeBoardUseCase>(value),
    );
  }
}

String _$noticeBoardUseCaseHash() =>
    r'0f0ea20cbd5bc1a9df26e332b4e58c0cf1c95f0d';

@ProviderFor(NoticeBoardNotifier)
final noticeBoardProvider = NoticeBoardNotifierProvider._();

final class NoticeBoardNotifierProvider
    extends
        $AsyncNotifierProvider<NoticeBoardNotifier, List<NoticeBoardEntity>> {
  NoticeBoardNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeBoardProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeBoardNotifierHash();

  @$internal
  @override
  NoticeBoardNotifier create() => NoticeBoardNotifier();
}

String _$noticeBoardNotifierHash() =>
    r'1e60adb32c7d100f8df0ca3f91f127fec436ee36';

abstract class _$NoticeBoardNotifier
    extends $AsyncNotifier<List<NoticeBoardEntity>> {
  FutureOr<List<NoticeBoardEntity>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<NoticeBoardEntity>>,
              List<NoticeBoardEntity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<NoticeBoardEntity>>,
                List<NoticeBoardEntity>
              >,
              AsyncValue<List<NoticeBoardEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
