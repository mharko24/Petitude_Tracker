// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analysis_records.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MoodAnalysisRecord {

 String get id;@JsonKey(name: 'pet_id') String get petId; String get mood;@JsonKey(name: 'mood_score') int? get moodScore;@JsonKey(name: 'confidence_score') double? get confidenceScore;@JsonKey(name: 'analysis_result') Map<String, dynamic> get analysisResult;@JsonKey(name: 'image_url') String? get imageUrl;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'sync_status') SyncStatus get syncStatus;@JsonKey(name: 'deleted_at') DateTime? get deletedAt;
/// Create a copy of MoodAnalysisRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MoodAnalysisRecordCopyWith<MoodAnalysisRecord> get copyWith => _$MoodAnalysisRecordCopyWithImpl<MoodAnalysisRecord>(this as MoodAnalysisRecord, _$identity);

  /// Serializes this MoodAnalysisRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MoodAnalysisRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.moodScore, moodScore) || other.moodScore == moodScore)&&(identical(other.confidenceScore, confidenceScore) || other.confidenceScore == confidenceScore)&&const DeepCollectionEquality().equals(other.analysisResult, analysisResult)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,mood,moodScore,confidenceScore,const DeepCollectionEquality().hash(analysisResult),imageUrl,createdAt,updatedAt,syncStatus,deletedAt);

