// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_result_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$SearchResultEntity {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LatLng location, String label) coordinate,
    required TResult Function(UcCuritibaModel uc, LatLng location) uc,
    required TResult Function(Map<String, dynamic> capacitor, LatLng location)
    capacitor,
    required TResult Function(ChaveModel chave, LatLng location) chave,
    required TResult Function(TransformadorModel transformador, LatLng location)
    transformador,
    required TResult Function(AlimentadorModel alimentador, LatLng location)
    alimentador,
    required TResult Function() notFound,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LatLng location, String label)? coordinate,
    TResult? Function(UcCuritibaModel uc, LatLng location)? uc,
    TResult? Function(Map<String, dynamic> capacitor, LatLng location)?
    capacitor,
    TResult? Function(ChaveModel chave, LatLng location)? chave,
    TResult? Function(TransformadorModel transformador, LatLng location)?
    transformador,
    TResult? Function(AlimentadorModel alimentador, LatLng location)?
    alimentador,
    TResult? Function()? notFound,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LatLng location, String label)? coordinate,
    TResult Function(UcCuritibaModel uc, LatLng location)? uc,
    TResult Function(Map<String, dynamic> capacitor, LatLng location)?
    capacitor,
    TResult Function(ChaveModel chave, LatLng location)? chave,
    TResult Function(TransformadorModel transformador, LatLng location)?
    transformador,
    TResult Function(AlimentadorModel alimentador, LatLng location)?
    alimentador,
    TResult Function()? notFound,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchResultCoordinate value) coordinate,
    required TResult Function(SearchResultUc value) uc,
    required TResult Function(SearchResultCapacitor value) capacitor,
    required TResult Function(SearchResultChave value) chave,
    required TResult Function(SearchResultTransformador value) transformador,
    required TResult Function(SearchResultAlimentador value) alimentador,
    required TResult Function(SearchResultNotFound value) notFound,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchResultCoordinate value)? coordinate,
    TResult? Function(SearchResultUc value)? uc,
    TResult? Function(SearchResultCapacitor value)? capacitor,
    TResult? Function(SearchResultChave value)? chave,
    TResult? Function(SearchResultTransformador value)? transformador,
    TResult? Function(SearchResultAlimentador value)? alimentador,
    TResult? Function(SearchResultNotFound value)? notFound,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchResultCoordinate value)? coordinate,
    TResult Function(SearchResultUc value)? uc,
    TResult Function(SearchResultCapacitor value)? capacitor,
    TResult Function(SearchResultChave value)? chave,
    TResult Function(SearchResultTransformador value)? transformador,
    TResult Function(SearchResultAlimentador value)? alimentador,
    TResult Function(SearchResultNotFound value)? notFound,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchResultEntityCopyWith<$Res> {
  factory $SearchResultEntityCopyWith(
    SearchResultEntity value,
    $Res Function(SearchResultEntity) then,
  ) = _$SearchResultEntityCopyWithImpl<$Res, SearchResultEntity>;
}

