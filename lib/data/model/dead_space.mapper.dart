// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'dead_space.dart';

class DeadSpacePresetMapper extends EnumMapper<DeadSpacePreset> {
  DeadSpacePresetMapper._();

  static DeadSpacePresetMapper? _instance;
  static DeadSpacePresetMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = DeadSpacePresetMapper._());
    }
    return _instance!;
  }

  static DeadSpacePreset fromValue(dynamic value) {
    ensureInitialized();
    return MapperContainer.globals.fromValue(value);
  }

  @override
  DeadSpacePreset decode(dynamic value) {
    switch (value) {
      case r'standard':
        return DeadSpacePreset.standard;
      case r'lowDeadSpaceSyringe':
        return DeadSpacePreset.lowDeadSpaceSyringe;
      case r'lowDeadSpaceNeedle':
        return DeadSpacePreset.lowDeadSpaceNeedle;
      case r'fixedNeedle':
        return DeadSpacePreset.fixedNeedle;
      default:
        throw MapperException.unknownEnumValue(value);
    }
  }

  @override
  dynamic encode(DeadSpacePreset self) {
    switch (self) {
      case DeadSpacePreset.standard:
        return r'standard';
      case DeadSpacePreset.lowDeadSpaceSyringe:
        return r'lowDeadSpaceSyringe';
      case DeadSpacePreset.lowDeadSpaceNeedle:
        return r'lowDeadSpaceNeedle';
      case DeadSpacePreset.fixedNeedle:
        return r'fixedNeedle';
    }
  }
}

extension DeadSpacePresetMapperExtension on DeadSpacePreset {
  String toValue() {
    DeadSpacePresetMapper.ensureInitialized();
    return MapperContainer.globals.toValue<DeadSpacePreset>(this) as String;
  }
}

class DeadSpaceMapper extends ClassMapperBase<DeadSpace> {
  DeadSpaceMapper._();

  static DeadSpaceMapper? _instance;
  static DeadSpaceMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = DeadSpaceMapper._());
      PresetDeadSpaceMapper.ensureInitialized();
      CustomDeadSpaceMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'DeadSpace';

  @override
  final MappableFields<DeadSpace> fields = const {};

  static DeadSpace _instantiate(DecodingData data) {
    throw MapperException.missingSubclass(
      'DeadSpace',
      'type',
      '${data.value['type']}',
    );
  }

  @override
  final Function instantiate = _instantiate;

  static DeadSpace fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<DeadSpace>(map);
  }

  static DeadSpace fromJson(String json) {
    return ensureInitialized().decodeJson<DeadSpace>(json);
  }
}

mixin DeadSpaceMappable {
  String toJson();
  Map<String, dynamic> toMap();
  DeadSpaceCopyWith<DeadSpace, DeadSpace, DeadSpace> get copyWith;
}

abstract class DeadSpaceCopyWith<$R, $In extends DeadSpace, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call();
  DeadSpaceCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class PresetDeadSpaceMapper extends SubClassMapperBase<PresetDeadSpace> {
  PresetDeadSpaceMapper._();

  static PresetDeadSpaceMapper? _instance;
  static PresetDeadSpaceMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = PresetDeadSpaceMapper._());
      DeadSpaceMapper.ensureInitialized().addSubMapper(_instance!);
      DeadSpacePresetMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PresetDeadSpace';

  static DeadSpacePreset _$preset(PresetDeadSpace v) => v.preset;
  static const Field<PresetDeadSpace, DeadSpacePreset> _f$preset = Field(
    'preset',
    _$preset,
  );

  @override
  final MappableFields<PresetDeadSpace> fields = const {#preset: _f$preset};

  @override
  final String discriminatorKey = 'type';
  @override
  final dynamic discriminatorValue = 'preset';
  @override
  late final ClassMapperBase superMapper = DeadSpaceMapper.ensureInitialized();

  static PresetDeadSpace _instantiate(DecodingData data) {
    return PresetDeadSpace(data.dec(_f$preset));
  }

  @override
  final Function instantiate = _instantiate;

  static PresetDeadSpace fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PresetDeadSpace>(map);
  }

  static PresetDeadSpace fromJson(String json) {
    return ensureInitialized().decodeJson<PresetDeadSpace>(json);
  }
}

mixin PresetDeadSpaceMappable {
  String toJson() {
    return PresetDeadSpaceMapper.ensureInitialized()
        .encodeJson<PresetDeadSpace>(this as PresetDeadSpace);
  }

  Map<String, dynamic> toMap() {
    return PresetDeadSpaceMapper.ensureInitialized().encodeMap<PresetDeadSpace>(
      this as PresetDeadSpace,
    );
  }

  PresetDeadSpaceCopyWith<PresetDeadSpace, PresetDeadSpace, PresetDeadSpace>
      get copyWith =>
          _PresetDeadSpaceCopyWithImpl<PresetDeadSpace, PresetDeadSpace>(
            this as PresetDeadSpace,
            $identity,
            $identity,
          );
  @override
  String toString() {
    return PresetDeadSpaceMapper.ensureInitialized().stringifyValue(
      this as PresetDeadSpace,
    );
  }

  @override
  bool operator ==(Object other) {
    return PresetDeadSpaceMapper.ensureInitialized().equalsValue(
      this as PresetDeadSpace,
      other,
    );
  }

  @override
  int get hashCode {
    return PresetDeadSpaceMapper.ensureInitialized().hashValue(
      this as PresetDeadSpace,
    );
  }
}