@override
String toString() {
  return 'MoodAnalysisRecord(id: $id, petId: $petId, mood: $mood, moodScore: $moodScore, confidenceScore: $confidenceScore, analysisResult: $analysisResult, imageUrl: $imageUrl, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class $MoodAnalysisRecordCopyWith<$Res>  {
  factory $MoodAnalysisRecordCopyWith(MoodAnalysisRecord value, $Res Function(MoodAnalysisRecord) _then) = _$MoodAnalysisRecordCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'pet_id') String petId, String mood,@JsonKey(name: 'mood_score') int? moodScore,@JsonKey(name: 'confidence_score') double? confidenceScore,@JsonKey(name: 'analysis_result') Map<String, dynamic> analysisResult,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'sync_status') SyncStatus syncStatus,@JsonKey(name: 'deleted_at') DateTime? deletedAt
});




}
/// @nodoc
class _$MoodAnalysisRecordCopyWithImpl<$Res>
    implements $MoodAnalysisRecordCopyWith<$Res> {
  _$MoodAnalysisRecordCopyWithImpl(this._self, this._then);

  final MoodAnalysisRecord _self;
  final $Res Function(MoodAnalysisRecord) _then;

/// Create a copy of MoodAnalysisRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? petId = null,Object? mood = null,Object? moodScore = freezed,Object? confidenceScore = freezed,Object? analysisResult = null,Object? imageUrl = freezed,Object? createdAt = null,Object? updatedAt = null,Object? syncStatus = null,Object? deletedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String,moodScore: freezed == moodScore ? _self.moodScore : moodScore // ignore: cast_nullable_to_non_nullable
as int?,confidenceScore: freezed == confidenceScore ? _self.confidenceScore : confidenceScore // ignore: cast_nullable_to_non_nullable
as double?,analysisResult: null == analysisResult ? _self.analysisResult : analysisResult // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MoodAnalysisRecord].
extension MoodAnalysisRecordPatterns on MoodAnalysisRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MoodAnalysisRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MoodAnalysisRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MoodAnalysisRecord value)  $default,){
final _that = this;
switch (_that) {
case _MoodAnalysisRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MoodAnalysisRecord value)?  $default,){
final _that = this;
switch (_that) {
case _MoodAnalysisRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'pet_id')  String petId,  String mood, @JsonKey(name: 'mood_score')  int? moodScore, @JsonKey(name: 'confidence_score')  double? confidenceScore, @JsonKey(name: 'analysis_result')  Map<String, dynamic> analysisResult, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MoodAnalysisRecord() when $default != null:
return $default(_that.id,_that.petId,_that.mood,_that.moodScore,_that.confidenceScore,_that.analysisResult,_that.imageUrl,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'pet_id')  String petId,  String mood, @JsonKey(name: 'mood_score')  int? moodScore, @JsonKey(name: 'confidence_score')  double? confidenceScore, @JsonKey(name: 'analysis_result')  Map<String, dynamic> analysisResult, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)  $default,) {final _that = this;
switch (_that) {
case _MoodAnalysisRecord():
return $default(_that.id,_that.petId,_that.mood,_that.moodScore,_that.confidenceScore,_that.analysisResult,_that.imageUrl,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'pet_id')  String petId,  String mood, @JsonKey(name: 'mood_score')  int? moodScore, @JsonKey(name: 'confidence_score')  double? confidenceScore, @JsonKey(name: 'analysis_result')  Map<String, dynamic> analysisResult, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)?  $default,) {final _that = this;
switch (_that) {
case _MoodAnalysisRecord() when $default != null:
return $default(_that.id,_that.petId,_that.mood,_that.moodScore,_that.confidenceScore,_that.analysisResult,_that.imageUrl,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MoodAnalysisRecord implements MoodAnalysisRecord {
  const _MoodAnalysisRecord({required this.id, @JsonKey(name: 'pet_id') required this.petId, required this.mood, @JsonKey(name: 'mood_score') this.moodScore, @JsonKey(name: 'confidence_score') this.confidenceScore, @JsonKey(name: 'analysis_result') required final  Map<String, dynamic> analysisResult, @JsonKey(name: 'image_url') this.imageUrl, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'sync_status') required this.syncStatus, @JsonKey(name: 'deleted_at') this.deletedAt}): _analysisResult = analysisResult;
  factory _MoodAnalysisRecord.fromJson(Map<String, dynamic> json) => _$MoodAnalysisRecordFromJson(json);

@override final  String id;
@override@JsonKey(name: 'pet_id') final  String petId;
@override final  String mood;
@override@JsonKey(name: 'mood_score') final  int? moodScore;
@override@JsonKey(name: 'confidence_score') final  double? confidenceScore;
 final  Map<String, dynamic> _analysisResult;
@override@JsonKey(name: 'analysis_result') Map<String, dynamic> get analysisResult {
  if (_analysisResult is EqualUnmodifiableMapView) return _analysisResult;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_analysisResult);
}

@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'sync_status') final  SyncStatus syncStatus;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;

/// Create a copy of MoodAnalysisRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MoodAnalysisRecordCopyWith<_MoodAnalysisRecord> get copyWith => __$MoodAnalysisRecordCopyWithImpl<_MoodAnalysisRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MoodAnalysisRecordToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MoodAnalysisRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.moodScore, moodScore) || other.moodScore == moodScore)&&(identical(other.confidenceScore, confidenceScore) || other.confidenceScore == confidenceScore)&&const DeepCollectionEquality().equals(other._analysisResult, _analysisResult)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,mood,moodScore,confidenceScore,const DeepCollectionEquality().hash(_analysisResult),imageUrl,createdAt,updatedAt,syncStatus,deletedAt);

@override
String toString() {
  return 'MoodAnalysisRecord(id: $id, petId: $petId, mood: $mood, moodScore: $moodScore, confidenceScore: $confidenceScore, analysisResult: $analysisResult, imageUrl: $imageUrl, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class _$MoodAnalysisRecordCopyWith<$Res> implements $MoodAnalysisRecordCopyWith<$Res> {
  factory _$MoodAnalysisRecordCopyWith(_MoodAnalysisRecord value, $Res Function(_MoodAnalysisRecord) _then) = __$MoodAnalysisRecordCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'pet_id') String petId, String mood,@JsonKey(name: 'mood_score') int? moodScore,@JsonKey(name: 'confidence_score') double? confidenceScore,@JsonKey(name: 'analysis_result') Map<String, dynamic> analysisResult,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'sync_status') SyncStatus syncStatus,@JsonKey(name: 'deleted_at') DateTime? deletedAt
});




}
/// @nodoc
class __$MoodAnalysisRecordCopyWithImpl<$Res>
    implements _$MoodAnalysisRecordCopyWith<$Res> {
  __$MoodAnalysisRecordCopyWithImpl(this._self, this._then);

  final _MoodAnalysisRecord _self;
  final $Res Function(_MoodAnalysisRecord) _then;

/// Create a copy of MoodAnalysisRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? petId = null,Object? mood = null,Object? moodScore = freezed,Object? confidenceScore = freezed,Object? analysisResult = null,Object? imageUrl = freezed,Object? createdAt = null,Object? updatedAt = null,Object? syncStatus = null,Object? deletedAt = freezed,}) {
  return _then(_MoodAnalysisRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String,moodScore: freezed == moodScore ? _self.moodScore : moodScore // ignore: cast_nullable_to_non_nullable
as int?,confidenceScore: freezed == confidenceScore ? _self.confidenceScore : confidenceScore // ignore: cast_nullable_to_non_nullable
as double?,analysisResult: null == analysisResult ? _self._analysisResult : analysisResult // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$FoodAnalysisRecord {

 String get id;@JsonKey(name: 'pet_id') String get petId;@JsonKey(name: 'product_name') String get productName;@JsonKey(name: 'food_score') int? get foodScore;@JsonKey(name: 'risk_level') String? get riskLevel;@JsonKey(name: 'analysis_result') Map<String, dynamic> get analysisResult;@JsonKey(name: 'image_url') String? get imageUrl;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'sync_status') SyncStatus get syncStatus;@JsonKey(name: 'deleted_at') DateTime? get deletedAt;
/// Create a copy of FoodAnalysisRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodAnalysisRecordCopyWith<FoodAnalysisRecord> get copyWith => _$FoodAnalysisRecordCopyWithImpl<FoodAnalysisRecord>(this as FoodAnalysisRecord, _$identity);

  /// Serializes this FoodAnalysisRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodAnalysisRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.foodScore, foodScore) || other.foodScore == foodScore)&&(identical(other.riskLevel, riskLevel) || other.riskLevel == riskLevel)&&const DeepCollectionEquality().equals(other.analysisResult, analysisResult)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,productName,foodScore,riskLevel,const DeepCollectionEquality().hash(analysisResult),imageUrl,createdAt,updatedAt,syncStatus,deletedAt);

@override
String toString() {
  return 'FoodAnalysisRecord(id: $id, petId: $petId, productName: $productName, foodScore: $foodScore, riskLevel: $riskLevel, analysisResult: $analysisResult, imageUrl: $imageUrl, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class $FoodAnalysisRecordCopyWith<$Res>  {
  factory $FoodAnalysisRecordCopyWith(FoodAnalysisRecord value, $Res Function(FoodAnalysisRecord) _then) = _$FoodAnalysisRecordCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'pet_id') String petId,@JsonKey(name: 'product_name') String productName,@JsonKey(name: 'food_score') int? foodScore,@JsonKey(name: 'risk_level') String? riskLevel,@JsonKey(name: 'analysis_result') Map<String, dynamic> analysisResult,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'sync_status') SyncStatus syncStatus,@JsonKey(name: 'deleted_at') DateTime? deletedAt
});




}
/// @nodoc
class _$FoodAnalysisRecordCopyWithImpl<$Res>
    implements $FoodAnalysisRecordCopyWith<$Res> {
  _$FoodAnalysisRecordCopyWithImpl(this._self, this._then);

  final FoodAnalysisRecord _self;
  final $Res Function(FoodAnalysisRecord) _then;

/// Create a copy of FoodAnalysisRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? petId = null,Object? productName = null,Object? foodScore = freezed,Object? riskLevel = freezed,Object? analysisResult = null,Object? imageUrl = freezed,Object? createdAt = null,Object? updatedAt = null,Object? syncStatus = null,Object? deletedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,foodScore: freezed == foodScore ? _self.foodScore : foodScore // ignore: cast_nullable_to_non_nullable
as int?,riskLevel: freezed == riskLevel ? _self.riskLevel : riskLevel // ignore: cast_nullable_to_non_nullable
as String?,analysisResult: null == analysisResult ? _self.analysisResult : analysisResult // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodAnalysisRecord].
extension FoodAnalysisRecordPatterns on FoodAnalysisRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodAnalysisRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodAnalysisRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodAnalysisRecord value)  $default,){
final _that = this;
switch (_that) {
case _FoodAnalysisRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodAnalysisRecord value)?  $default,){
final _that = this;
switch (_that) {
case _FoodAnalysisRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'pet_id')  String petId, @JsonKey(name: 'product_name')  String productName, @JsonKey(name: 'food_score')  int? foodScore, @JsonKey(name: 'risk_level')  String? riskLevel, @JsonKey(name: 'analysis_result')  Map<String, dynamic> analysisResult, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodAnalysisRecord() when $default != null:
return $default(_that.id,_that.petId,_that.productName,_that.foodScore,_that.riskLevel,_that.analysisResult,_that.imageUrl,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'pet_id')  String petId, @JsonKey(name: 'product_name')  String productName, @JsonKey(name: 'food_score')  int? foodScore, @JsonKey(name: 'risk_level')  String? riskLevel, @JsonKey(name: 'analysis_result')  Map<String, dynamic> analysisResult, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)  $default,) {final _that = this;
switch (_that) {
case _FoodAnalysisRecord():
return $default(_that.id,_that.petId,_that.productName,_that.foodScore,_that.riskLevel,_that.analysisResult,_that.imageUrl,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'pet_id')  String petId, @JsonKey(name: 'product_name')  String productName, @JsonKey(name: 'food_score')  int? foodScore, @JsonKey(name: 'risk_level')  String? riskLevel, @JsonKey(name: 'analysis_result')  Map<String, dynamic> analysisResult, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)?  $default,) {final _that = this;
switch (_that) {
case _FoodAnalysisRecord() when $default != null:
return $default(_that.id,_that.petId,_that.productName,_that.foodScore,_that.riskLevel,_that.analysisResult,_that.imageUrl,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodAnalysisRecord implements FoodAnalysisRecord {
  const _FoodAnalysisRecord({required this.id, @JsonKey(name: 'pet_id') required this.petId, @JsonKey(name: 'product_name') required this.productName, @JsonKey(name: 'food_score') this.foodScore, @JsonKey(name: 'risk_level') this.riskLevel, @JsonKey(name: 'analysis_result') required final  Map<String, dynamic> analysisResult, @JsonKey(name: 'image_url') this.imageUrl, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'sync_status') required this.syncStatus, @JsonKey(name: 'deleted_at') this.deletedAt}): _analysisResult = analysisResult;
  factory _FoodAnalysisRecord.fromJson(Map<String, dynamic> json) => _$FoodAnalysisRecordFromJson(json);

@override final  String id;
@override@JsonKey(name: 'pet_id') final  String petId;
@override@JsonKey(name: 'product_name') final  String productName;
@override@JsonKey(name: 'food_score') final  int? foodScore;
@override@JsonKey(name: 'risk_level') final  String? riskLevel;
 final  Map<String, dynamic> _analysisResult;
@override@JsonKey(name: 'analysis_result') Map<String, dynamic> get analysisResult {
  if (_analysisResult is EqualUnmodifiableMapView) return _analysisResult;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_analysisResult);
}

@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'sync_status') final  SyncStatus syncStatus;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;

/// Create a copy of FoodAnalysisRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodAnalysisRecordCopyWith<_FoodAnalysisRecord> get copyWith => __$FoodAnalysisRecordCopyWithImpl<_FoodAnalysisRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodAnalysisRecordToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodAnalysisRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.foodScore, foodScore) || other.foodScore == foodScore)&&(identical(other.riskLevel, riskLevel) || other.riskLevel == riskLevel)&&const DeepCollectionEquality().equals(other._analysisResult, _analysisResult)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,productName,foodScore,riskLevel,const DeepCollectionEquality().hash(_analysisResult),imageUrl,createdAt,updatedAt,syncStatus,deletedAt);

@override
String toString() {
  return 'FoodAnalysisRecord(id: $id, petId: $petId, productName: $productName, foodScore: $foodScore, riskLevel: $riskLevel, analysisResult: $analysisResult, imageUrl: $imageUrl, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class _$FoodAnalysisRecordCopyWith<$Res> implements $FoodAnalysisRecordCopyWith<$Res> {
  factory _$FoodAnalysisRecordCopyWith(_FoodAnalysisRecord value, $Res Function(_FoodAnalysisRecord) _then) = __$FoodAnalysisRecordCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'pet_id') String petId,@JsonKey(name: 'product_name') String productName,@JsonKey(name: 'food_score') int? foodScore,@JsonKey(name: 'risk_level') String? riskLevel,@JsonKey(name: 'analysis_result') Map<String, dynamic> analysisResult,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'sync_status') SyncStatus syncStatus,@JsonKey(name: 'deleted_at') DateTime? deletedAt
});




}
/// @nodoc
class __$FoodAnalysisRecordCopyWithImpl<$Res>
    implements _$FoodAnalysisRecordCopyWith<$Res> {
  __$FoodAnalysisRecordCopyWithImpl(this._self, this._then);

  final _FoodAnalysisRecord _self;
  final $Res Function(_FoodAnalysisRecord) _then;

/// Create a copy of FoodAnalysisRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? petId = null,Object? productName = null,Object? foodScore = freezed,Object? riskLevel = freezed,Object? analysisResult = null,Object? imageUrl = freezed,Object? createdAt = null,Object? updatedAt = null,Object? syncStatus = null,Object? deletedAt = freezed,}) {
  return _then(_FoodAnalysisRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,foodScore: freezed == foodScore ? _self.foodScore : foodScore // ignore: cast_nullable_to_non_nullable
as int?,riskLevel: freezed == riskLevel ? _self.riskLevel : riskLevel // ignore: cast_nullable_to_non_nullable
as String?,analysisResult: null == analysisResult ? _self._analysisResult : analysisResult // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