/// @nodoc
class _$SearchResultEntityCopyWithImpl<$Res, $Val extends SearchResultEntity>
    implements $SearchResultEntityCopyWith<$Res> {
  _$SearchResultEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$SearchResultCoordinateImplCopyWith<$Res> {
  factory _$$SearchResultCoordinateImplCopyWith(
    _$SearchResultCoordinateImpl value,
    $Res Function(_$SearchResultCoordinateImpl) then,
  ) = __$$SearchResultCoordinateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({LatLng location, String label});
}

/// @nodoc
class __$$SearchResultCoordinateImplCopyWithImpl<$Res>
    extends _$SearchResultEntityCopyWithImpl<$Res, _$SearchResultCoordinateImpl>
    implements _$$SearchResultCoordinateImplCopyWith<$Res> {
  __$$SearchResultCoordinateImplCopyWithImpl(
    _$SearchResultCoordinateImpl _value,
    $Res Function(_$SearchResultCoordinateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? location = null, Object? label = null}) {
    return _then(
      _$SearchResultCoordinateImpl(
        location: null == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as LatLng,
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$SearchResultCoordinateImpl implements SearchResultCoordinate {
  const _$SearchResultCoordinateImpl({
    required this.location,
    required this.label,
  });

  @override
  final LatLng location;
  @override
  final String label;

  @override
  String toString() {
    return 'SearchResultEntity.coordinate(location: $location, label: $label)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchResultCoordinateImpl &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.label, label) || other.label == label));
  }

  @override
  int get hashCode => Object.hash(runtimeType, location, label);

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchResultCoordinateImplCopyWith<_$SearchResultCoordinateImpl>
  get copyWith =>
      __$$SearchResultCoordinateImplCopyWithImpl<_$SearchResultCoordinateImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LatLng location, String label) coordinate,
    required TResult Function(UcCuritibaModel uc, LatLng location) uc,
    required TResult Function(Map<String, dynamic> capacitor, LatLng location)
    capacitor,
    required TResult Function(ChaveModel chave, LatLng location) chave,
    required TResult Function(TransformadorModel transformador, LatLng location)
    transformador,
    required TResult Function(AlimentadorModel alimentador, LatLng location)
    alimentador,
    required TResult Function() notFound,
  }) {
    return coordinate(location, label);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LatLng location, String label)? coordinate,
    TResult? Function(UcCuritibaModel uc, LatLng location)? uc,
    TResult? Function(Map<String, dynamic> capacitor, LatLng location)?
    capacitor,
    TResult? Function(ChaveModel chave, LatLng location)? chave,
    TResult? Function(TransformadorModel transformador, LatLng location)?
    transformador,
    TResult? Function(AlimentadorModel alimentador, LatLng location)?
    alimentador,
    TResult? Function()? notFound,
  }) {
    return coordinate?.call(location, label);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LatLng location, String label)? coordinate,
    TResult Function(UcCuritibaModel uc, LatLng location)? uc,
    TResult Function(Map<String, dynamic> capacitor, LatLng location)?
    capacitor,
    TResult Function(ChaveModel chave, LatLng location)? chave,
    TResult Function(TransformadorModel transformador, LatLng location)?
    transformador,
    TResult Function(AlimentadorModel alimentador, LatLng location)?
    alimentador,
    TResult Function()? notFound,
    required TResult orElse(),
  }) {
    if (coordinate != null) {
      return coordinate(location, label);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchResultCoordinate value) coordinate,
    required TResult Function(SearchResultUc value) uc,
    required TResult Function(SearchResultCapacitor value) capacitor,
    required TResult Function(SearchResultChave value) chave,
    required TResult Function(SearchResultTransformador value) transformador,
    required TResult Function(SearchResultAlimentador value) alimentador,
    required TResult Function(SearchResultNotFound value) notFound,
  }) {
    return coordinate(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchResultCoordinate value)? coordinate,
    TResult? Function(SearchResultUc value)? uc,
    TResult? Function(SearchResultCapacitor value)? capacitor,
    TResult? Function(SearchResultChave value)? chave,
    TResult? Function(SearchResultTransformador value)? transformador,
    TResult? Function(SearchResultAlimentador value)? alimentador,
    TResult? Function(SearchResultNotFound value)? notFound,
  }) {
    return coordinate?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchResultCoordinate value)? coordinate,
    TResult Function(SearchResultUc value)? uc,
    TResult Function(SearchResultCapacitor value)? capacitor,
    TResult Function(SearchResultChave value)? chave,
    TResult Function(SearchResultTransformador value)? transformador,
    TResult Function(SearchResultAlimentador value)? alimentador,
    TResult Function(SearchResultNotFound value)? notFound,
    required TResult orElse(),
  }) {
    if (coordinate != null) {
      return coordinate(this);
    }
    return orElse();
  }
}

abstract class SearchResultCoordinate implements SearchResultEntity {
  const factory SearchResultCoordinate({
    required final LatLng location,
    required final String label,
  }) = _$SearchResultCoordinateImpl;

  LatLng get location;
  String get label;

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchResultCoordinateImplCopyWith<_$SearchResultCoordinateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SearchResultUcImplCopyWith<$Res> {
  factory _$$SearchResultUcImplCopyWith(
    _$SearchResultUcImpl value,
    $Res Function(_$SearchResultUcImpl) then,
  ) = __$$SearchResultUcImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UcCuritibaModel uc, LatLng location});
}

/// @nodoc
class __$$SearchResultUcImplCopyWithImpl<$Res>
    extends _$SearchResultEntityCopyWithImpl<$Res, _$SearchResultUcImpl>
    implements _$$SearchResultUcImplCopyWith<$Res> {
  __$$SearchResultUcImplCopyWithImpl(
    _$SearchResultUcImpl _value,
    $Res Function(_$SearchResultUcImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? uc = null, Object? location = null}) {
    return _then(
      _$SearchResultUcImpl(
        uc: null == uc
            ? _value.uc
            : uc // ignore: cast_nullable_to_non_nullable
                  as UcCuritibaModel,
        location: null == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as LatLng,
      ),
    );
  }
}

/// @nodoc

class _$SearchResultUcImpl implements SearchResultUc {
  const _$SearchResultUcImpl({required this.uc, required this.location});

  @override
  final UcCuritibaModel uc;
  @override
  final LatLng location;

