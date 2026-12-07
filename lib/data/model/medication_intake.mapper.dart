// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'medication_intake.dart';

class MedicationIntakeMapper extends ClassMapperBase<MedicationIntake> {
  MedicationIntakeMapper._();

  static MedicationIntakeMapper? _instance;
  static MedicationIntakeMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = MedicationIntakeMapper._());
      MapperContainer.globals.useAll([
        DecimalStringMapper(),
        TimeOfDayMapper(),
        DateStringMapper(),
      ]);
      DeadSpaceMapper.ensureInitialized();
      MoleculeMapper.ensureInitialized();
      AdministrationRouteMapper.ensureInitialized();
      EsterMapper.ensureInitialized();
      PlacementMapper.ensureInitialized();
      DosingBasisMapper.ensureInitialized();
      InjectionTypeMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'MedicationIntake';

  static int _$id(MedicationIntake v) => v.id;
  static const Field<MedicationIntake, int> _f$id = Field(
    'id',
    _$id,
    opt: true,
  );
  static TimeOfDay? _$scheduledTime(MedicationIntake v) => v.scheduledTime;
  static const Field<MedicationIntake, TimeOfDay> _f$scheduledTime = Field(
    'scheduledTime',
    _$scheduledTime,
    opt: true,
  );
  static Date? _$scheduledDate(MedicationIntake v) => v.scheduledDate;
  static const Field<MedicationIntake, Date> _f$scheduledDate = Field(
    'scheduledDate',
    _$scheduledDate,
    opt: true,
  );
  static Decimal _$takenDose(MedicationIntake v) => v.takenDose;
  static const Field<MedicationIntake, Decimal> _f$takenDose = Field(
    'takenDose',
    _$takenDose,
  );
  static Decimal? _$wastedAmount(MedicationIntake v) => v.wastedAmount;
  static const Field<MedicationIntake, Decimal> _f$wastedAmount = Field(
    'wastedAmount',
    _$wastedAmount,
    opt: true,
  );
  static DeadSpace? _$deadSpace(MedicationIntake v) => v.deadSpace;
  static const Field<MedicationIntake, DeadSpace> _f$deadSpace = Field(
    'deadSpace',
    _$deadSpace,
    opt: true,
    hook: JsonStringHook(),
  );
  static DateTime? _$takenDateTime(MedicationIntake v) => v.takenDateTime;
  static const Field<MedicationIntake, DateTime> _f$takenDateTime = Field(
    'takenDateTime',
    _$takenDateTime,
    opt: true,
  );
  static String? _$takenTimeZone(MedicationIntake v) => v.takenTimeZone;
  static const Field<MedicationIntake, String> _f$takenTimeZone = Field(
    'takenTimeZone',
    _$takenTimeZone,
    opt: true,
  );
  static int? _$scheduleId(MedicationIntake v) => v.scheduleId;
  static const Field<MedicationIntake, int> _f$scheduleId = Field(
    'scheduleId',
    _$scheduleId,
    opt: true,
  );
  static Molecule _$molecule(MedicationIntake v) => v.molecule;
  static const Field<MedicationIntake, Molecule> _f$molecule = Field(
    'molecule',
    _$molecule,
    hook: JsonStringHook(),
  );
  static AdministrationRoute _$administrationRoute(MedicationIntake v) =>
      v.administrationRoute;
  static const Field<MedicationIntake, AdministrationRoute>
      _f$administrationRoute =
      Field('administrationRoute', _$administrationRoute);
  static Ester? _$ester(MedicationIntake v) => v.ester;
  static const Field<MedicationIntake, Ester> _f$ester = Field(
    'ester',
    _$ester,
    opt: true,
  );
  static int? _$medicationSupplyItemId(MedicationIntake v) =>
      v.medicationSupplyItemId;
  static const Field<MedicationIntake, int> _f$medicationSupplyItemId = Field(
    'medicationSupplyItemId',
    _$medicationSupplyItemId,
    opt: true,
  );
  static List<int> _$consumableSupplyItemIds(MedicationIntake v) =>
      v.consumableSupplyItemIds;
  static const Field<MedicationIntake, List<int>> _f$consumableSupplyItemIds =
      Field(
    'consumableSupplyItemIds',
    _$consumableSupplyItemIds,
    opt: true,
    def: const [],
    hook: JsonStringHook(),
  );
  static String? _$notes(MedicationIntake v) => v.notes;
  static const Field<MedicationIntake, String> _f$notes = Field(
    'notes',
    _$notes,
    opt: true,
  );
  static List<Placement> _$placements(MedicationIntake v) => v.placements;
  static const Field<MedicationIntake, List<Placement>> _f$placements = Field(
    'placements',
    _$placements,
    opt: true,
    def: const [],
    hook: JsonStringHook(),
  );
  static DosingBasis _$dosingBasis(MedicationIntake v) => v.dosingBasis;
  static const Field<MedicationIntake, DosingBasis> _f$dosingBasis = Field(
    'dosingBasis',
    _$dosingBasis,
  );
  static InjectionType? _$injectionType(MedicationIntake v) => v.injectionType;
  static const Field<MedicationIntake, InjectionType> _f$injectionType = Field(
    'injectionType',
    _$injectionType,
    opt: true,
  );

  @override
  final MappableFields<MedicationIntake> fields = const {
    #id: _f$id,
    #scheduledTime: _f$scheduledTime,
    #scheduledDate: _f$scheduledDate,
    #takenDose: _f$takenDose,
    #wastedAmount: _f$wastedAmount,
    #deadSpace: _f$deadSpace,
    #takenDateTime: _f$takenDateTime,
    #takenTimeZone: _f$takenTimeZone,
    #scheduleId: _f$scheduleId,
    #molecule: _f$molecule,
    #administrationRoute: _f$administrationRoute,
    #ester: _f$ester,
    #medicationSupplyItemId: _f$medicationSupplyItemId,
    #consumableSupplyItemIds: _f$consumableSupplyItemIds,
    #notes: _f$notes,
    #placements: _f$placements,
    #dosingBasis: _f$dosingBasis,
    #injectionType: _f$injectionType,
  };

  static MedicationIntake _instantiate(DecodingData data) {
    return MedicationIntake(
      id: data.dec(_f$id),
      scheduledTime: data.dec(_f$scheduledTime),
      scheduledDate: data.dec(_f$scheduledDate),
      takenDose: data.dec(_f$takenDose),
      wastedAmount: data.dec(_f$wastedAmount),
      deadSpace: data.dec(_f$deadSpace),
      takenDateTime: data.dec(_f$takenDateTime),
      takenTimeZone: data.dec(_f$takenTimeZone),
      scheduleId: data.dec(_f$scheduleId),
      molecule: data.dec(_f$molecule),
      administrationRoute: data.dec(_f$administrationRoute),
      ester: data.dec(_f$ester),
      medicationSupplyItemId: data.dec(_f$medicationSupplyItemId),
      consumableSupplyItemIds: data.dec(_f$consumableSupplyItemIds),
      notes: data.dec(_f$notes),
      placements: data.dec(_f$placements),
      dosingBasis: data.dec(_f$dosingBasis),
      injectionType: data.dec(_f$injectionType),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static MedicationIntake fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<MedicationIntake>(map);
  }

  static MedicationIntake fromJson(String json) {
    return ensureInitialized().decodeJson<MedicationIntake>(json);
  }
}

