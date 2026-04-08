// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target

part of 'list_view_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$ListViewState<T> {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function() empty,
    required TResult Function(List<T> items) ready,
    required TResult Function(String error, Object? object) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? empty,
    TResult Function(List<T> items)? ready,
    TResult Function(String error, Object? object)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? empty,
    TResult Function(List<T> items)? ready,
    TResult Function(String error, Object? object)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ListLoading<T> value) loading,
    required TResult Function(Empty<T> value) empty,
    required TResult Function(ListReady<T> value) ready,
    required TResult Function(ListError<T> value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult Function(ListLoading<T> value)? loading,
    TResult Function(Empty<T> value)? empty,
    TResult Function(ListReady<T> value)? ready,
    TResult Function(ListError<T> value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ListLoading<T> value)? loading,
    TResult Function(Empty<T> value)? empty,
    TResult Function(ListReady<T> value)? ready,
    TResult Function(ListError<T> value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListViewStateCopyWith<T, $Res> {
  factory $ListViewStateCopyWith(
          ListViewState<T> value, $Res Function(ListViewState<T>) then) =
      _$ListViewStateCopyWithImpl<T, $Res>;
}

/// @nodoc
class _$ListViewStateCopyWithImpl<T, $Res>
    implements $ListViewStateCopyWith<T, $Res> {
  _$ListViewStateCopyWithImpl(this._value, this._then);

  final ListViewState<T> _value;
  // ignore: unused_field
  final $Res Function(ListViewState<T>) _then;
}

/// @nodoc
abstract class _$$ListLoadingCopyWith<T, $Res> {
  factory _$$ListLoadingCopyWith(
          _$ListLoading<T> value, $Res Function(_$ListLoading<T>) then) =
      __$$ListLoadingCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$ListLoadingCopyWithImpl<T, $Res>
    extends _$ListViewStateCopyWithImpl<T, $Res>
    implements _$$ListLoadingCopyWith<T, $Res> {
  __$$ListLoadingCopyWithImpl(
      _$ListLoading<T> _value, $Res Function(_$ListLoading<T>) _then)
      : super(_value, (v) => _then(v as _$ListLoading<T>));

  @override
  _$ListLoading<T> get _value => super._value as _$ListLoading<T>;
}

/// @nodoc

class _$ListLoading<T> implements ListLoading<T> {
  const _$ListLoading();

  @override
  String toString() {
    return 'ListViewState<$T>.loading()';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ListLoading<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function() empty,
    required TResult Function(List<T> items) ready,
    required TResult Function(String error, Object? object) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? empty,
    TResult Function(List<T> items)? ready,
    TResult Function(String error, Object? object)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? empty,
    TResult Function(List<T> items)? ready,
    TResult Function(String error, Object? object)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ListLoading<T> value) loading,
    required TResult Function(Empty<T> value) empty,
    required TResult Function(ListReady<T> value) ready,
    required TResult Function(ListError<T> value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult Function(ListLoading<T> value)? loading,
    TResult Function(Empty<T> value)? empty,
    TResult Function(ListReady<T> value)? ready,
    TResult Function(ListError<T> value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ListLoading<T> value)? loading,
    TResult Function(Empty<T> value)? empty,
    TResult Function(ListReady<T> value)? ready,
    TResult Function(ListError<T> value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class ListLoading<T> implements ListViewState<T> {
  const factory ListLoading() = _$ListLoading<T>;
}

/// @nodoc
abstract class _$$EmptyCopyWith<T, $Res> {
  factory _$$EmptyCopyWith(_$Empty<T> value, $Res Function(_$Empty<T>) then) =
      __$$EmptyCopyWithImpl<T, $Res>;
}

/// @nodoc
class __$$EmptyCopyWithImpl<T, $Res>
    extends _$ListViewStateCopyWithImpl<T, $Res>
    implements _$$EmptyCopyWith<T, $Res> {
  __$$EmptyCopyWithImpl(_$Empty<T> _value, $Res Function(_$Empty<T>) _then)
      : super(_value, (v) => _then(v as _$Empty<T>));

  @override
  _$Empty<T> get _value => super._value as _$Empty<T>;
}

/// @nodoc

class _$Empty<T> implements Empty<T> {
  const _$Empty();

  @override
  String toString() {
    return 'ListViewState<$T>.empty()';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$Empty<T>);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function() empty,
    required TResult Function(List<T> items) ready,
    required TResult Function(String error, Object? object) error,
  }) {
    return empty();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? empty,
    TResult Function(List<T> items)? ready,
    TResult Function(String error, Object? object)? error,
  }) {
    return empty?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? empty,
    TResult Function(List<T> items)? ready,
    TResult Function(String error, Object? object)? error,
    required TResult orElse(),
  }) {
    if (empty != null) {
      return empty();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ListLoading<T> value) loading,
    required TResult Function(Empty<T> value) empty,
    required TResult Function(ListReady<T> value) ready,
    required TResult Function(ListError<T> value) error,
  }) {
    return empty(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult Function(ListLoading<T> value)? loading,
    TResult Function(Empty<T> value)? empty,
    TResult Function(ListReady<T> value)? ready,
    TResult Function(ListError<T> value)? error,
  }) {
    return empty?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ListLoading<T> value)? loading,
    TResult Function(Empty<T> value)? empty,
    TResult Function(ListReady<T> value)? ready,
    TResult Function(ListError<T> value)? error,
    required TResult orElse(),
  }) {
    if (empty != null) {
      return empty(this);
    }
    return orElse();
  }
}