extension PresetDeadSpaceValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PresetDeadSpace, $Out> {
  PresetDeadSpaceCopyWith<$R, PresetDeadSpace, $Out> get $asPresetDeadSpace =>
      $base.as((v, t, t2) => _PresetDeadSpaceCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class PresetDeadSpaceCopyWith<$R, $In extends PresetDeadSpace, $Out>
    implements DeadSpaceCopyWith<$R, $In, $Out> {
  @override
  $R call({DeadSpacePreset? preset});
  PresetDeadSpaceCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _PresetDeadSpaceCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PresetDeadSpace, $Out>
    implements PresetDeadSpaceCopyWith<$R, PresetDeadSpace, $Out> {
  _PresetDeadSpaceCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PresetDeadSpace> $mapper =
      PresetDeadSpaceMapper.ensureInitialized();
  @override
  $R call({DeadSpacePreset? preset}) =>
      $apply(FieldCopyWithData({if (preset != null) #preset: preset}));
  @override
  PresetDeadSpace $make(CopyWithData data) =>
      PresetDeadSpace(data.get(#preset, or: $value.preset));

  @override
  PresetDeadSpaceCopyWith<$R2, PresetDeadSpace, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) =>
      _PresetDeadSpaceCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

class CustomDeadSpaceMapper extends SubClassMapperBase<CustomDeadSpace> {
  CustomDeadSpaceMapper._();

  static CustomDeadSpaceMapper? _instance;
  static CustomDeadSpaceMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = CustomDeadSpaceMapper._());
      DeadSpaceMapper.ensureInitialized().addSubMapper(_instance!);
      MapperContainer.globals.useAll([DecimalStringMapper()]);
    }
    return _instance!;
  }

  @override
  final String id = 'CustomDeadSpace';

  static Decimal _$value(CustomDeadSpace v) => v.value;
  static const Field<CustomDeadSpace, Decimal> _f$value = Field(
    'value',
    _$value,
  );

  @override
  final MappableFields<CustomDeadSpace> fields = const {#value: _f$value};

  @override
  final String discriminatorKey = 'type';
  @override
  final dynamic discriminatorValue = 'custom';
  @override
  late final ClassMapperBase superMapper = DeadSpaceMapper.ensureInitialized();

  static CustomDeadSpace _instantiate(DecodingData data) {
    return CustomDeadSpace(data.dec(_f$value));
  }

  @override
  final Function instantiate = _instantiate;

  static CustomDeadSpace fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<CustomDeadSpace>(map);
  }

  static CustomDeadSpace fromJson(String json) {
    return ensureInitialized().decodeJson<CustomDeadSpace>(json);
  }
}

mixin CustomDeadSpaceMappable {
  String toJson() {
    return CustomDeadSpaceMapper.ensureInitialized()
        .encodeJson<CustomDeadSpace>(this as CustomDeadSpace);
  }

  Map<String, dynamic> toMap() {
    return CustomDeadSpaceMapper.ensureInitialized().encodeMap<CustomDeadSpace>(
      this as CustomDeadSpace,
    );
  }

  CustomDeadSpaceCopyWith<CustomDeadSpace, CustomDeadSpace, CustomDeadSpace>
      get copyWith =>
          _CustomDeadSpaceCopyWithImpl<CustomDeadSpace, CustomDeadSpace>(
            this as CustomDeadSpace,
            $identity,
            $identity,
          );
  @override
  String toString() {
    return CustomDeadSpaceMapper.ensureInitialized().stringifyValue(
      this as CustomDeadSpace,
    );
  }

  @override
  bool operator ==(Object other) {
    return CustomDeadSpaceMapper.ensureInitialized().equalsValue(
      this as CustomDeadSpace,
      other,
    );
  }

  @override
  int get hashCode {
    return CustomDeadSpaceMapper.ensureInitialized().hashValue(
      this as CustomDeadSpace,
    );
  }
}

extension CustomDeadSpaceValueCopy<$R, $Out>
    on ObjectCopyWith<$R, CustomDeadSpace, $Out> {
  CustomDeadSpaceCopyWith<$R, CustomDeadSpace, $Out> get $asCustomDeadSpace =>
      $base.as((v, t, t2) => _CustomDeadSpaceCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class CustomDeadSpaceCopyWith<$R, $In extends CustomDeadSpace, $Out>
    implements DeadSpaceCopyWith<$R, $In, $Out> {
  @override
  $R call({Decimal? value});
  CustomDeadSpaceCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _CustomDeadSpaceCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, CustomDeadSpace, $Out>
    implements CustomDeadSpaceCopyWith<$R, CustomDeadSpace, $Out> {
  _CustomDeadSpaceCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<CustomDeadSpace> $mapper =
      CustomDeadSpaceMapper.ensureInitialized();
  @override
  $R call({Decimal? value}) =>
      $apply(FieldCopyWithData({if (value != null) #value: value}));
  @override
  CustomDeadSpace $make(CopyWithData data) =>
      CustomDeadSpace(data.get(#value, or: $value.value));

  @override
  CustomDeadSpaceCopyWith<$R2, CustomDeadSpace, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) =>
      _CustomDeadSpaceCopyWithImpl<$R2, $Out2>($value, $cast, t);
}