  @override
  String toString() {
    return 'SearchResultEntity.uc(uc: $uc, location: $location)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchResultUcImpl &&
            (identical(other.uc, uc) || other.uc == uc) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @override
  int get hashCode => Object.hash(runtimeType, uc, location);

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchResultUcImplCopyWith<_$SearchResultUcImpl> get copyWith =>
      __$$SearchResultUcImplCopyWithImpl<_$SearchResultUcImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LatLng location, String label) coordinate,
    required TResult Function(UcCuritibaModel uc, LatLng location) uc,
    required TResult Function(Map<String, dynamic> capacitor, LatLng location)
    capacitor,
    required TResult Function(ChaveModel chave, LatLng location) chave,
    required TResult Function(TransformadorModel transformador, LatLng location)
    transformador,
    required TResult Function(AlimentadorModel alimentador, LatLng location)
    alimentador,
    required TResult Function() notFound,
  }) {
    return uc(this.uc, location);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LatLng location, String label)? coordinate,
    TResult? Function(UcCuritibaModel uc, LatLng location)? uc,
    TResult? Function(Map<String, dynamic> capacitor, LatLng location)?
    capacitor,
    TResult? Function(ChaveModel chave, LatLng location)? chave,
    TResult? Function(TransformadorModel transformador, LatLng location)?
    transformador,
    TResult? Function(AlimentadorModel alimentador, LatLng location)?
    alimentador,
    TResult? Function()? notFound,
  }) {
    return uc?.call(this.uc, location);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LatLng location, String label)? coordinate,
    TResult Function(UcCuritibaModel uc, LatLng location)? uc,
    TResult Function(Map<String, dynamic> capacitor, LatLng location)?
    capacitor,
    TResult Function(ChaveModel chave, LatLng location)? chave,
    TResult Function(TransformadorModel transformador, LatLng location)?
    transformador,
    TResult Function(AlimentadorModel alimentador, LatLng location)?
    alimentador,
    TResult Function()? notFound,
    required TResult orElse(),
  }) {
    if (uc != null) {
      return uc(this.uc, location);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchResultCoordinate value) coordinate,
    required TResult Function(SearchResultUc value) uc,
    required TResult Function(SearchResultCapacitor value) capacitor,
    required TResult Function(SearchResultChave value) chave,
    required TResult Function(SearchResultTransformador value) transformador,
    required TResult Function(SearchResultAlimentador value) alimentador,
    required TResult Function(SearchResultNotFound value) notFound,
  }) {
    return uc(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchResultCoordinate value)? coordinate,
    TResult? Function(SearchResultUc value)? uc,
    TResult? Function(SearchResultCapacitor value)? capacitor,
    TResult? Function(SearchResultChave value)? chave,
    TResult? Function(SearchResultTransformador value)? transformador,
    TResult? Function(SearchResultAlimentador value)? alimentador,
    TResult? Function(SearchResultNotFound value)? notFound,
  }) {
    return uc?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchResultCoordinate value)? coordinate,
    TResult Function(SearchResultUc value)? uc,
    TResult Function(SearchResultCapacitor value)? capacitor,
    TResult Function(SearchResultChave value)? chave,
    TResult Function(SearchResultTransformador value)? transformador,
    TResult Function(SearchResultAlimentador value)? alimentador,
    TResult Function(SearchResultNotFound value)? notFound,
    required TResult orElse(),
  }) {
    if (uc != null) {
      return uc(this);
    }
    return orElse();
  }
}

abstract class SearchResultUc implements SearchResultEntity {
  const factory SearchResultUc({
    required final UcCuritibaModel uc,
    required final LatLng location,
  }) = _$SearchResultUcImpl;

  UcCuritibaModel get uc;
  LatLng get location;

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchResultUcImplCopyWith<_$SearchResultUcImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SearchResultCapacitorImplCopyWith<$Res> {
  factory _$$SearchResultCapacitorImplCopyWith(
    _$SearchResultCapacitorImpl value,
    $Res Function(_$SearchResultCapacitorImpl) then,
  ) = __$$SearchResultCapacitorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Map<String, dynamic> capacitor, LatLng location});
}

/// @nodoc
class __$$SearchResultCapacitorImplCopyWithImpl<$Res>
    extends _$SearchResultEntityCopyWithImpl<$Res, _$SearchResultCapacitorImpl>
    implements _$$SearchResultCapacitorImplCopyWith<$Res> {
  __$$SearchResultCapacitorImplCopyWithImpl(
    _$SearchResultCapacitorImpl _value,
    $Res Function(_$SearchResultCapacitorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? capacitor = null, Object? location = null}) {
    return _then(
      _$SearchResultCapacitorImpl(
        capacitor: null == capacitor
            ? _value._capacitor
            : capacitor // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        location: null == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as LatLng,
      ),
    );
  }
}

/// @nodoc

class _$SearchResultCapacitorImpl implements SearchResultCapacitor {
  const _$SearchResultCapacitorImpl({
    required final Map<String, dynamic> capacitor,
    required this.location,
  }) : _capacitor = capacitor;