abstract class Empty<T> implements ListViewState<T> {
  const factory Empty() = _$Empty<T>;
}

/// @nodoc
abstract class _$$ListReadyCopyWith<T, $Res> {
  factory _$$ListReadyCopyWith(
          _$ListReady<T> value, $Res Function(_$ListReady<T>) then) =
      __$$ListReadyCopyWithImpl<T, $Res>;
  $Res call({List<T> items});
}

/// @nodoc
class __$$ListReadyCopyWithImpl<T, $Res>
    extends _$ListViewStateCopyWithImpl<T, $Res>
    implements _$$ListReadyCopyWith<T, $Res> {
  __$$ListReadyCopyWithImpl(
      _$ListReady<T> _value, $Res Function(_$ListReady<T>) _then)
      : super(_value, (v) => _then(v as _$ListReady<T>));

  @override
  _$ListReady<T> get _value => super._value as _$ListReady<T>;

  @override
  $Res call({
    Object? items = freezed,
  }) {
    return _then(_$ListReady<T>(
      items == freezed
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<T>,
    ));
  }
}

/// @nodoc

class _$ListReady<T> implements ListReady<T> {
  const _$ListReady(final List<T> items) : _items = items;

  final List<T> _items;
  @override
  List<T> get items {
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'ListViewState<$T>.ready(items: $items)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListReady<T> &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_items));

  @JsonKey(ignore: true)
  @override
  _$$ListReadyCopyWith<T, _$ListReady<T>> get copyWith =>
      __$$ListReadyCopyWithImpl<T, _$ListReady<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function() empty,
    required TResult Function(List<T> items) ready,
    required TResult Function(String error, Object? object) error,
  }) {
    return ready(items);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? empty,
    TResult Function(List<T> items)? ready,
    TResult Function(String error, Object? object)? error,
  }) {
    return ready?.call(items);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? empty,
    TResult Function(List<T> items)? ready,
    TResult Function(String error, Object? object)? error,
    required TResult orElse(),
  }) {
    if (ready != null) {
      return ready(items);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ListLoading<T> value) loading,
    required TResult Function(Empty<T> value) empty,
    required TResult Function(ListReady<T> value) ready,
    required TResult Function(ListError<T> value) error,
  }) {
    return ready(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult Function(ListLoading<T> value)? loading,
    TResult Function(Empty<T> value)? empty,
    TResult Function(ListReady<T> value)? ready,
    TResult Function(ListError<T> value)? error,
  }) {
    return ready?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ListLoading<T> value)? loading,
    TResult Function(Empty<T> value)? empty,
    TResult Function(ListReady<T> value)? ready,
    TResult Function(ListError<T> value)? error,
    required TResult orElse(),
  }) {
    if (ready != null) {
      return ready(this);
    }
    return orElse();
  }
}

