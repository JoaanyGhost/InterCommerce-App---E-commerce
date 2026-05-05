// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'failures.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$Failure {
  String get message => throw _privateConstructorUsedError;
  String? get code => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) cache,
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) badRequest,
    required TResult Function(String message, String? code) parse,
    required TResult Function(String message, String? code) unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? cache,
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? badRequest,
    TResult? Function(String message, String? code)? parse,
    TResult? Function(String message, String? code)? unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? cache,
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? badRequest,
    TResult Function(String message, String? code)? parse,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ServerFailure value) server,
    required TResult Function(CacheFailure value) cache,
    required TResult Function(NetworkFailure value) network,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(BadRequestFailure value) badRequest,
    required TResult Function(ParseFailure value) parse,
    required TResult Function(UnknownFailure value) unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ServerFailure value)? server,
    TResult? Function(CacheFailure value)? cache,
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(BadRequestFailure value)? badRequest,
    TResult? Function(ParseFailure value)? parse,
    TResult? Function(UnknownFailure value)? unknown,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ServerFailure value)? server,
    TResult Function(CacheFailure value)? cache,
    TResult Function(NetworkFailure value)? network,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(BadRequestFailure value)? badRequest,
    TResult Function(ParseFailure value)? parse,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FailureCopyWith<Failure> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FailureCopyWith<$Res> {
  factory $FailureCopyWith(Failure value, $Res Function(Failure) then) =
      _$FailureCopyWithImpl<$Res, Failure>;
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class _$FailureCopyWithImpl<$Res, $Val extends Failure>
    implements $FailureCopyWith<$Res> {
  _$FailureCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null, Object? code = freezed}) {
    return _then(
      _value.copyWith(
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            code: freezed == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ServerFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$ServerFailureImplCopyWith(
    _$ServerFailureImpl value,
    $Res Function(_$ServerFailureImpl) then,
  ) = __$$ServerFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$ServerFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$ServerFailureImpl>
    implements _$$ServerFailureImplCopyWith<$Res> {
  __$$ServerFailureImplCopyWithImpl(
    _$ServerFailureImpl _value,
    $Res Function(_$ServerFailureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null, Object? code = freezed}) {
    return _then(
      _$ServerFailureImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$ServerFailureImpl implements ServerFailure {
  const _$ServerFailureImpl({this.message = 'Error del servidor', this.code});

  @override
  @JsonKey()
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.server(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServerFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServerFailureImplCopyWith<_$ServerFailureImpl> get copyWith =>
      __$$ServerFailureImplCopyWithImpl<_$ServerFailureImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) cache,
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) badRequest,
    required TResult Function(String message, String? code) parse,
    required TResult Function(String message, String? code) unknown,
  }) {
    return server(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? cache,
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? badRequest,
    TResult? Function(String message, String? code)? parse,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return server?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? cache,
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? badRequest,
    TResult Function(String message, String? code)? parse,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (server != null) {
      return server(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ServerFailure value) server,
    required TResult Function(CacheFailure value) cache,
    required TResult Function(NetworkFailure value) network,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(BadRequestFailure value) badRequest,
    required TResult Function(ParseFailure value) parse,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return server(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ServerFailure value)? server,
    TResult? Function(CacheFailure value)? cache,
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(BadRequestFailure value)? badRequest,
    TResult? Function(ParseFailure value)? parse,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return server?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ServerFailure value)? server,
    TResult Function(CacheFailure value)? cache,
    TResult Function(NetworkFailure value)? network,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(BadRequestFailure value)? badRequest,
    TResult Function(ParseFailure value)? parse,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (server != null) {
      return server(this);
    }
    return orElse();
  }
}

abstract class ServerFailure implements Failure {
  const factory ServerFailure({final String message, final String? code}) =
      _$ServerFailureImpl;

  @override
  String get message;
  @override
  String? get code;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServerFailureImplCopyWith<_$ServerFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CacheFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$CacheFailureImplCopyWith(
    _$CacheFailureImpl value,
    $Res Function(_$CacheFailureImpl) then,
  ) = __$$CacheFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$CacheFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$CacheFailureImpl>
    implements _$$CacheFailureImplCopyWith<$Res> {
  __$$CacheFailureImplCopyWithImpl(
    _$CacheFailureImpl _value,
    $Res Function(_$CacheFailureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null, Object? code = freezed}) {
    return _then(
      _$CacheFailureImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$CacheFailureImpl implements CacheFailure {
  const _$CacheFailureImpl({this.message = 'Error de caché', this.code});

  @override
  @JsonKey()
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.cache(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CacheFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CacheFailureImplCopyWith<_$CacheFailureImpl> get copyWith =>
      __$$CacheFailureImplCopyWithImpl<_$CacheFailureImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) cache,
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) badRequest,
    required TResult Function(String message, String? code) parse,
    required TResult Function(String message, String? code) unknown,
  }) {
    return cache(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? cache,
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? badRequest,
    TResult? Function(String message, String? code)? parse,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return cache?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? cache,
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? badRequest,
    TResult Function(String message, String? code)? parse,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (cache != null) {
      return cache(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ServerFailure value) server,
    required TResult Function(CacheFailure value) cache,
    required TResult Function(NetworkFailure value) network,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(BadRequestFailure value) badRequest,
    required TResult Function(ParseFailure value) parse,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return cache(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ServerFailure value)? server,
    TResult? Function(CacheFailure value)? cache,
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(BadRequestFailure value)? badRequest,
    TResult? Function(ParseFailure value)? parse,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return cache?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ServerFailure value)? server,
    TResult Function(CacheFailure value)? cache,
    TResult Function(NetworkFailure value)? network,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(BadRequestFailure value)? badRequest,
    TResult Function(ParseFailure value)? parse,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (cache != null) {
      return cache(this);
    }
    return orElse();
  }
}

abstract class CacheFailure implements Failure {
  const factory CacheFailure({final String message, final String? code}) =
      _$CacheFailureImpl;

  @override
  String get message;
  @override
  String? get code;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CacheFailureImplCopyWith<_$CacheFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$NetworkFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$NetworkFailureImplCopyWith(
    _$NetworkFailureImpl value,
    $Res Function(_$NetworkFailureImpl) then,
  ) = __$$NetworkFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$NetworkFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$NetworkFailureImpl>
    implements _$$NetworkFailureImplCopyWith<$Res> {
  __$$NetworkFailureImplCopyWithImpl(
    _$NetworkFailureImpl _value,
    $Res Function(_$NetworkFailureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null, Object? code = freezed}) {
    return _then(
      _$NetworkFailureImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$NetworkFailureImpl implements NetworkFailure {
  const _$NetworkFailureImpl({
    this.message = 'No hay conexión a internet',
    this.code,
  });

  @override
  @JsonKey()
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.network(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NetworkFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NetworkFailureImplCopyWith<_$NetworkFailureImpl> get copyWith =>
      __$$NetworkFailureImplCopyWithImpl<_$NetworkFailureImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) cache,
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) badRequest,
    required TResult Function(String message, String? code) parse,
    required TResult Function(String message, String? code) unknown,
  }) {
    return network(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? cache,
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? badRequest,
    TResult? Function(String message, String? code)? parse,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return network?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? cache,
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? badRequest,
    TResult Function(String message, String? code)? parse,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (network != null) {
      return network(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ServerFailure value) server,
    required TResult Function(CacheFailure value) cache,
    required TResult Function(NetworkFailure value) network,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(BadRequestFailure value) badRequest,
    required TResult Function(ParseFailure value) parse,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return network(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ServerFailure value)? server,
    TResult? Function(CacheFailure value)? cache,
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(BadRequestFailure value)? badRequest,
    TResult? Function(ParseFailure value)? parse,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return network?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ServerFailure value)? server,
    TResult Function(CacheFailure value)? cache,
    TResult Function(NetworkFailure value)? network,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(BadRequestFailure value)? badRequest,
    TResult Function(ParseFailure value)? parse,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (network != null) {
      return network(this);
    }
    return orElse();
  }
}

abstract class NetworkFailure implements Failure {
  const factory NetworkFailure({final String message, final String? code}) =
      _$NetworkFailureImpl;

  @override
  String get message;
  @override
  String? get code;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NetworkFailureImplCopyWith<_$NetworkFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TimeoutFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$TimeoutFailureImplCopyWith(
    _$TimeoutFailureImpl value,
    $Res Function(_$TimeoutFailureImpl) then,
  ) = __$$TimeoutFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$TimeoutFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$TimeoutFailureImpl>
    implements _$$TimeoutFailureImplCopyWith<$Res> {
  __$$TimeoutFailureImplCopyWithImpl(
    _$TimeoutFailureImpl _value,
    $Res Function(_$TimeoutFailureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null, Object? code = freezed}) {
    return _then(
      _$TimeoutFailureImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$TimeoutFailureImpl implements TimeoutFailure {
  const _$TimeoutFailureImpl({
    this.message = 'La solicitud tardó demasiado tiempo',
    this.code,
  });

  @override
  @JsonKey()
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.timeout(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimeoutFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TimeoutFailureImplCopyWith<_$TimeoutFailureImpl> get copyWith =>
      __$$TimeoutFailureImplCopyWithImpl<_$TimeoutFailureImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) cache,
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) badRequest,
    required TResult Function(String message, String? code) parse,
    required TResult Function(String message, String? code) unknown,
  }) {
    return timeout(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? cache,
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? badRequest,
    TResult? Function(String message, String? code)? parse,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return timeout?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? cache,
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? badRequest,
    TResult Function(String message, String? code)? parse,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (timeout != null) {
      return timeout(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ServerFailure value) server,
    required TResult Function(CacheFailure value) cache,
    required TResult Function(NetworkFailure value) network,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(BadRequestFailure value) badRequest,
    required TResult Function(ParseFailure value) parse,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return timeout(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ServerFailure value)? server,
    TResult? Function(CacheFailure value)? cache,
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(BadRequestFailure value)? badRequest,
    TResult? Function(ParseFailure value)? parse,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return timeout?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ServerFailure value)? server,
    TResult Function(CacheFailure value)? cache,
    TResult Function(NetworkFailure value)? network,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(BadRequestFailure value)? badRequest,
    TResult Function(ParseFailure value)? parse,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (timeout != null) {
      return timeout(this);
    }
    return orElse();
  }
}

abstract class TimeoutFailure implements Failure {
  const factory TimeoutFailure({final String message, final String? code}) =
      _$TimeoutFailureImpl;

  @override
  String get message;
  @override
  String? get code;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TimeoutFailureImplCopyWith<_$TimeoutFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$NotFoundFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$NotFoundFailureImplCopyWith(
    _$NotFoundFailureImpl value,
    $Res Function(_$NotFoundFailureImpl) then,
  ) = __$$NotFoundFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$NotFoundFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$NotFoundFailureImpl>
    implements _$$NotFoundFailureImplCopyWith<$Res> {
  __$$NotFoundFailureImplCopyWithImpl(
    _$NotFoundFailureImpl _value,
    $Res Function(_$NotFoundFailureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null, Object? code = freezed}) {
    return _then(
      _$NotFoundFailureImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$NotFoundFailureImpl implements NotFoundFailure {
  const _$NotFoundFailureImpl({
    this.message = 'Recurso no encontrado',
    this.code,
  });

  @override
  @JsonKey()
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.notFound(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotFoundFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotFoundFailureImplCopyWith<_$NotFoundFailureImpl> get copyWith =>
      __$$NotFoundFailureImplCopyWithImpl<_$NotFoundFailureImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) cache,
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) badRequest,
    required TResult Function(String message, String? code) parse,
    required TResult Function(String message, String? code) unknown,
  }) {
    return notFound(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? cache,
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? badRequest,
    TResult? Function(String message, String? code)? parse,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return notFound?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? cache,
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? badRequest,
    TResult Function(String message, String? code)? parse,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (notFound != null) {
      return notFound(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ServerFailure value) server,
    required TResult Function(CacheFailure value) cache,
    required TResult Function(NetworkFailure value) network,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(BadRequestFailure value) badRequest,
    required TResult Function(ParseFailure value) parse,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return notFound(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ServerFailure value)? server,
    TResult? Function(CacheFailure value)? cache,
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(BadRequestFailure value)? badRequest,
    TResult? Function(ParseFailure value)? parse,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return notFound?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ServerFailure value)? server,
    TResult Function(CacheFailure value)? cache,
    TResult Function(NetworkFailure value)? network,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(BadRequestFailure value)? badRequest,
    TResult Function(ParseFailure value)? parse,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (notFound != null) {
      return notFound(this);
    }
    return orElse();
  }
}

abstract class NotFoundFailure implements Failure {
  const factory NotFoundFailure({final String message, final String? code}) =
      _$NotFoundFailureImpl;

  @override
  String get message;
  @override
  String? get code;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotFoundFailureImplCopyWith<_$NotFoundFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnauthorizedFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$UnauthorizedFailureImplCopyWith(
    _$UnauthorizedFailureImpl value,
    $Res Function(_$UnauthorizedFailureImpl) then,
  ) = __$$UnauthorizedFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$UnauthorizedFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$UnauthorizedFailureImpl>
    implements _$$UnauthorizedFailureImplCopyWith<$Res> {
  __$$UnauthorizedFailureImplCopyWithImpl(
    _$UnauthorizedFailureImpl _value,
    $Res Function(_$UnauthorizedFailureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null, Object? code = freezed}) {
    return _then(
      _$UnauthorizedFailureImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$UnauthorizedFailureImpl implements UnauthorizedFailure {
  const _$UnauthorizedFailureImpl({this.message = 'No autorizado', this.code});

  @override
  @JsonKey()
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.unauthorized(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnauthorizedFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnauthorizedFailureImplCopyWith<_$UnauthorizedFailureImpl> get copyWith =>
      __$$UnauthorizedFailureImplCopyWithImpl<_$UnauthorizedFailureImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) cache,
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) badRequest,
    required TResult Function(String message, String? code) parse,
    required TResult Function(String message, String? code) unknown,
  }) {
    return unauthorized(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? cache,
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? badRequest,
    TResult? Function(String message, String? code)? parse,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return unauthorized?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? cache,
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? badRequest,
    TResult Function(String message, String? code)? parse,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (unauthorized != null) {
      return unauthorized(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ServerFailure value) server,
    required TResult Function(CacheFailure value) cache,
    required TResult Function(NetworkFailure value) network,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(BadRequestFailure value) badRequest,
    required TResult Function(ParseFailure value) parse,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return unauthorized(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ServerFailure value)? server,
    TResult? Function(CacheFailure value)? cache,
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(BadRequestFailure value)? badRequest,
    TResult? Function(ParseFailure value)? parse,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return unauthorized?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ServerFailure value)? server,
    TResult Function(CacheFailure value)? cache,
    TResult Function(NetworkFailure value)? network,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(BadRequestFailure value)? badRequest,
    TResult Function(ParseFailure value)? parse,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (unauthorized != null) {
      return unauthorized(this);
    }
    return orElse();
  }
}

abstract class UnauthorizedFailure implements Failure {
  const factory UnauthorizedFailure({
    final String message,
    final String? code,
  }) = _$UnauthorizedFailureImpl;

  @override
  String get message;
  @override
  String? get code;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnauthorizedFailureImplCopyWith<_$UnauthorizedFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$BadRequestFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$BadRequestFailureImplCopyWith(
    _$BadRequestFailureImpl value,
    $Res Function(_$BadRequestFailureImpl) then,
  ) = __$$BadRequestFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$BadRequestFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$BadRequestFailureImpl>
    implements _$$BadRequestFailureImplCopyWith<$Res> {
  __$$BadRequestFailureImplCopyWithImpl(
    _$BadRequestFailureImpl _value,
    $Res Function(_$BadRequestFailureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null, Object? code = freezed}) {
    return _then(
      _$BadRequestFailureImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$BadRequestFailureImpl implements BadRequestFailure {
  const _$BadRequestFailureImpl({
    this.message = 'Solicitud incorrecta',
    this.code,
  });

  @override
  @JsonKey()
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.badRequest(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BadRequestFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BadRequestFailureImplCopyWith<_$BadRequestFailureImpl> get copyWith =>
      __$$BadRequestFailureImplCopyWithImpl<_$BadRequestFailureImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) cache,
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) badRequest,
    required TResult Function(String message, String? code) parse,
    required TResult Function(String message, String? code) unknown,
  }) {
    return badRequest(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? cache,
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? badRequest,
    TResult? Function(String message, String? code)? parse,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return badRequest?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? cache,
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? badRequest,
    TResult Function(String message, String? code)? parse,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (badRequest != null) {
      return badRequest(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ServerFailure value) server,
    required TResult Function(CacheFailure value) cache,
    required TResult Function(NetworkFailure value) network,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(BadRequestFailure value) badRequest,
    required TResult Function(ParseFailure value) parse,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return badRequest(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ServerFailure value)? server,
    TResult? Function(CacheFailure value)? cache,
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(BadRequestFailure value)? badRequest,
    TResult? Function(ParseFailure value)? parse,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return badRequest?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ServerFailure value)? server,
    TResult Function(CacheFailure value)? cache,
    TResult Function(NetworkFailure value)? network,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(BadRequestFailure value)? badRequest,
    TResult Function(ParseFailure value)? parse,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (badRequest != null) {
      return badRequest(this);
    }
    return orElse();
  }
}

abstract class BadRequestFailure implements Failure {
  const factory BadRequestFailure({final String message, final String? code}) =
      _$BadRequestFailureImpl;

  @override
  String get message;
  @override
  String? get code;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BadRequestFailureImplCopyWith<_$BadRequestFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ParseFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$ParseFailureImplCopyWith(
    _$ParseFailureImpl value,
    $Res Function(_$ParseFailureImpl) then,
  ) = __$$ParseFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$ParseFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$ParseFailureImpl>
    implements _$$ParseFailureImplCopyWith<$Res> {
  __$$ParseFailureImplCopyWithImpl(
    _$ParseFailureImpl _value,
    $Res Function(_$ParseFailureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null, Object? code = freezed}) {
    return _then(
      _$ParseFailureImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$ParseFailureImpl implements ParseFailure {
  const _$ParseFailureImpl({
    this.message = 'Error al procesar datos',
    this.code,
  });

  @override
  @JsonKey()
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.parse(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParseFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ParseFailureImplCopyWith<_$ParseFailureImpl> get copyWith =>
      __$$ParseFailureImplCopyWithImpl<_$ParseFailureImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) cache,
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) badRequest,
    required TResult Function(String message, String? code) parse,
    required TResult Function(String message, String? code) unknown,
  }) {
    return parse(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? cache,
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? badRequest,
    TResult? Function(String message, String? code)? parse,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return parse?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? cache,
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? badRequest,
    TResult Function(String message, String? code)? parse,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (parse != null) {
      return parse(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ServerFailure value) server,
    required TResult Function(CacheFailure value) cache,
    required TResult Function(NetworkFailure value) network,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(BadRequestFailure value) badRequest,
    required TResult Function(ParseFailure value) parse,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return parse(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ServerFailure value)? server,
    TResult? Function(CacheFailure value)? cache,
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(BadRequestFailure value)? badRequest,
    TResult? Function(ParseFailure value)? parse,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return parse?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ServerFailure value)? server,
    TResult Function(CacheFailure value)? cache,
    TResult Function(NetworkFailure value)? network,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(BadRequestFailure value)? badRequest,
    TResult Function(ParseFailure value)? parse,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (parse != null) {
      return parse(this);
    }
    return orElse();
  }
}

abstract class ParseFailure implements Failure {
  const factory ParseFailure({final String message, final String? code}) =
      _$ParseFailureImpl;

  @override
  String get message;
  @override
  String? get code;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ParseFailureImplCopyWith<_$ParseFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnknownFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$UnknownFailureImplCopyWith(
    _$UnknownFailureImpl value,
    $Res Function(_$UnknownFailureImpl) then,
  ) = __$$UnknownFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$UnknownFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$UnknownFailureImpl>
    implements _$$UnknownFailureImplCopyWith<$Res> {
  __$$UnknownFailureImplCopyWithImpl(
    _$UnknownFailureImpl _value,
    $Res Function(_$UnknownFailureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null, Object? code = freezed}) {
    return _then(
      _$UnknownFailureImpl(
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$UnknownFailureImpl implements UnknownFailure {
  const _$UnknownFailureImpl({
    this.message = 'Ocurrió un error inesperado',
    this.code,
  });

  @override
  @JsonKey()
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.unknown(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnknownFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnknownFailureImplCopyWith<_$UnknownFailureImpl> get copyWith =>
      __$$UnknownFailureImplCopyWithImpl<_$UnknownFailureImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) cache,
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) badRequest,
    required TResult Function(String message, String? code) parse,
    required TResult Function(String message, String? code) unknown,
  }) {
    return unknown(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? cache,
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? badRequest,
    TResult? Function(String message, String? code)? parse,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return unknown?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? cache,
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? badRequest,
    TResult Function(String message, String? code)? parse,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ServerFailure value) server,
    required TResult Function(CacheFailure value) cache,
    required TResult Function(NetworkFailure value) network,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(BadRequestFailure value) badRequest,
    required TResult Function(ParseFailure value) parse,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return unknown(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ServerFailure value)? server,
    TResult? Function(CacheFailure value)? cache,
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(BadRequestFailure value)? badRequest,
    TResult? Function(ParseFailure value)? parse,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return unknown?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ServerFailure value)? server,
    TResult Function(CacheFailure value)? cache,
    TResult Function(NetworkFailure value)? network,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(BadRequestFailure value)? badRequest,
    TResult Function(ParseFailure value)? parse,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(this);
    }
    return orElse();
  }
}

abstract class UnknownFailure implements Failure {
  const factory UnknownFailure({final String message, final String? code}) =
      _$UnknownFailureImpl;

  @override
  String get message;
  @override
  String? get code;

  /// Create a copy of Failure
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnknownFailureImplCopyWith<_$UnknownFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
