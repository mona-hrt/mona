// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'dead_space_choice.dart';

class DeadSpaceChoiceMapper extends EnumMapper<DeadSpaceChoice> {
  DeadSpaceChoiceMapper._();

  static DeadSpaceChoiceMapper? _instance;
  static DeadSpaceChoiceMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = DeadSpaceChoiceMapper._());
    }
    return _instance!;
  }

  static DeadSpaceChoice fromValue(dynamic value) {
    ensureInitialized();
    return MapperContainer.globals.fromValue(value);
  }

  @override
  DeadSpaceChoice decode(dynamic value) {
    switch (value) {
      case r'deduced':
        return DeadSpaceChoice.deduced;
      case r'none':
        return DeadSpaceChoice.none;
      case r'standard':
        return DeadSpaceChoice.standard;
      case r'lowDeadSpaceSyringe':
        return DeadSpaceChoice.lowDeadSpaceSyringe;
      case r'lowDeadSpaceNeedle':
        return DeadSpaceChoice.lowDeadSpaceNeedle;
      case r'fixedNeedle':
        return DeadSpaceChoice.fixedNeedle;
      case r'custom':
        return DeadSpaceChoice.custom;
      default:
        throw MapperException.unknownEnumValue(value);
    }
  }

  @override
  dynamic encode(DeadSpaceChoice self) {
    switch (self) {
      case DeadSpaceChoice.deduced:
        return r'deduced';
      case DeadSpaceChoice.none:
        return r'none';
      case DeadSpaceChoice.standard:
        return r'standard';
      case DeadSpaceChoice.lowDeadSpaceSyringe:
        return r'lowDeadSpaceSyringe';
      case DeadSpaceChoice.lowDeadSpaceNeedle:
        return r'lowDeadSpaceNeedle';
      case DeadSpaceChoice.fixedNeedle:
        return r'fixedNeedle';
      case DeadSpaceChoice.custom:
        return r'custom';
    }
  }
}

extension DeadSpaceChoiceMapperExtension on DeadSpaceChoice {
  String toValue() {
    DeadSpaceChoiceMapper.ensureInitialized();
    return MapperContainer.globals.toValue<DeadSpaceChoice>(this) as String;
  }
}
