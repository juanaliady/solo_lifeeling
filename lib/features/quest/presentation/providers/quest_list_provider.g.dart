// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quest_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$questDetailHash() => r'188461a8dfb84b5c657554a9b84bbdf3cc58f819';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [questDetail].
@ProviderFor(questDetail)
const questDetailProvider = QuestDetailFamily();

/// See also [questDetail].
class QuestDetailFamily extends Family<AsyncValue<Quest?>> {
  /// See also [questDetail].
  const QuestDetailFamily();

  /// See also [questDetail].
  QuestDetailProvider call(int id) {
    return QuestDetailProvider(id);
  }

  @override
  QuestDetailProvider getProviderOverride(
    covariant QuestDetailProvider provider,
  ) {
    return call(provider.id);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'questDetailProvider';
}

/// See also [questDetail].
class QuestDetailProvider extends AutoDisposeFutureProvider<Quest?> {
  /// See also [questDetail].
  QuestDetailProvider(int id)
    : this._internal(
        (ref) => questDetail(ref as QuestDetailRef, id),
        from: questDetailProvider,
        name: r'questDetailProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$questDetailHash,
        dependencies: QuestDetailFamily._dependencies,
        allTransitiveDependencies: QuestDetailFamily._allTransitiveDependencies,
        id: id,
      );

  QuestDetailProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final int id;

  @override
  Override overrideWith(
    FutureOr<Quest?> Function(QuestDetailRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: QuestDetailProvider._internal(
        (ref) => create(ref as QuestDetailRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Quest?> createElement() {
    return _QuestDetailProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is QuestDetailProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin QuestDetailRef on AutoDisposeFutureProviderRef<Quest?> {
  /// The parameter `id` of this provider.
  int get id;
}

class _QuestDetailProviderElement
    extends AutoDisposeFutureProviderElement<Quest?>
    with QuestDetailRef {
  _QuestDetailProviderElement(super.provider);

  @override
  int get id => (origin as QuestDetailProvider).id;
}

String _$questListHash() => r'53248928c950d95f6e5e2996d901ebc60d1b4b8f';

/// See also [QuestList].
@ProviderFor(QuestList)
final questListProvider =
    AutoDisposeAsyncNotifierProvider<QuestList, List<Quest>>.internal(
      QuestList.new,
      name: r'questListProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$questListHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$QuestList = AutoDisposeAsyncNotifier<List<Quest>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