  final Map<String, dynamic> _capacitor;
  @override
  Map<String, dynamic> get capacitor {
    if (_capacitor is EqualUnmodifiableMapView) return _capacitor;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_capacitor);
  }

  @override
  final LatLng location;

  @override
  String toString() {
    return 'SearchResultEntity.capacitor(capacitor: $capacitor, location: $location)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchResultCapacitorImpl &&
            const DeepCollectionEquality().equals(
              other._capacitor,
              _capacitor,
            ) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_capacitor),
    location,
  );

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchResultCapacitorImplCopyWith<_$SearchResultCapacitorImpl>
  get copyWith =>
      __$$SearchResultCapacitorImplCopyWithImpl<_$SearchResultCapacitorImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LatLng location, String label) coordinate,
    required TResult Function(UcCuritibaModel uc, LatLng location) uc,
    required TResult Function(Map<String, dynamic> capacitor, LatLng location)
    capacitor,
    required TResult Function(ChaveModel chave, LatLng location) chave,
    required TResult Function(TransformadorModel transformador, LatLng location)
    transformador,
    required TResult Function(AlimentadorModel alimentador, LatLng location)
    alimentador,
    required TResult Function() notFound,
  }) {
    return capacitor(this.capacitor, location);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LatLng location, String label)? coordinate,
    TResult? Function(UcCuritibaModel uc, LatLng location)? uc,
    TResult? Function(Map<String, dynamic> capacitor, LatLng location)?
    capacitor,
    TResult? Function(ChaveModel chave, LatLng location)? chave,
    TResult? Function(TransformadorModel transformador, LatLng location)?
    transformador,
    TResult? Function(AlimentadorModel alimentador, LatLng location)?
    alimentador,
    TResult? Function()? notFound,
  }) {
    return capacitor?.call(this.capacitor, location);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LatLng location, String label)? coordinate,
    TResult Function(UcCuritibaModel uc, LatLng location)? uc,
    TResult Function(Map<String, dynamic> capacitor, LatLng location)?
    capacitor,
    TResult Function(ChaveModel chave, LatLng location)? chave,
    TResult Function(TransformadorModel transformador, LatLng location)?
    transformador,
    TResult Function(AlimentadorModel alimentador, LatLng location)?
    alimentador,
    TResult Function()? notFound,
    required TResult orElse(),
  }) {
    if (capacitor != null) {
      return capacitor(this.capacitor, location);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchResultCoordinate value) coordinate,
    required TResult Function(SearchResultUc value) uc,
    required TResult Function(SearchResultCapacitor value) capacitor,
    required TResult Function(SearchResultChave value) chave,
    required TResult Function(SearchResultTransformador value) transformador,
    required TResult Function(SearchResultAlimentador value) alimentador,
    required TResult Function(SearchResultNotFound value) notFound,
  }) {
    return capacitor(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchResultCoordinate value)? coordinate,
    TResult? Function(SearchResultUc value)? uc,
    TResult? Function(SearchResultCapacitor value)? capacitor,
    TResult? Function(SearchResultChave value)? chave,
    TResult? Function(SearchResultTransformador value)? transformador,
    TResult? Function(SearchResultAlimentador value)? alimentador,
    TResult? Function(SearchResultNotFound value)? notFound,
  }) {
    return capacitor?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchResultCoordinate value)? coordinate,
    TResult Function(SearchResultUc value)? uc,
    TResult Function(SearchResultCapacitor value)? capacitor,
    TResult Function(SearchResultChave value)? chave,
    TResult Function(SearchResultTransformador value)? transformador,
    TResult Function(SearchResultAlimentador value)? alimentador,
    TResult Function(SearchResultNotFound value)? notFound,
    required TResult orElse(),
  }) {
    if (capacitor != null) {
      return capacitor(this);
    }
    return orElse();
  }
}

abstract class SearchResultCapacitor implements SearchResultEntity {
  const factory SearchResultCapacitor({
    required final Map<String, dynamic> capacitor,
    required final LatLng location,
  }) = _$SearchResultCapacitorImpl;

  Map<String, dynamic> get capacitor;
  LatLng get location;

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchResultCapacitorImplCopyWith<_$SearchResultCapacitorImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SearchResultChaveImplCopyWith<$Res> {
  factory _$$SearchResultChaveImplCopyWith(
    _$SearchResultChaveImpl value,
    $Res Function(_$SearchResultChaveImpl) then,
  ) = __$$SearchResultChaveImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ChaveModel chave, LatLng location});
}