abstract class ListReady<T> implements ListViewState<T> {
  const factory ListReady(final List<T> items) = _$ListReady<T>;

  List<T> get items;
  @JsonKey(ignore: true)
  _$$ListReadyCopyWith<T, _$ListReady<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ListErrorCopyWith<T, $Res> {
  factory _$$ListErrorCopyWith(
          _$ListError<T> value, $Res Function(_$ListError<T>) then) =
      __$$ListErrorCopyWithImpl<T, $Res>;
  $Res call({String error, Object? object});
}

/// @nodoc
class __$$ListErrorCopyWithImpl<T, $Res>
    extends _$ListViewStateCopyWithImpl<T, $Res>
    implements _$$ListErrorCopyWith<T, $Res> {
  __$$ListErrorCopyWithImpl(
      _$ListError<T> _value, $Res Function(_$ListError<T>) _then)
      : super(_value, (v) => _then(v as _$ListError<T>));

  @override
  _$ListError<T> get _value => super._value as _$ListError<T>;

  @override
  $Res call({
    Object? error = freezed,
    Object? object = freezed,
  }) {
    return _then(_$ListError<T>(
      error: error == freezed
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String,
      object: object == freezed ? _value.object : object,
    ));
  }
}

/// @nodoc

class _$ListError<T> implements ListError<T> {
  const _$ListError({required this.error, this.object});

  @override
  final String error;
  @override
  final Object? object;

  @override
  String toString() {
    return 'ListViewState<$T>.error(error: $error, object: $object)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListError<T> &&
            const DeepCollectionEquality().equals(other.error, error) &&
            const DeepCollectionEquality().equals(other.object, object));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(error),
      const DeepCollectionEquality().hash(object));

  @JsonKey(ignore: true)
  @override
  _$$ListErrorCopyWith<T, _$ListError<T>> get copyWith =>
      __$$ListErrorCopyWithImpl<T, _$ListError<T>>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loading,
    required TResult Function() empty,
    required TResult Function(List<T> items) ready,
    required TResult Function(String error, Object? object) error,
  }) {
    return error(this.error, object);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? empty,
    TResult Function(List<T> items)? ready,
    TResult Function(String error, Object? object)? error,
  }) {
    return error?.call(this.error, object);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loading,
    TResult Function()? empty,
    TResult Function(List<T> items)? ready,
    TResult Function(String error, Object? object)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this.error, object);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ListLoading<T> value) loading,
    required TResult Function(Empty<T> value) empty,
    required TResult Function(ListReady<T> value) ready,
    required TResult Function(ListError<T> value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult Function(ListLoading<T> value)? loading,
    TResult Function(Empty<T> value)? empty,
    TResult Function(ListReady<T> value)? ready,
    TResult Function(ListError<T> value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ListLoading<T> value)? loading,
    TResult Function(Empty<T> value)? empty,
    TResult Function(ListReady<T> value)? ready,
    TResult Function(ListError<T> value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class ListError<T> implements ListViewState<T> {
  const factory ListError({required final String error, final Object? object}) =
      _$ListError<T>;

  String get error;
  Object? get object;
  @JsonKey(ignore: true)
  _$$ListErrorCopyWith<T, _$ListError<T>> get copyWith =>
      throw _privateConstructorUsedError;
}