mixin MedicationIntakeMappable {
  String toJson() {
    return MedicationIntakeMapper.ensureInitialized()
        .encodeJson<MedicationIntake>(this as MedicationIntake);
  }

  Map<String, dynamic> toMap() {
    return MedicationIntakeMapper.ensureInitialized()
        .encodeMap<MedicationIntake>(this as MedicationIntake);
  }

  MedicationIntakeCopyWith<MedicationIntake, MedicationIntake, MedicationIntake>
      get copyWith =>
          _MedicationIntakeCopyWithImpl<MedicationIntake, MedicationIntake>(
            this as MedicationIntake,
            $identity,
            $identity,
          );
  @override
  String toString() {
    return MedicationIntakeMapper.ensureInitialized().stringifyValue(
      this as MedicationIntake,
    );
  }

  @override
  bool operator ==(Object other) {
    return MedicationIntakeMapper.ensureInitialized().equalsValue(
      this as MedicationIntake,
      other,
    );
  }

  @override
  int get hashCode {
    return MedicationIntakeMapper.ensureInitialized().hashValue(
      this as MedicationIntake,
    );
  }
}

extension MedicationIntakeValueCopy<$R, $Out>
    on ObjectCopyWith<$R, MedicationIntake, $Out> {
  MedicationIntakeCopyWith<$R, MedicationIntake, $Out>
      get $asMedicationIntake => $base
          .as((v, t, t2) => _MedicationIntakeCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class MedicationIntakeCopyWith<$R, $In extends MedicationIntake, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  DeadSpaceCopyWith<$R, DeadSpace, DeadSpace>? get deadSpace;
  MoleculeCopyWith<$R, Molecule, Molecule> get molecule;
  ListCopyWith<$R, int, ObjectCopyWith<$R, int, int>>
      get consumableSupplyItemIds;
  ListCopyWith<$R, Placement, PlacementCopyWith<$R, Placement, Placement>>
      get placements;
  $R call({
    int? id,
    TimeOfDay? scheduledTime,
    Date? scheduledDate,
    Decimal? takenDose,
    Decimal? wastedAmount,
    DeadSpace? deadSpace,
    DateTime? takenDateTime,
    String? takenTimeZone,
    int? scheduleId,
    Molecule? molecule,
    AdministrationRoute? administrationRoute,
    Ester? ester,
    int? medicationSupplyItemId,
    List<int>? consumableSupplyItemIds,
    String? notes,
    List<Placement>? placements,
    DosingBasis? dosingBasis,
    InjectionType? injectionType,
  });
  MedicationIntakeCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _MedicationIntakeCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, MedicationIntake, $Out>
    implements MedicationIntakeCopyWith<$R, MedicationIntake, $Out> {
  _MedicationIntakeCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<MedicationIntake> $mapper =
      MedicationIntakeMapper.ensureInitialized();
  @override
  DeadSpaceCopyWith<$R, DeadSpace, DeadSpace>? get deadSpace =>
      $value.deadSpace?.copyWith.$chain((v) => call(deadSpace: v));
  @override
  MoleculeCopyWith<$R, Molecule, Molecule> get molecule =>
      $value.molecule.copyWith.$chain((v) => call(molecule: v));
  @override
  ListCopyWith<$R, int, ObjectCopyWith<$R, int, int>>
      get consumableSupplyItemIds => ListCopyWith(
            $value.consumableSupplyItemIds,
            (v, t) => ObjectCopyWith(v, $identity, t),
            (v) => call(consumableSupplyItemIds: v),
          );
  @override
  ListCopyWith<$R, Placement, PlacementCopyWith<$R, Placement, Placement>>
      get placements => ListCopyWith(
            $value.placements,
            (v, t) => v.copyWith.$chain(t),
            (v) => call(placements: v),
          );
  @override
  $R call({
    Object? id = $none,
    Object? scheduledTime = $none,
    Object? scheduledDate = $none,
    Decimal? takenDose,
    Object? wastedAmount = $none,
    Object? deadSpace = $none,
    Object? takenDateTime = $none,
    Object? takenTimeZone = $none,
    Object? scheduleId = $none,
    Molecule? molecule,
    AdministrationRoute? administrationRoute,
    Object? ester = $none,
    Object? medicationSupplyItemId = $none,
    List<int>? consumableSupplyItemIds,
    Object? notes = $none,
    List<Placement>? placements,
    DosingBasis? dosingBasis,
    Object? injectionType = $none,
  }) =>
      $apply(
        FieldCopyWithData({
          if (id != $none) #id: id,
          if (scheduledTime != $none) #scheduledTime: scheduledTime,
          if (scheduledDate != $none) #scheduledDate: scheduledDate,
          if (takenDose != null) #takenDose: takenDose,
          if (wastedAmount != $none) #wastedAmount: wastedAmount,
          if (deadSpace != $none) #deadSpace: deadSpace,
          if (takenDateTime != $none) #takenDateTime: takenDateTime,
          if (takenTimeZone != $none) #takenTimeZone: takenTimeZone,
          if (scheduleId != $none) #scheduleId: scheduleId,
          if (molecule != null) #molecule: molecule,
          if (administrationRoute != null)
            #administrationRoute: administrationRoute,
          if (ester != $none) #ester: ester,
          if (medicationSupplyItemId != $none)
            #medicationSupplyItemId: medicationSupplyItemId,
          if (consumableSupplyItemIds != null)
            #consumableSupplyItemIds: consumableSupplyItemIds,
          if (notes != $none) #notes: notes,
          if (placements != null) #placements: placements,
          if (dosingBasis != null) #dosingBasis: dosingBasis,
          if (injectionType != $none) #injectionType: injectionType,
        }),
      );
  @override
  MedicationIntake $make(CopyWithData data) => MedicationIntake(
        id: data.get(#id, or: $value.id),
        scheduledTime: data.get(#scheduledTime, or: $value.scheduledTime),
        scheduledDate: data.get(#scheduledDate, or: $value.scheduledDate),
        takenDose: data.get(#takenDose, or: $value.takenDose),
        wastedAmount: data.get(#wastedAmount, or: $value.wastedAmount),
        deadSpace: data.get(#deadSpace, or: $value.deadSpace),
        takenDateTime: data.get(#takenDateTime, or: $value.takenDateTime),
        takenTimeZone: data.get(#takenTimeZone, or: $value.takenTimeZone),
        scheduleId: data.get(#scheduleId, or: $value.scheduleId),
        molecule: data.get(#molecule, or: $value.molecule),
        administrationRoute: data.get(
          #administrationRoute,
          or: $value.administrationRoute,
        ),
        ester: data.get(#ester, or: $value.ester),
        medicationSupplyItemId: data.get(
          #medicationSupplyItemId,
          or: $value.medicationSupplyItemId,
        ),
        consumableSupplyItemIds: data.get(
          #consumableSupplyItemIds,
          or: $value.consumableSupplyItemIds,
        ),
        notes: data.get(#notes, or: $value.notes),
        placements: data.get(#placements, or: $value.placements),
        dosingBasis: data.get(#dosingBasis, or: $value.dosingBasis),
        injectionType: data.get(#injectionType, or: $value.injectionType),
      );

  @override
  MedicationIntakeCopyWith<$R2, MedicationIntake, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) =>
      _MedicationIntakeCopyWithImpl<$R2, $Out2>($value, $cast, t);
}