/// @nodoc
class __$$SearchResultChaveImplCopyWithImpl<$Res>
    extends _$SearchResultEntityCopyWithImpl<$Res, _$SearchResultChaveImpl>
    implements _$$SearchResultChaveImplCopyWith<$Res> {
  __$$SearchResultChaveImplCopyWithImpl(
    _$SearchResultChaveImpl _value,
    $Res Function(_$SearchResultChaveImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? chave = null, Object? location = null}) {
    return _then(
      _$SearchResultChaveImpl(
        chave: null == chave
            ? _value.chave
            : chave // ignore: cast_nullable_to_non_nullable
                  as ChaveModel,
        location: null == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as LatLng,
      ),
    );
  }
}

/// @nodoc

class _$SearchResultChaveImpl implements SearchResultChave {
  const _$SearchResultChaveImpl({required this.chave, required this.location});

  @override
  final ChaveModel chave;
  @override
  final LatLng location;

  @override
  String toString() {
    return 'SearchResultEntity.chave(chave: $chave, location: $location)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchResultChaveImpl &&
            (identical(other.chave, chave) || other.chave == chave) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @override
  int get hashCode => Object.hash(runtimeType, chave, location);

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchResultChaveImplCopyWith<_$SearchResultChaveImpl> get copyWith =>
      __$$SearchResultChaveImplCopyWithImpl<_$SearchResultChaveImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LatLng location, String label) coordinate,
    required TResult Function(UcCuritibaModel uc, LatLng location) uc,
    required TResult Function(Map<String, dynamic> capacitor, LatLng location)
    capacitor,
    required TResult Function(ChaveModel chave, LatLng location) chave,
    required TResult Function(TransformadorModel transformador, LatLng location)
    transformador,
    required TResult Function(AlimentadorModel alimentador, LatLng location)
    alimentador,
    required TResult Function() notFound,
  }) {
    return chave(this.chave, location);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LatLng location, String label)? coordinate,
    TResult? Function(UcCuritibaModel uc, LatLng location)? uc,
    TResult? Function(Map<String, dynamic> capacitor, LatLng location)?
    capacitor,
    TResult? Function(ChaveModel chave, LatLng location)? chave,
    TResult? Function(TransformadorModel transformador, LatLng location)?
    transformador,
    TResult? Function(AlimentadorModel alimentador, LatLng location)?
    alimentador,
    TResult? Function()? notFound,
  }) {
    return chave?.call(this.chave, location);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LatLng location, String label)? coordinate,
    TResult Function(UcCuritibaModel uc, LatLng location)? uc,
    TResult Function(Map<String, dynamic> capacitor, LatLng location)?
    capacitor,
    TResult Function(ChaveModel chave, LatLng location)? chave,
    TResult Function(TransformadorModel transformador, LatLng location)?
    transformador,
    TResult Function(AlimentadorModel alimentador, LatLng location)?
    alimentador,
    TResult Function()? notFound,
    required TResult orElse(),
  }) {
    if (chave != null) {
      return chave(this.chave, location);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchResultCoordinate value) coordinate,
    required TResult Function(SearchResultUc value) uc,
    required TResult Function(SearchResultCapacitor value) capacitor,
    required TResult Function(SearchResultChave value) chave,
    required TResult Function(SearchResultTransformador value) transformador,
    required TResult Function(SearchResultAlimentador value) alimentador,
    required TResult Function(SearchResultNotFound value) notFound,
  }) {
    return chave(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchResultCoordinate value)? coordinate,
    TResult? Function(SearchResultUc value)? uc,
    TResult? Function(SearchResultCapacitor value)? capacitor,
    TResult? Function(SearchResultChave value)? chave,
    TResult? Function(SearchResultTransformador value)? transformador,
    TResult? Function(SearchResultAlimentador value)? alimentador,
    TResult? Function(SearchResultNotFound value)? notFound,
  }) {
    return chave?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchResultCoordinate value)? coordinate,
    TResult Function(SearchResultUc value)? uc,
    TResult Function(SearchResultCapacitor value)? capacitor,
    TResult Function(SearchResultChave value)? chave,
    TResult Function(SearchResultTransformador value)? transformador,
    TResult Function(SearchResultAlimentador value)? alimentador,
    TResult Function(SearchResultNotFound value)? notFound,
    required TResult orElse(),
  }) {
    if (chave != null) {
      return chave(this);
    }
    return orElse();
  }
}

abstract class SearchResultChave implements SearchResultEntity {
  const factory SearchResultChave({
    required final ChaveModel chave,
    required final LatLng location,
  }) = _$SearchResultChaveImpl;

