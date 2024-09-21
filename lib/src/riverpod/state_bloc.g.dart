// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state_bloc.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$listenStateHash() => r'61264356cff63aabe84da52da4d29d877f48bf17';

/// See also [listenState].
@ProviderFor(listenState)
final listenStateProvider =
    AutoDisposeStreamProvider<Subscription$ListenState$roomState>.internal(
  listenState,
  name: r'listenStateProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$listenStateHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef ListenStateRef
    = AutoDisposeStreamProviderRef<Subscription$ListenState$roomState>;
String _$roomStateBlocHash() => r'd23778aae81f6b8516196c30df124f4785bd9611';

/// See also [RoomStateBloc].
@ProviderFor(RoomStateBloc)
final roomStateBlocProvider =
    AutoDisposeNotifierProvider<RoomStateBloc, RoomState>.internal(
  RoomStateBloc.new,
  name: r'roomStateBlocProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$roomStateBlocHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$RoomStateBloc = AutoDisposeNotifier<RoomState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
