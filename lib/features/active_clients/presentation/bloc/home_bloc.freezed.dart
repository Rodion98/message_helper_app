// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeStateModel {

 List<ClientEntity> get activeClients; List<ClientEntity> get archiveClients;
/// Create a copy of HomeStateModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateModelCopyWith<HomeStateModel> get copyWith => _$HomeStateModelCopyWithImpl<HomeStateModel>(this as HomeStateModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeStateModel&&const DeepCollectionEquality().equals(other.activeClients, activeClients)&&const DeepCollectionEquality().equals(other.archiveClients, archiveClients));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(activeClients),const DeepCollectionEquality().hash(archiveClients));

@override
String toString() {
  return 'HomeStateModel(activeClients: $activeClients, archiveClients: $archiveClients)';
}


}

/// @nodoc
abstract mixin class $HomeStateModelCopyWith<$Res>  {
  factory $HomeStateModelCopyWith(HomeStateModel value, $Res Function(HomeStateModel) _then) = _$HomeStateModelCopyWithImpl;
@useResult
$Res call({
 List<ClientEntity> activeClients, List<ClientEntity> archiveClients
});




}
/// @nodoc
class _$HomeStateModelCopyWithImpl<$Res>
    implements $HomeStateModelCopyWith<$Res> {
  _$HomeStateModelCopyWithImpl(this._self, this._then);

  final HomeStateModel _self;
  final $Res Function(HomeStateModel) _then;

/// Create a copy of HomeStateModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? activeClients = null,Object? archiveClients = null,}) {
  return _then(_self.copyWith(
activeClients: null == activeClients ? _self.activeClients : activeClients // ignore: cast_nullable_to_non_nullable
as List<ClientEntity>,archiveClients: null == archiveClients ? _self.archiveClients : archiveClients // ignore: cast_nullable_to_non_nullable
as List<ClientEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeStateModel].
extension HomeStateModelPatterns on HomeStateModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeStateModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeStateModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeStateModel value)  $default,){
final _that = this;
switch (_that) {
case _HomeStateModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeStateModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomeStateModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ClientEntity> activeClients,  List<ClientEntity> archiveClients)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeStateModel() when $default != null:
return $default(_that.activeClients,_that.archiveClients);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ClientEntity> activeClients,  List<ClientEntity> archiveClients)  $default,) {final _that = this;
switch (_that) {
case _HomeStateModel():
return $default(_that.activeClients,_that.archiveClients);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ClientEntity> activeClients,  List<ClientEntity> archiveClients)?  $default,) {final _that = this;
switch (_that) {
case _HomeStateModel() when $default != null:
return $default(_that.activeClients,_that.archiveClients);case _:
  return null;

}
}

}

/// @nodoc


class _HomeStateModel implements HomeStateModel {
  const _HomeStateModel({final  List<ClientEntity> activeClients = const [], final  List<ClientEntity> archiveClients = const []}): _activeClients = activeClients,_archiveClients = archiveClients;
  

 final  List<ClientEntity> _activeClients;
@override@JsonKey() List<ClientEntity> get activeClients {
  if (_activeClients is EqualUnmodifiableListView) return _activeClients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activeClients);
}

 final  List<ClientEntity> _archiveClients;
@override@JsonKey() List<ClientEntity> get archiveClients {
  if (_archiveClients is EqualUnmodifiableListView) return _archiveClients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_archiveClients);
}


/// Create a copy of HomeStateModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStateModelCopyWith<_HomeStateModel> get copyWith => __$HomeStateModelCopyWithImpl<_HomeStateModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeStateModel&&const DeepCollectionEquality().equals(other._activeClients, _activeClients)&&const DeepCollectionEquality().equals(other._archiveClients, _archiveClients));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_activeClients),const DeepCollectionEquality().hash(_archiveClients));

@override
String toString() {
  return 'HomeStateModel(activeClients: $activeClients, archiveClients: $archiveClients)';
}


}

/// @nodoc
abstract mixin class _$HomeStateModelCopyWith<$Res> implements $HomeStateModelCopyWith<$Res> {
  factory _$HomeStateModelCopyWith(_HomeStateModel value, $Res Function(_HomeStateModel) _then) = __$HomeStateModelCopyWithImpl;
@override @useResult
$Res call({
 List<ClientEntity> activeClients, List<ClientEntity> archiveClients
});




}
/// @nodoc
class __$HomeStateModelCopyWithImpl<$Res>
    implements _$HomeStateModelCopyWith<$Res> {
  __$HomeStateModelCopyWithImpl(this._self, this._then);

  final _HomeStateModel _self;
  final $Res Function(_HomeStateModel) _then;

/// Create a copy of HomeStateModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? activeClients = null,Object? archiveClients = null,}) {
  return _then(_HomeStateModel(
activeClients: null == activeClients ? _self._activeClients : activeClients // ignore: cast_nullable_to_non_nullable
as List<ClientEntity>,archiveClients: null == archiveClients ? _self._archiveClients : archiveClients // ignore: cast_nullable_to_non_nullable
as List<ClientEntity>,
  ));
}


}

// dart format on