  ChaveModel get chave;
  LatLng get location;

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchResultChaveImplCopyWith<_$SearchResultChaveImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SearchResultTransformadorImplCopyWith<$Res> {
  factory _$$SearchResultTransformadorImplCopyWith(
    _$SearchResultTransformadorImpl value,
    $Res Function(_$SearchResultTransformadorImpl) then,
  ) = __$$SearchResultTransformadorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({TransformadorModel transformador, LatLng location});
}

/// @nodoc
class __$$SearchResultTransformadorImplCopyWithImpl<$Res>
    extends
        _$SearchResultEntityCopyWithImpl<$Res, _$SearchResultTransformadorImpl>
    implements _$$SearchResultTransformadorImplCopyWith<$Res> {
  __$$SearchResultTransformadorImplCopyWithImpl(
    _$SearchResultTransformadorImpl _value,
    $Res Function(_$SearchResultTransformadorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? transformador = null, Object? location = null}) {
    return _then(
      _$SearchResultTransformadorImpl(
        transformador: null == transformador
            ? _value.transformador
            : transformador // ignore: cast_nullable_to_non_nullable
                  as TransformadorModel,
        location: null == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as LatLng,
      ),
    );
  }
}

/// @nodoc

class _$SearchResultTransformadorImpl implements SearchResultTransformador {
  const _$SearchResultTransformadorImpl({
    required this.transformador,
    required this.location,
  });

  @override
  final TransformadorModel transformador;
  @override
  final LatLng location;

  @override
  String toString() {
    return 'SearchResultEntity.transformador(transformador: $transformador, location: $location)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchResultTransformadorImpl &&
            (identical(other.transformador, transformador) ||
                other.transformador == transformador) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @override
  int get hashCode => Object.hash(runtimeType, transformador, location);

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchResultTransformadorImplCopyWith<_$SearchResultTransformadorImpl>
  get copyWith =>
      __$$SearchResultTransformadorImplCopyWithImpl<
        _$SearchResultTransformadorImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LatLng location, String label) coordinate,
    required TResult Function(UcCuritibaModel uc, LatLng location) uc,
    required TResult Function(Map<String, dynamic> capacitor, LatLng location)
    capacitor,
    required TResult Function(ChaveModel chave, LatLng location) chave,
    required TResult Function(TransformadorModel transformador, LatLng location)
    transformador,
    required TResult Function(AlimentadorModel alimentador, LatLng location)
    alimentador,
    required TResult Function() notFound,
  }) {
    return transformador(this.transformador, location);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LatLng location, String label)? coordinate,
    TResult? Function(UcCuritibaModel uc, LatLng location)? uc,
    TResult? Function(Map<String, dynamic> capacitor, LatLng location)?
    capacitor,
    TResult? Function(ChaveModel chave, LatLng location)? chave,
    TResult? Function(TransformadorModel transformador, LatLng location)?
    transformador,
    TResult? Function(AlimentadorModel alimentador, LatLng location)?
    alimentador,
    TResult? Function()? notFound,
  }) {
    return transformador?.call(this.transformador, location);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LatLng location, String label)? coordinate,
    TResult Function(UcCuritibaModel uc, LatLng location)? uc,
    TResult Function(Map<String, dynamic> capacitor, LatLng location)?
    capacitor,
    TResult Function(ChaveModel chave, LatLng location)? chave,
    TResult Function(TransformadorModel transformador, LatLng location)?
    transformador,
    TResult Function(AlimentadorModel alimentador, LatLng location)?
    alimentador,
    TResult Function()? notFound,
    required TResult orElse(),
  }) {
    if (transformador != null) {
      return transformador(this.transformador, location);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchResultCoordinate value) coordinate,
    required TResult Function(SearchResultUc value) uc,
    required TResult Function(SearchResultCapacitor value) capacitor,
    required TResult Function(SearchResultChave value) chave,
    required TResult Function(SearchResultTransformador value) transformador,
    required TResult Function(SearchResultAlimentador value) alimentador,
    required TResult Function(SearchResultNotFound value) notFound,
  }) {
    return transformador(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchResultCoordinate value)? coordinate,
    TResult? Function(SearchResultUc value)? uc,
    TResult? Function(SearchResultCapacitor value)? capacitor,
    TResult? Function(SearchResultChave value)? chave,
    TResult? Function(SearchResultTransformador value)? transformador,
    TResult? Function(SearchResultAlimentador value)? alimentador,
    TResult? Function(SearchResultNotFound value)? notFound,
  }) {
    return transformador?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchResultCoordinate value)? coordinate,
    TResult Function(SearchResultUc value)? uc,
    TResult Function(SearchResultCapacitor value)? capacitor,
    TResult Function(SearchResultChave value)? chave,
    TResult Function(SearchResultTransformador value)? transformador,
    TResult Function(SearchResultAlimentador value)? alimentador,
    TResult Function(SearchResultNotFound value)? notFound,
    required TResult orElse(),
  }) {
    if (transformador != null) {
      return transformador(this);
    }
    return orElse();
  }
}

abstract class SearchResultTransformador implements SearchResultEntity {
  const factory SearchResultTransformador({
    required final TransformadorModel transformador,
    required final LatLng location,
  }) = _$SearchResultTransformadorImpl;

