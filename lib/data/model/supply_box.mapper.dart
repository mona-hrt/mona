// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'supply_box.dart';

class SupplyBoxMapper extends ClassMapperBase<SupplyBox> {
  SupplyBoxMapper._();

  static SupplyBoxMapper? _instance;
  static SupplyBoxMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = SupplyBoxMapper._());
      MapperContainer.globals.useAll([DecimalStringMapper()]);
    }
    return _instance!;
  }

  @override
  final String id = 'SupplyBox';

  static Decimal _$total(SupplyBox v) => v.total;
  static const Field<SupplyBox, Decimal> _f$total = Field('total', _$total);
  static Decimal _$used(SupplyBox v) => v.used;
  static const Field<SupplyBox, Decimal> _f$used = Field(
    'used',
    _$used,
    opt: true,
  );

  @override
  final MappableFields<SupplyBox> fields = const {
    #total: _f$total,
    #used: _f$used,
  };

  static SupplyBox _instantiate(DecodingData data) {
    return SupplyBox(total: data.dec(_f$total), used: data.dec(_f$used));
  }

  @override
  final Function instantiate = _instantiate;

  static SupplyBox fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<SupplyBox>(map);
  }

  static SupplyBox fromJson(String json) {
    return ensureInitialized().decodeJson<SupplyBox>(json);
  }
}

mixin SupplyBoxMappable {
  String toJson() {
    return SupplyBoxMapper.ensureInitialized().encodeJson<SupplyBox>(
      this as SupplyBox,
    );
  }

  Map<String, dynamic> toMap() {
    return SupplyBoxMapper.ensureInitialized().encodeMap<SupplyBox>(
      this as SupplyBox,
    );
  }

  SupplyBoxCopyWith<SupplyBox, SupplyBox, SupplyBox> get copyWith =>
      _SupplyBoxCopyWithImpl<SupplyBox, SupplyBox>(
        this as SupplyBox,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return SupplyBoxMapper.ensureInitialized().stringifyValue(
      this as SupplyBox,
    );
  }

  @override
  bool operator ==(Object other) {
    return SupplyBoxMapper.ensureInitialized().equalsValue(
      this as SupplyBox,
      other,
    );
  }

  @override
  int get hashCode {
    return SupplyBoxMapper.ensureInitialized().hashValue(this as SupplyBox);
  }
}

extension SupplyBoxValueCopy<$R, $Out> on ObjectCopyWith<$R, SupplyBox, $Out> {
  SupplyBoxCopyWith<$R, SupplyBox, $Out> get $asSupplyBox =>
      $base.as((v, t, t2) => _SupplyBoxCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class SupplyBoxCopyWith<$R, $In extends SupplyBox, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({Decimal? total, Decimal? used});
  SupplyBoxCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _SupplyBoxCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, SupplyBox, $Out>
    implements SupplyBoxCopyWith<$R, SupplyBox, $Out> {
  _SupplyBoxCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<SupplyBox> $mapper =
      SupplyBoxMapper.ensureInitialized();
  @override
  $R call({Decimal? total, Object? used = $none}) => $apply(
        FieldCopyWithData({
          if (total != null) #total: total,
          if (used != $none) #used: used,
        }),
      );
  @override
  SupplyBox $make(CopyWithData data) => SupplyBox(
        total: data.get(#total, or: $value.total),
        used: data.get(#used, or: $value.used),
      );

  @override
  SupplyBoxCopyWith<$R2, SupplyBox, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) =>
      _SupplyBoxCopyWithImpl<$R2, $Out2>($value, $cast, t);
}