  TransformadorModel get transformador;
  LatLng get location;

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchResultTransformadorImplCopyWith<_$SearchResultTransformadorImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SearchResultAlimentadorImplCopyWith<$Res> {
  factory _$$SearchResultAlimentadorImplCopyWith(
    _$SearchResultAlimentadorImpl value,
    $Res Function(_$SearchResultAlimentadorImpl) then,
  ) = __$$SearchResultAlimentadorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({AlimentadorModel alimentador, LatLng location});
}

/// @nodoc
class __$$SearchResultAlimentadorImplCopyWithImpl<$Res>
    extends
        _$SearchResultEntityCopyWithImpl<$Res, _$SearchResultAlimentadorImpl>
    implements _$$SearchResultAlimentadorImplCopyWith<$Res> {
  __$$SearchResultAlimentadorImplCopyWithImpl(
    _$SearchResultAlimentadorImpl _value,
    $Res Function(_$SearchResultAlimentadorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? alimentador = null, Object? location = null}) {
    return _then(
      _$SearchResultAlimentadorImpl(
        alimentador: null == alimentador
            ? _value.alimentador
            : alimentador // ignore: cast_nullable_to_non_nullable
                  as AlimentadorModel,
        location: null == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as LatLng,
      ),
    );
  }
}

/// @nodoc

class _$SearchResultAlimentadorImpl implements SearchResultAlimentador {
  const _$SearchResultAlimentadorImpl({
    required this.alimentador,
    required this.location,
  });

  @override
  final AlimentadorModel alimentador;
  @override
  final LatLng location;

  @override
  String toString() {
    return 'SearchResultEntity.alimentador(alimentador: $alimentador, location: $location)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchResultAlimentadorImpl &&
            (identical(other.alimentador, alimentador) ||
                other.alimentador == alimentador) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @override
  int get hashCode => Object.hash(runtimeType, alimentador, location);

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchResultAlimentadorImplCopyWith<_$SearchResultAlimentadorImpl>
  get copyWith =>
      __$$SearchResultAlimentadorImplCopyWithImpl<
        _$SearchResultAlimentadorImpl
      >(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LatLng location, String label) coordinate,
    required TResult Function(UcCuritibaModel uc, LatLng location) uc,
    required TResult Function(Map<String, dynamic> capacitor, LatLng location)
    capacitor,
    required TResult Function(ChaveModel chave, LatLng location) chave,
    required TResult Function(TransformadorModel transformador, LatLng location)
    transformador,
    required TResult Function(AlimentadorModel alimentador, LatLng location)
    alimentador,
    required TResult Function() notFound,
  }) {
    return alimentador(this.alimentador, location);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LatLng location, String label)? coordinate,
    TResult? Function(UcCuritibaModel uc, LatLng location)? uc,
    TResult? Function(Map<String, dynamic> capacitor, LatLng location)?
    capacitor,
    TResult? Function(ChaveModel chave, LatLng location)? chave,
    TResult? Function(TransformadorModel transformador, LatLng location)?
    transformador,
    TResult? Function(AlimentadorModel alimentador, LatLng location)?
    alimentador,
    TResult? Function()? notFound,
  }) {
    return alimentador?.call(this.alimentador, location);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LatLng location, String label)? coordinate,
    TResult Function(UcCuritibaModel uc, LatLng location)? uc,
    TResult Function(Map<String, dynamic> capacitor, LatLng location)?
    capacitor,
    TResult Function(ChaveModel chave, LatLng location)? chave,
    TResult Function(TransformadorModel transformador, LatLng location)?
    transformador,
    TResult Function(AlimentadorModel alimentador, LatLng location)?
    alimentador,
    TResult Function()? notFound,
    required TResult orElse(),
  }) {
    if (alimentador != null) {
      return alimentador(this.alimentador, location);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchResultCoordinate value) coordinate,
    required TResult Function(SearchResultUc value) uc,
    required TResult Function(SearchResultCapacitor value) capacitor,
    required TResult Function(SearchResultChave value) chave,
    required TResult Function(SearchResultTransformador value) transformador,
    required TResult Function(SearchResultAlimentador value) alimentador,
    required TResult Function(SearchResultNotFound value) notFound,
  }) {
    return alimentador(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchResultCoordinate value)? coordinate,
    TResult? Function(SearchResultUc value)? uc,
    TResult? Function(SearchResultCapacitor value)? capacitor,
    TResult? Function(SearchResultChave value)? chave,
    TResult? Function(SearchResultTransformador value)? transformador,
    TResult? Function(SearchResultAlimentador value)? alimentador,
    TResult? Function(SearchResultNotFound value)? notFound,
  }) {
    return alimentador?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchResultCoordinate value)? coordinate,
    TResult Function(SearchResultUc value)? uc,
    TResult Function(SearchResultCapacitor value)? capacitor,
    TResult Function(SearchResultChave value)? chave,
    TResult Function(SearchResultTransformador value)? transformador,
    TResult Function(SearchResultAlimentador value)? alimentador,
    TResult Function(SearchResultNotFound value)? notFound,
    required TResult orElse(),
  }) {
    if (alimentador != null) {
      return alimentador(this);
    }
    return orElse();
  }
}

abstract class SearchResultAlimentador implements SearchResultEntity {
  const factory SearchResultAlimentador({
    required final AlimentadorModel alimentador,
    required final LatLng location,
  }) = _$SearchResultAlimentadorImpl;

  AlimentadorModel get alimentador;
  LatLng get location;

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchResultAlimentadorImplCopyWith<_$SearchResultAlimentadorImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SearchResultNotFoundImplCopyWith<$Res> {
  factory _$$SearchResultNotFoundImplCopyWith(
    _$SearchResultNotFoundImpl value,
    $Res Function(_$SearchResultNotFoundImpl) then,
  ) = __$$SearchResultNotFoundImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SearchResultNotFoundImplCopyWithImpl<$Res>
    extends _$SearchResultEntityCopyWithImpl<$Res, _$SearchResultNotFoundImpl>
    implements _$$SearchResultNotFoundImplCopyWith<$Res> {
  __$$SearchResultNotFoundImplCopyWithImpl(
    _$SearchResultNotFoundImpl _value,
    $Res Function(_$SearchResultNotFoundImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SearchResultEntity
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SearchResultNotFoundImpl implements SearchResultNotFound {
  const _$SearchResultNotFoundImpl();

  @override
  String toString() {
    return 'SearchResultEntity.notFound()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchResultNotFoundImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(LatLng location, String label) coordinate,
    required TResult Function(UcCuritibaModel uc, LatLng location) uc,
    required TResult Function(Map<String, dynamic> capacitor, LatLng location)
    capacitor,
    required TResult Function(ChaveModel chave, LatLng location) chave,
    required TResult Function(TransformadorModel transformador, LatLng location)
    transformador,
    required TResult Function(AlimentadorModel alimentador, LatLng location)
    alimentador,
    required TResult Function() notFound,
  }) {
    return notFound();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(LatLng location, String label)? coordinate,
    TResult? Function(UcCuritibaModel uc, LatLng location)? uc,
    TResult? Function(Map<String, dynamic> capacitor, LatLng location)?
    capacitor,
    TResult? Function(ChaveModel chave, LatLng location)? chave,
    TResult? Function(TransformadorModel transformador, LatLng location)?
    transformador,
    TResult? Function(AlimentadorModel alimentador, LatLng location)?
    alimentador,
    TResult? Function()? notFound,
  }) {
    return notFound?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(LatLng location, String label)? coordinate,
    TResult Function(UcCuritibaModel uc, LatLng location)? uc,
    TResult Function(Map<String, dynamic> capacitor, LatLng location)?
    capacitor,
    TResult Function(ChaveModel chave, LatLng location)? chave,
    TResult Function(TransformadorModel transformador, LatLng location)?
    transformador,
    TResult Function(AlimentadorModel alimentador, LatLng location)?
    alimentador,
    TResult Function()? notFound,
    required TResult orElse(),
  }) {
    if (notFound != null) {
      return notFound();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SearchResultCoordinate value) coordinate,
    required TResult Function(SearchResultUc value) uc,
    required TResult Function(SearchResultCapacitor value) capacitor,
    required TResult Function(SearchResultChave value) chave,
    required TResult Function(SearchResultTransformador value) transformador,
    required TResult Function(SearchResultAlimentador value) alimentador,
    required TResult Function(SearchResultNotFound value) notFound,
  }) {
    return notFound(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SearchResultCoordinate value)? coordinate,
    TResult? Function(SearchResultUc value)? uc,
    TResult? Function(SearchResultCapacitor value)? capacitor,
    TResult? Function(SearchResultChave value)? chave,
    TResult? Function(SearchResultTransformador value)? transformador,
    TResult? Function(SearchResultAlimentador value)? alimentador,
    TResult? Function(SearchResultNotFound value)? notFound,
  }) {
    return notFound?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SearchResultCoordinate value)? coordinate,
    TResult Function(SearchResultUc value)? uc,
    TResult Function(SearchResultCapacitor value)? capacitor,
    TResult Function(SearchResultChave value)? chave,
    TResult Function(SearchResultTransformador value)? transformador,
    TResult Function(SearchResultAlimentador value)? alimentador,
    TResult Function(SearchResultNotFound value)? notFound,
    required TResult orElse(),
  }) {
    if (notFound != null) {
      return notFound(this);
    }
    return orElse();
  }
}

abstract class SearchResultNotFound implements SearchResultEntity {
  const factory SearchResultNotFound() = _$SearchResultNotFoundImpl;
}
