///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'translations.g.dart';

// Path: <root>
class TranslationsGa extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsGa(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.ga,
              overrides: overrides ?? {},
              cardinalResolver: cardinalResolver,
              ordinalResolver: ordinalResolver,
            ),
        super(
            cardinalResolver: cardinalResolver,
            ordinalResolver: ordinalResolver) {
    super.$meta.setFlatMapFunction(
        $meta.getTranslation); // copy base translations to super.$meta
    $meta.setFlatMapFunction(_flatMapFunction);
  }

  /// Metadata for the translations of <ga>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsGa _root = this; // ignore: unused_field

  @override
  TranslationsGa $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsGa(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appTitle => 'Mona';
  @override
  String get nav_home => 'Mona';
  @override
  String get nav_intakes => 'Iontógálacha';
  @override
  String get nav_levels => 'Leibhéil';
  @override
  String get nav_supplies => 'Soláthairtí';
  @override
  String get takeAnIntake => 'Tóg iontógáil';
  @override
  String get addAnItem => 'Cuir earra leis';
  @override
  String get empty_home => 'Ar dtús, cuir sceideal i Socruithe';
  @override
  String get allDone => 'Déanta go léir!';
  @override
  String get noIntakesDue => 'Níl aon iontógáil le thógáil inniu';
  @override
  String get upcoming => 'Atá le teacht';
  @override
  String get asNeeded => 'Mar atá de dhíth';
  @override
  String get taken => 'Tógtha';
  @override
  String get yesterday => 'inné';
  @override
  String get tomorrow => 'amárach';
  @override
  String get lastTaken => 'Tógadh is déanaí';
  @override
  String get neverTakenYet => 'Ní thógtar fós';
  @override
  String get scheduleFrequencyDaily => 'Laethúil';
  @override
  String get scheduleFrequencyDailyDescription => 'Gach lá, ag amanna sonracha';
  @override
  String get scheduleFrequencyInterval => 'Eatramh';
  @override
  String get scheduleFrequencyIntervalDescription => 'Gach cúpla lá';
  @override
  String get scheduleFrequencyWeekly => 'Seachtainiúil';
  @override
  String get scheduleFrequencyWeeklyDescription =>
      'Laethanta áirithe sa tseachtain';
  @override
  String get scheduleFrequencyMonthly => 'Míosúil';
  @override
  String get scheduleFrequencyMonthlyDescription => 'An lá céanna gach mí';
  @override
  String get scheduleFrequencyAsNeeded => 'Mar atá de dhíth';
  @override
  String get scheduleFrequencyAsNeededDescription => 'Gan sceideal socraithe';
  @override
  String get newUpdateAvailable => 'Tá uasdátú nua ar fáil!';
  @override
  String get goToSettings => 'Téigh go Socruithe';
  @override
  String get settingsTitle => 'Socruithe';
  @override
  String get notifications => 'Fógraí';
  @override
  String get schedulesAndNotifications => 'Sceidil ⁊ fógraí';
  @override
  String get general => 'Ginearálta';
  @override
  String get schedules => 'Sceidil';
  @override
  String get noSchedules => 'Gan sceideal ar bith';
  @override
  String get language => 'Teanga';
  @override
  String get languageFollowDevice => 'Lean le teanga an ghléis';
  @override
  String get enableNotifications => 'Cumasaigh fógraí';
  @override
  String get enableNotificationsDescription => 'Seol meabhruithe';
  @override
  String get anchorToLastIntake =>
      'Athríomh bunaithe ar an iontógáil is déanaí';
  @override
  String get anchorToLastIntakeDescription =>
      'Sceidealaíonn sé an chéad iontógáil eile don eatramh lán ó thóg tú é';
  @override
  String get notificationsDisabledTitle => 'Tá fógraí díchumasaithe';
  @override
  String get clickToOpenSettings => 'Cliceáil chun socruithe a oscailt';
  @override
  String get exactRemindersDisabled =>
      'Tá amanna meabhruithe dhíreacha díchumasaithe';
  @override
  String get remindersDelayed =>
      'B\'fhéidir go gcuirtear moill ar meabhruithe. Tapáil chun socruithe a oscailt.';
  @override
  String get medicalSettings => 'Socruithe leighis';
  @override
  String get theme => 'Téama';
  @override
  String get themeCustomizeColors => 'Oiriúnaigh dathanna na haipe';
  @override
  String get customThemeEnabled => 'Téama sainoiriúnaithe';
  @override
  String get themeGenerate => 'Gin';
  @override
  String get themeVariant => 'Leagan';
  @override
  String get themeContrast => 'Codarsnacht';
  @override
  String get themeContrastStandard => 'Caighdeánach';
  @override
  String get themeContrastMedium => 'Meánach';
  @override
  String get themeContrastHigh => 'Ard';
  @override
  String get autoUpdate => 'Féin-Uasdátaigh';
  @override
  String get autoUpdateDescription =>
      'Seiceáil go uathoibríoch an bhfuil uasdátuithe nua nuair a lainseáiltear an aip';
  @override
  String get checkForUpdates => 'Seiceáil ar Uasdátuithe';
  @override
  String get checkForUpdatesDescription =>
      'Seiceáil go láimhe ar an leagan is déanaí\nCeanglóidh é seo leis an idirlíon\n(Ní sheolfar sonraí ar bith)';
  @override
  String appVersion({required Object version}) => 'Leagan Mona ${version}';
  @override
  String get getInvolved => 'Déan tairbhe';
  @override
  String get reportBug => 'Tuairiscigh fabht';
  @override
  String get reportBugDescription => 'Oscail ceist ar GitHub';
  @override
  String get translateApp => 'Aistrigh an aip';
  @override
  String get translateAppDescription =>
      'Cabhraigh chun Mona a aistriú ar Weblate';
  @override
  String get missingTranslation => 'An bhfuil aistriú ar iarraidh?';
  @override
  String get donate => 'Bronn';
  @override
  String get donateDescription => 'Tacaigh le Mona ar Ko-fi';
  @override
  String get backupSaved => 'Sábháladh cúltacú';
  @override
  String exportFailed({required Object error}) => 'Níor easpórtáladh: ${error}';
  @override
  String get importDataTitle => 'Iompórtáil Sonraí';
  @override
  String get importDataSubtitle => 'Athbhunaigh sonraí ó chúltacú JSON';
  @override
  String get importDataOverwriteWarning =>
      'Forscríobhfaidh sé seo ar do shonraí reatha leis an gcúltacú. Ní féidir leat an gníomh seo a chealú. Ar mhaith leat lean ar aghaidh?';
  @override
  String get importConfirm => 'Iompórtáil';
  @override
  String get importSuccessfulTitle => 'Iompórtáladh go rathúil';
  @override
  String get importRestartRequired =>
      'Atosaigh an aip chun an sonraí athbhunaithe a chur i bhfeidhm.';
  @override
  String get closeApp => 'Dún an Aip';
  @override
  String importFailed({required Object error}) => 'Níor iompórtáladh: ${error}';
  @override
  String get updates => 'Uasdátuithe';
  @override
  String get dataManagement => 'Bainistiú Sonraí';
  @override
  String get exportDataTitle => 'Easpórtáil Sonraí';
  @override
  String get exportDataSubtitle => 'Sábháil do shonraí i gcomhad JSON';
  @override
  String get units => 'Aonaid';
  @override
  String get updateNoCompatibleApk =>
      'Ní bhfuarthas uasdátú comhoiriúnach do do ghléas.';
  @override
  String get updateAppUpToDate => 'Tá d\'aip suas chun dáta!';
  @override
  String get updateCheckNetworkError =>
      'Níor féadadh a sheiceáil ar uasdátuithe anois díreach.';
  @override
  String get updateDialogTitle => 'Uasdátú ar Fáil';
  @override
  String updateDialogBody({required Object latest, required Object current}) =>
      'Tá leagan ${latest} ar fáil! (Reatha: ${current})\n\nTá uasdátú comhoiriúnach do do ghléas réidh le bheith suiteáilte.';
  @override
  String get updateDownloadAndInstall => 'Íoslódáil ⁊ Suiteáil';
  @override
  String get updateInstallPermissionRequired =>
      'Tá cead ag teastáil chun uasdátuithe a shuiteáil.';
  @override
  String get updateDownloadingTitle => 'Ag Íoslódáil Uasdátú...';
  @override
  String updateFailedOpenInstaller({required Object message}) =>
      'Níor osclaíodh an suiteálaí: ${message}';
  @override
  String get updateDownloadFailed =>
      'Theip ar an íoslódáil. Seiceáil ar do nasc.';
  @override
  String get secretSettings => 'Socruithe rúnda';
  @override
  String get slimeMode => 'Mód srama';
  @override
  String notificationMedicationReminderTitle({required Object scheduleName}) =>
      'Is é an t-am chun ${scheduleName} a thógáil';
  @override
  String notificationMedicationReminderBodyDate({required Object date}) =>
      'Sceidealaithe do ${date}';
  @override
  String notificationMedicationReminderBodyTime({required Object time}) =>
      'Sceidealaithe do ${time}';
  @override
  String notificationMedicationReminderBodyWeekday({required Object weekday}) =>
      'Sceidealaithe do ${weekday}';
  @override
  String get addSchedule => 'Cuir sceideal leis';
  @override
  String get addScheduleToGetStarted => 'Cuir sceideal chun le tosú.';
  @override
  String get newSchedule => 'Sceideal nua';
  @override
  String get every => 'Gach';
  @override
  String get days => 'lá';
  @override
  String get dayOfMonth => 'Lá den mhí';
  @override
  String get months => 'míonna';
  @override
  String get startDate => 'Dáta tosach';
  @override
  String get pickATime => 'Pioc am';
  @override
  String get addIntakeTime => 'Cuir am leis';
  @override
  String get editScheduleInfo => 'Cuir eagar ar eolas an sceidil';
  @override
  String get scheduling => 'Sceidealú';
  @override
  String get editSchedule => 'Cuir eagar ar an sceideal';
  @override
  String deleteSchedule({required Object name}) => 'Scrios ${name}?';
  @override
  String get addNotification => 'Cuir fógra leis';
  @override
  String get empty_intakes => 'Tiocfaidh iontógálacha tógtha anseo';
  @override
  String get LevelsCalibration => 'Calabrú';
  @override
  String get LevelsCalibrationDescription =>
      'Calabraigh an t-ionsamhlóir bunaithe ar tástálacha fola';
  @override
  String get HrtCounter => 'Am ar TAH';
  @override
  String get HrtCounterDescription =>
      'Léirigh cá fhad a raibh tú ar TAH agus d\'iontógálacha iomlána';
  @override
  String get hrtWidgetPlaceholder =>
      'Oscail Mona chun do chéad iontógáil a logáil';
  @override
  String get hrtWidgetPreviewSample => 'Ar TAH le 8 mí';
  @override
  String get hrtWidgetPreviewIntakeSample => 'Logáiltear 16 iontógáil';
  @override
  String get startOfDay => 'Tús an lae';
  @override
  String startOfDayDescription({required Object time}) =>
      'Áirítear am riomh ${time} don lá roimhe';
  @override
  String get chooseSchedule => 'Roghnaigh sceideal';
  @override
  String get addSchedulesFirst => 'Cuir sceideal ar dtús.';
  @override
  String get editIntake => 'Cuir eagar ar an iontógáil';
  @override
  String get date => 'Dáta';
  @override
  String get amount => 'Méid';
  @override
  String get takenAmount => 'Méid tógtha';
  @override
  String get wastedAmount => 'Méid amú';
  @override
  String get addWastedAmount => 'Cuir méid amú leis';
  @override
  String get none => 'Cuid ar bith';
  @override
  String get clear => 'Glan';
  @override
  String get supplyItem => 'Earra soláthair';
  @override
  String get chooseItem => 'Roghnaigh earra';
  @override
  String get noItemsToAdd => 'Níl aon earra ar fáil';
  @override
  String get injectionSide => 'Taobh insteallta';
  @override
  String get deleteIntake => 'Scrios an iontógáil seo?';
  @override
  String takeMedication({required Object scheduleName}) =>
      'Tóg ${scheduleName}';
  @override
  String get takeIntake => 'Tóg an iontógáil';
  @override
  String get intakeRecorded => 'Taifeadadh an iontógáil';
  @override
  String get deadSpace => 'Spás marbh';
  @override
  String get addDeadSpace => 'Cuir spás marbh leis';
  @override
  String get suggested => 'Molta';
  @override
  String get deadSpaceStandard => 'Caighdeánach';
  @override
  String get deadSpaceLowDeadSpaceSyringe => 'Steallaire le spás marbh íseal';
  @override
  String get deadSpaceLowDeadSpaceNeedle => 'Snáthaid le spás marbh íseal';
  @override
  String get deadSpaceFixedNeedle => 'Steallaire le snáthaid greamaithe';
  @override
  String get deadSpaceCustom => 'Saincheaptha';
  @override
  String get enterDeadSpace => 'Iontráil spás marbh';
  @override
  String get notes => 'Nótaí';
  @override
  String get injectionType => 'Cineál insteallta';
  @override
  String get intramuscular => 'Ionmhatánach';
  @override
  String get subcutaneous => 'Fo-chraicneach';
  @override
  String get microliters => 'μL';
  @override
  String get milliliters => 'mL';
  @override
  String get empty_levels =>
      'Cuir tástáil fola leis nó logáil instealladh éastraidé-óil ar dtús';
  @override
  String get bloodTestsTitle => 'Tástálacha Fola';
  @override
  String get estradiolLevelsTitle => 'Leibhéil éastraidé-óil';
  @override
  String get week => 'S';
  @override
  String get twoWeeks => '2 S';
  @override
  String get threeMonths => '3 M';
  @override
  String get sixMonths => '6 M';
  @override
  String get month => 'M';
  @override
  String get year => 'B';
  @override
  String get empty_blood_tests =>
      'Tiocfaidh tástálacha fola tógtha anseo. Le tosú, úsáid an cnaipe Cuir Leis!';
  @override
  String get addBloodTest => 'Cuir tástáil fola leis';
  @override
  String get editBloodTest => 'Cuir eagar ar tástáil fola';
  @override
  String get newBloodTest => 'Tástáil fola nua';
  @override
  String get deleteBloodTest => 'Scrios an tástáil fola seo?';
  @override
  String get estradiolLevelLabel => 'Leibhéal éastraidé-óil';
  @override
  String get testosteroneLevelLabel => 'Leibhéal téististéaróin';
  @override
  String get bloodTestDateLabel => 'Dáta tástála';
  @override
  String chartNowConcentration({required Object value}) => '${value} anois';
  @override
  String chartBloodTestLevelTooltip(
          {required Object date, required Object level}) =>
      '${date}: ${level}';
  @override
  String chartLevelTooltip({required Object date, required Object level}) =>
      '${date}: ${level}';
  @override
  String get empty_supplies =>
      'Níl soláthairtí ar bith ann. Le tosú, cuir earra leis.';
  @override
  String get newItem => 'Earra nua';
  @override
  String get adminRoute => 'Bealach tabhartha';
  @override
  String get totalAmount => 'Méid iomlán';
  @override
  String get concentration => 'Tiúchan';
  @override
  String dosePerUnitLabel({required Object unit}) => 'Dáileog i ${unit}';
  @override
  String get editItem => 'Cuir eagar ar an earra';
  @override
  String get usedAmount => 'Méid úsáidte';
  @override
  String deleteItem({required Object name}) => 'Scrios ${name}?';
  @override
  String get allItemsFilter => 'Gach uile';
  @override
  String get medicationItemsFilter => 'Cógas';
  @override
  String get genericItems => 'Tomhaltáin';
  @override
  String get medicationItemType => 'Cógas';
  @override
  String get genericItemType => 'Tomhaltán';
  @override
  String get supplyType => 'Cineál';
  @override
  String get syringe => 'Steallairí';
  @override
  String get wipe => 'Ciarsúir';
  @override
  String get needle => 'Snáthaidí';
  @override
  String get gloves => 'Lámhainní';
  @override
  String get bandage => 'Bindealáin';
  @override
  String get syringeType => 'Cineál steallaire';
  @override
  String get needleType => 'Cineál snáthaide';
  @override
  String get notSpecified => 'Ní sainithe';
  @override
  String get syringeTypeStandard => 'Caighdeánach';
  @override
  String get syringeTypeLowDeadSpace => 'Spás marbh íseal';
  @override
  String get syringeTypeFixedNeedle => 'Snáthaid greamaithe';
  @override
  String get needleTypeStandard => 'Caighdeánach';
  @override
  String get needleTypeLowDeadSpace => 'Spás marbh íseal';
  @override
  String get add => 'Cuir Leis';
  @override
  String get save => 'Sábháil';
  @override
  String get cancel => 'Cealaigh';
  @override
  String get ok => 'Ceart';
  @override
  String get next => 'Ar aghaidh';
  @override
  String get delete => 'Scrios';
  @override
  String get deleteElement => 'Scrios an t-earra seo?';
  @override
  String get irreversibleAction => 'Ní féidir leat an gníomh seo a chealú.';
  @override
  String get name => 'Ainm';
  @override
  String get molecule => 'Móilín';
  @override
  String get ester => 'Eistear';
  @override
  String get estradiol => 'Éastraidé-ól';
  @override
  String get progesterone => 'Próigeistéarón';
  @override
  String get testosterone => 'Teististéarón';
  @override
  String get nandrolone => 'Nandrólón';
  @override
  String get dihydrotestosterone => 'Dé-hidritéististéarón';
  @override
  String get spironolactone => 'Spireanólachtón';
  @override
  String get cyproteroneAcetate => 'Aicéatáit chiopróitéaróin';
  @override
  String get leuprorelinAcetate => 'Aicéatáit leopróiréiline';
  @override
  String get bicalutamide => 'Déchalútaimíd';
  @override
  String get decapeptyl => 'Triptireilín';
  @override
  String get raloxifene => 'Ralocsaiféin';
  @override
  String get tamoxifen => 'Tamocsaifein';
  @override
  String get finasteride => 'Fionaisteiríd';
  @override
  String get dutasteride => 'Dútaisteiríd';
  @override
  String get minoxidil => 'Mionaicsidíl';
  @override
  String get pioglitazone => 'Pioglaiteasón';
  @override
  String get enanthate => 'Heaptánóáit';
  @override
  String get valerate => 'Peantánóáit';
  @override
  String get cypionate => 'Ciopaíonáit';
  @override
  String get undecylate => 'Uindeacánóáit';
  @override
  String get benzoate => 'Beansóáit';
  @override
  String get cypionateSuspension => 'Fuaidreán ciopaíonáite';
  @override
  String get medicationEstradiolEnanthate => 'Heaptánóáit éastraidé-óil';
  @override
  String get medicationEstradiolValerate => 'Peantánóáit éastraidé-óil';
  @override
  String get medicationEstradiolCypionate => 'Ciopaíonáit éastraidé-óil';
  @override
  String get medicationEstradiolUndecylate => 'Uindeacánóáit éastraidé-óil';
  @override
  String get medicationEstradiolBenzoate => 'Beansóáit éastraidé-óil';
  @override
  String get medicationEstradiolCypionateSuspension =>
      'Fuaidreán chiopaíonáit éastraidé-óil';
  @override
  String get medicationTestosteroneEnanthate => 'Heapánóáit téististéaróin';
  @override
  String get medicationTestosteroneValerate => 'Peantánóáit téististéaróin';
  @override
  String get medicationTestosteroneCypionate => 'Ciopaíonáit téististéaróin';
  @override
  String get medicationTestosteroneUndecylate => 'Uindeacánóáit téististéaróin';
  @override
  String get medicationTestosteroneBenzoate => 'Beansóáit téististéaróin';
  @override
  String get medicationTestosteroneCypionateSuspension =>
      'Fuaidreán chiopaíonáit téististéaróin';
  @override
  String get injection => 'Instealladh';
  @override
  String get oral => 'Béil';
  @override
  String get sublingual => 'Fotheangach';
  @override
  String get patch => 'Paiste';
  @override
  String get gel => 'Glóthach';
  @override
  String get implant => 'Ionphlandú';
  @override
  String get suppository => 'Sopastóir';
  @override
  String get transdermalSpray => 'Sprae trasdeirmeach';
  @override
  String get transdermalDrops => 'Braonta trasdeirmeacha';
  @override
  String get deliveryForm => 'Sórt';
  @override
  String get deliveryFormPump => 'Caidéal';
  @override
  String get deliveryFormSachet => 'Saicín';
  @override
  String get deliveryFormGram => 'Feadán';
  @override
  String get unitMilligram => 'mg';
  @override
  String get unitMicrogramPerDay => 'µg/lá';
  @override
  String get unitPgPerMl => 'pg/mL';
  @override
  String get unitPmolPerL => 'pmol/L';
  @override
  String get unitNgPerDl => 'ng/dL';
  @override
  String get unitNmolPerL => 'nmol/L';
  @override
  String get unitNgPerMl => 'ng/mL';
  @override
  String get unitNgPerL => 'ng/L';
  @override
  String get unitMicrogramPerL => 'µg/L';
  @override
  String get valueComparisonEqual => 'Cothrom le';
  @override
  String get valueComparisonBelow => 'Ag nó faoi';
  @override
  String get valueComparisonAbove => 'Ag nó os cionn';
  @override
  String get injectionSideLeft => 'Clé';
  @override
  String get injectionSideRight => 'Deas';
  @override
  String get placementLeft => 'Taobh clé';
  @override
  String get placementRight => 'Taobh deas';
  @override
  String get placementLeftThigh => 'Ceathrú chlé';
  @override
  String get placementRightThigh => 'Ceathrú dheas';
  @override
  String get placementLeftArm => 'Lámh chlé';
  @override
  String get placementRightArm => 'Lámh dheas';
  @override
  String get placementLeftButtock => 'Más clé';
  @override
  String get placementRightButtock => 'Más deas';
  @override
  String get placementLeftAbdomen => 'Abdóman clé';
  @override
  String get placementRightAbdomen => 'Abdóman deas';
  @override
  String get applicationSites => 'Láithreacha forchuir';
  @override
  String get applicationSitesDescription =>
      'Bainistigh na láithreacha a dhéanann tú uainíocht orthu';
  @override
  String get applicationSitesInstructions =>
      'Bainistigh na láithreacha a dhéanann tú uainíocht orthu. Moltar láithreacha bunaithe ar do stáir iontógálacha. Brúigh go fada chun athord a chur orthu.';
  @override
  String get addApplicationSite => 'Cuir láthair leis';
  @override
  String get customSiteLabel => 'Ainm láithreach saincheaptha';
  @override
  String get noApplicationSitesYet => 'Láthair ar bith fós';
  @override
  String get addSiteToGetStarted => 'Le tosú, cuir láthair leis thíos.';
  @override
  String get placementSuggestionPerScheduleTitle => 'Mol mar atá sa sceideal';
  @override
  String get placementSuggestionPerScheduleDescription =>
      'Bunaigh an moladh don chéad láthair eile ar stáir an sceidil seo amháin.';
  @override
  String get requiredField => 'Réimse riachtanach';
  @override
  String get mustBePositiveNumber => 'Ní mór de bheith uimhir dheimhneach';
  @override
  String get mustBeBetween1And28 => 'Ní mór de bheith idir 1 agus 28';
  @override
  String mustBeAtMost({required Object max}) =>
      'Ní mór de bheith ${max} ar a mhéad';
  @override
  String get invalidTotalAmount => 'Méid iomlán neamhbhailí';
  @override
  String get cannotExceedTotalCapacity =>
      'Ní féidir leis an toilleadh iomlán a shárú';
  @override
  String get hrtStartDate => 'Dáta thús TAH';
  @override
  String get hrtStartDateDefault => 'Dáta do chéad iontógála';
  @override
  String daysAgoCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'lá amháin ó shin',
        other: '${count} lá ó shin',
        two: '${count} lá ó shin',
        few: '${count} lá ó shin',
        many: '${count} lá ó shin',
      );
  @override
  String inDaysCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'i gceann lá amháin',
        other: 'i gceann ${count} lá',
        two: 'i gceann ${count} lá',
        few: 'i gceann ${count} lá',
        many: 'i gceann ${count} lá',
      );
  @override
  String scheduleFrequencyEveryNDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'Gach lá',
        other: 'Gach ${count} lá',
        two: 'Gach ${count} lá',
        few: 'Gach ${count} lá',
        many: 'Gach ${count} lá',
      );
  @override
  String scheduleFrequencyOnDayEveryNMonths(
          {required num count, required Object day}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'An ${day}ú lá, gach mí',
        other: 'An ${day}ú lá, gach ${count} mí',
        two: 'An ${day}ú lá, gach dhá mhí',
        few: 'An ${day}ú lá, gach ${count} mhí',
        many: 'An ${day}ú lá, gach ${count} mí',
      );
  @override
  String schedulesCreated({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'Sceideal amháin cruthaithe',
        other: '${count} sceideal cruthaithe',
        two: '${count} sceideal cruthaithe',
        few: '${count} sceideal cruthaithe',
        many: '${count} sceideal cruthaithe',
      );
  @override
  String onHrtForDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'Ar TAH le lá amháin',
        other: 'Ar TAH le ${count} lá',
        two: 'Ar TAH le dhá lá',
        few: 'Ar TAH le ${count} lá',
        many: 'Ar TAH le ${count} lá',
      );
  @override
  String onHrtForWeeks({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'Ar TAH le seachtain amháin',
        other: 'Ar TAH le ${count} seachtain',
        two: 'Ar TAH le dhá sheachtain',
        few: 'Ar TAH le ${count} sheachtain',
        many: 'Ar TAH le ${count} seachtain',
      );
  @override
  String onHrtForMonths({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'Ar TAH le mí amháin',
        other: 'Ar TAH le ${count} mí',
        two: 'Ar TAH le dhá mhí',
        few: 'Ar TAH le ${count} mhí',
        many: 'Ar TAH le ${count} mí',
      );
  @override
  String onHrtForYears({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'Ar TAH le bliain amháin',
        other: 'Ar TAH le ${count} bliana',
        two: 'Ar TAH le dhá bhliain',
        few: 'Ar TAH le ${count} bhliana',
        many: 'Ar TAH le ${count} mbliana',
      );
  @override
  String intakesLoggedCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'Logáiltear iontógáil amháin',
        other: 'Logáiltear ${count} iontógáil',
        two: 'Logáiltear dhá iontógáil',
        few: 'Logáiltear ${count} iontógáil',
        many: 'Logáiltear ${count} iontógáil',
      );
  @override
  String remaining({required num count, required Object unit}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: '${count} ${unit} atá fágtha',
        other: '${count} ${unit} atá fágtha',
        two: '${count} ${unit} atá fágtha',
        few: '${count} ${unit} atá fágtha',
        many: '${count} ${unit} atá fágtha',
      );
  @override
  String syringeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'Tá steallaire amháin fágtha',
        other: 'Tá ${count} steallaire fágtha',
        two: 'Tá dhá steallaire fágtha',
        few: 'Tá ${count} steallaire fágtha',
        many: 'Tá ${count} steallaire fágtha',
      );
  @override
  String wipeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'Tá ciarsúr amháin fágtha',
        other: 'Tá ${count} ciarsúir fágtha',
        two: 'Tá dhá chiarsúr fágtha',
        few: 'Tá ${count} chiarsúir fágtha',
        many: 'Tá ${count} gciarsúir fágtha',
      );
  @override
  String needleRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'Tá snáthaid amháin fágtha',
        other: 'Tá ${count} snáthaidí fágtha',
        two: 'Tá dhá snáthaid fágtha',
        few: 'Tá ${count} snáthaidí fágtha',
        many: 'Tá ${count} snáthaidí fágtha',
      );
  @override
  String glovesRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'Tá lámhainn amháin fágtha',
        other: 'Tá ${count} lámhainní fágtha',
        two: 'Tá dhá lámhainn fágtha',
        few: 'Tá ${count} lámhainní fágtha',
        many: 'Tá ${count} lámhainní fágtha',
      );
  @override
  String bandageRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'Tá bindealán amháin fágtha',
        other: 'Tá ${count} bindealáin fágtha',
        two: 'Tá dhá bhindealán fágtha',
        few: 'Tá ${count} bhindealáin fágtha',
        many: 'Tá ${count} mbindealáin fágtha',
      );
  @override
  String administrationRouteUnitMl({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'ml',
        other: 'ml',
        two: 'ml',
        few: 'ml',
        many: 'ml',
      );
  @override
  String administrationRouteUnitPill({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'phiolla',
        other: 'piolla',
        two: 'phiolla',
        few: 'phiolla',
        many: 'bpiolla',
      );
  @override
  String administrationRouteUnitPatch({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'phaiste',
        other: 'paiste',
        two: 'phaiste',
        few: 'phaiste',
        many: 'mpaiste',
      );
  @override
  String administrationRouteUnitPump({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'phumpa',
        other: 'pumpa',
        two: 'phumpa',
        few: 'phumpa',
        many: 'bpumpa',
      );
  @override
  String administrationRouteUnitSachet({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'shaicín',
        other: 'saicín',
        two: 'shaicín',
        few: 'shaicín',
        many: 'saicín',
      );
  @override
  String administrationRouteUnitGram({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'ghram',
        other: 'graim',
        two: 'ghram',
        few: 'ghraim',
        many: 'ngraim',
      );
  @override
  String administrationRouteUnitImplant({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'ionphlandú',
        other: 'ionphlandú',
        two: 'ionphlandú',
        few: 'ionphlandú',
        many: 'ionphlandú',
      );
  @override
  String administrationRouteUnitSuppository({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'shopastóir',
        other: 'sopastóir',
        two: 'shopastóir',
        few: 'shopastóir',
        many: 'sopastóir',
      );
  @override
  String administrationRouteUnitSpray({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
        count,
        one: 'sprae',
        other: 'sprae',
        two: 'sprae',
        few: 'sprae',
        many: 'sprae',
      );
}

/// The flat map containing all translations for locale <ga>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsGa {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'appTitle' => 'Mona',
      'nav_home' => 'Mona',
      'nav_intakes' => 'Iontógálacha',
      'nav_levels' => 'Leibhéil',
      'nav_supplies' => 'Soláthairtí',
      'takeAnIntake' => 'Tóg iontógáil',
      'addAnItem' => 'Cuir earra leis',
      'empty_home' => 'Ar dtús, cuir sceideal i Socruithe',
      'allDone' => 'Déanta go léir!',
      'noIntakesDue' => 'Níl aon iontógáil le thógáil inniu',
      'upcoming' => 'Atá le teacht',
      'asNeeded' => 'Mar atá de dhíth',
      'taken' => 'Tógtha',
      'yesterday' => 'inné',
      'tomorrow' => 'amárach',
      'lastTaken' => 'Tógadh is déanaí',
      'neverTakenYet' => 'Ní thógtar fós',
      'scheduleFrequencyDaily' => 'Laethúil',
      'scheduleFrequencyDailyDescription' => 'Gach lá, ag amanna sonracha',
      'scheduleFrequencyInterval' => 'Eatramh',
      'scheduleFrequencyIntervalDescription' => 'Gach cúpla lá',
      'scheduleFrequencyWeekly' => 'Seachtainiúil',
      'scheduleFrequencyWeeklyDescription' => 'Laethanta áirithe sa tseachtain',
      'scheduleFrequencyMonthly' => 'Míosúil',
      'scheduleFrequencyMonthlyDescription' => 'An lá céanna gach mí',
      'scheduleFrequencyAsNeeded' => 'Mar atá de dhíth',
      'scheduleFrequencyAsNeededDescription' => 'Gan sceideal socraithe',
      'newUpdateAvailable' => 'Tá uasdátú nua ar fáil!',
      'goToSettings' => 'Téigh go Socruithe',
      'settingsTitle' => 'Socruithe',
      'notifications' => 'Fógraí',
      'schedulesAndNotifications' => 'Sceidil ⁊ fógraí',
      'general' => 'Ginearálta',
      'schedules' => 'Sceidil',
      'noSchedules' => 'Gan sceideal ar bith',
      'language' => 'Teanga',
      'languageFollowDevice' => 'Lean le teanga an ghléis',
      'enableNotifications' => 'Cumasaigh fógraí',
      'enableNotificationsDescription' => 'Seol meabhruithe',
      'anchorToLastIntake' => 'Athríomh bunaithe ar an iontógáil is déanaí',
      'anchorToLastIntakeDescription' =>
        'Sceidealaíonn sé an chéad iontógáil eile don eatramh lán ó thóg tú é',
      'notificationsDisabledTitle' => 'Tá fógraí díchumasaithe',
      'clickToOpenSettings' => 'Cliceáil chun socruithe a oscailt',
      'exactRemindersDisabled' =>
        'Tá amanna meabhruithe dhíreacha díchumasaithe',
      'remindersDelayed' =>
        'B\'fhéidir go gcuirtear moill ar meabhruithe. Tapáil chun socruithe a oscailt.',
      'medicalSettings' => 'Socruithe leighis',
      'theme' => 'Téama',
      'themeCustomizeColors' => 'Oiriúnaigh dathanna na haipe',
      'customThemeEnabled' => 'Téama sainoiriúnaithe',
      'themeGenerate' => 'Gin',
      'themeVariant' => 'Leagan',
      'themeContrast' => 'Codarsnacht',
      'themeContrastStandard' => 'Caighdeánach',
      'themeContrastMedium' => 'Meánach',
      'themeContrastHigh' => 'Ard',
      'autoUpdate' => 'Féin-Uasdátaigh',
      'autoUpdateDescription' =>
        'Seiceáil go uathoibríoch an bhfuil uasdátuithe nua nuair a lainseáiltear an aip',
      'checkForUpdates' => 'Seiceáil ar Uasdátuithe',
      'checkForUpdatesDescription' =>
        'Seiceáil go láimhe ar an leagan is déanaí\nCeanglóidh é seo leis an idirlíon\n(Ní sheolfar sonraí ar bith)',
      'appVersion' => ({required Object version}) => 'Leagan Mona ${version}',
      'getInvolved' => 'Déan tairbhe',
      'reportBug' => 'Tuairiscigh fabht',
      'reportBugDescription' => 'Oscail ceist ar GitHub',
      'translateApp' => 'Aistrigh an aip',
      'translateAppDescription' => 'Cabhraigh chun Mona a aistriú ar Weblate',
      'missingTranslation' => 'An bhfuil aistriú ar iarraidh?',
      'donate' => 'Bronn',
      'donateDescription' => 'Tacaigh le Mona ar Ko-fi',
      'backupSaved' => 'Sábháladh cúltacú',
      'exportFailed' => ({required Object error}) =>
          'Níor easpórtáladh: ${error}',
      'importDataTitle' => 'Iompórtáil Sonraí',
      'importDataSubtitle' => 'Athbhunaigh sonraí ó chúltacú JSON',
      'importDataOverwriteWarning' =>
        'Forscríobhfaidh sé seo ar do shonraí reatha leis an gcúltacú. Ní féidir leat an gníomh seo a chealú. Ar mhaith leat lean ar aghaidh?',
      'importConfirm' => 'Iompórtáil',
      'importSuccessfulTitle' => 'Iompórtáladh go rathúil',
      'importRestartRequired' =>
        'Atosaigh an aip chun an sonraí athbhunaithe a chur i bhfeidhm.',
      'closeApp' => 'Dún an Aip',
      'importFailed' => ({required Object error}) =>
          'Níor iompórtáladh: ${error}',
      'updates' => 'Uasdátuithe',
      'dataManagement' => 'Bainistiú Sonraí',
      'exportDataTitle' => 'Easpórtáil Sonraí',
      'exportDataSubtitle' => 'Sábháil do shonraí i gcomhad JSON',
      'units' => 'Aonaid',
      'updateNoCompatibleApk' =>
        'Ní bhfuarthas uasdátú comhoiriúnach do do ghléas.',
      'updateAppUpToDate' => 'Tá d\'aip suas chun dáta!',
      'updateCheckNetworkError' =>
        'Níor féadadh a sheiceáil ar uasdátuithe anois díreach.',
      'updateDialogTitle' => 'Uasdátú ar Fáil',
      'updateDialogBody' => (
              {required Object latest, required Object current}) =>
          'Tá leagan ${latest} ar fáil! (Reatha: ${current})\n\nTá uasdátú comhoiriúnach do do ghléas réidh le bheith suiteáilte.',
      'updateDownloadAndInstall' => 'Íoslódáil ⁊ Suiteáil',
      'updateInstallPermissionRequired' =>
        'Tá cead ag teastáil chun uasdátuithe a shuiteáil.',
      'updateDownloadingTitle' => 'Ag Íoslódáil Uasdátú...',
      'updateFailedOpenInstaller' => ({required Object message}) =>
          'Níor osclaíodh an suiteálaí: ${message}',
      'updateDownloadFailed' => 'Theip ar an íoslódáil. Seiceáil ar do nasc.',
      'secretSettings' => 'Socruithe rúnda',
      'slimeMode' => 'Mód srama',
      'notificationMedicationReminderTitle' => (
              {required Object scheduleName}) =>
          'Is é an t-am chun ${scheduleName} a thógáil',
      'notificationMedicationReminderBodyDate' => ({required Object date}) =>
          'Sceidealaithe do ${date}',
      'notificationMedicationReminderBodyTime' => ({required Object time}) =>
          'Sceidealaithe do ${time}',
      'notificationMedicationReminderBodyWeekday' =>
        ({required Object weekday}) => 'Sceidealaithe do ${weekday}',
      'addSchedule' => 'Cuir sceideal leis',
      'addScheduleToGetStarted' => 'Cuir sceideal chun le tosú.',
      'newSchedule' => 'Sceideal nua',
      'every' => 'Gach',
      'days' => 'lá',
      'dayOfMonth' => 'Lá den mhí',
      'months' => 'míonna',
      'startDate' => 'Dáta tosach',
      'pickATime' => 'Pioc am',
      'addIntakeTime' => 'Cuir am leis',
      'editScheduleInfo' => 'Cuir eagar ar eolas an sceidil',
      'scheduling' => 'Sceidealú',
      'editSchedule' => 'Cuir eagar ar an sceideal',
      'deleteSchedule' => ({required Object name}) => 'Scrios ${name}?',
      'addNotification' => 'Cuir fógra leis',
      'empty_intakes' => 'Tiocfaidh iontógálacha tógtha anseo',
      'LevelsCalibration' => 'Calabrú',
      'LevelsCalibrationDescription' =>
        'Calabraigh an t-ionsamhlóir bunaithe ar tástálacha fola',
      'HrtCounter' => 'Am ar TAH',
      'HrtCounterDescription' =>
        'Léirigh cá fhad a raibh tú ar TAH agus d\'iontógálacha iomlána',
      'hrtWidgetPlaceholder' => 'Oscail Mona chun do chéad iontógáil a logáil',
      'hrtWidgetPreviewSample' => 'Ar TAH le 8 mí',
      'hrtWidgetPreviewIntakeSample' => 'Logáiltear 16 iontógáil',
      'startOfDay' => 'Tús an lae',
      'startOfDayDescription' => ({required Object time}) =>
          'Áirítear am riomh ${time} don lá roimhe',
      'chooseSchedule' => 'Roghnaigh sceideal',
      'addSchedulesFirst' => 'Cuir sceideal ar dtús.',
      'editIntake' => 'Cuir eagar ar an iontógáil',
      'date' => 'Dáta',
      'amount' => 'Méid',
      'takenAmount' => 'Méid tógtha',
      'wastedAmount' => 'Méid amú',
      'addWastedAmount' => 'Cuir méid amú leis',
      'none' => 'Cuid ar bith',
      'clear' => 'Glan',
      'supplyItem' => 'Earra soláthair',
      'chooseItem' => 'Roghnaigh earra',
      'noItemsToAdd' => 'Níl aon earra ar fáil',
      'injectionSide' => 'Taobh insteallta',
      'deleteIntake' => 'Scrios an iontógáil seo?',
      'takeMedication' => ({required Object scheduleName}) =>
          'Tóg ${scheduleName}',
      'takeIntake' => 'Tóg an iontógáil',
      'intakeRecorded' => 'Taifeadadh an iontógáil',
      'deadSpace' => 'Spás marbh',
      'addDeadSpace' => 'Cuir spás marbh leis',
      'suggested' => 'Molta',
      'deadSpaceStandard' => 'Caighdeánach',
      'deadSpaceLowDeadSpaceSyringe' => 'Steallaire le spás marbh íseal',
      'deadSpaceLowDeadSpaceNeedle' => 'Snáthaid le spás marbh íseal',
      'deadSpaceFixedNeedle' => 'Steallaire le snáthaid greamaithe',
      'deadSpaceCustom' => 'Saincheaptha',
      'enterDeadSpace' => 'Iontráil spás marbh',
      'notes' => 'Nótaí',
      'injectionType' => 'Cineál insteallta',
      'intramuscular' => 'Ionmhatánach',
      'subcutaneous' => 'Fo-chraicneach',
      'microliters' => 'μL',
      'milliliters' => 'mL',
      'empty_levels' =>
        'Cuir tástáil fola leis nó logáil instealladh éastraidé-óil ar dtús',
      'bloodTestsTitle' => 'Tástálacha Fola',
      'estradiolLevelsTitle' => 'Leibhéil éastraidé-óil',
      'week' => 'S',
      'twoWeeks' => '2 S',
      'threeMonths' => '3 M',
      'sixMonths' => '6 M',
      'month' => 'M',
      'year' => 'B',
      'empty_blood_tests' =>
        'Tiocfaidh tástálacha fola tógtha anseo. Le tosú, úsáid an cnaipe Cuir Leis!',
      'addBloodTest' => 'Cuir tástáil fola leis',
      'editBloodTest' => 'Cuir eagar ar tástáil fola',
      'newBloodTest' => 'Tástáil fola nua',
      'deleteBloodTest' => 'Scrios an tástáil fola seo?',
      'estradiolLevelLabel' => 'Leibhéal éastraidé-óil',
      'testosteroneLevelLabel' => 'Leibhéal téististéaróin',
      'bloodTestDateLabel' => 'Dáta tástála',
      'chartNowConcentration' => ({required Object value}) => '${value} anois',
      'chartBloodTestLevelTooltip' =>
        ({required Object date, required Object level}) => '${date}: ${level}',
      'chartLevelTooltip' => ({required Object date, required Object level}) =>
          '${date}: ${level}',
      'empty_supplies' =>
        'Níl soláthairtí ar bith ann. Le tosú, cuir earra leis.',
      'newItem' => 'Earra nua',
      'adminRoute' => 'Bealach tabhartha',
      'totalAmount' => 'Méid iomlán',
      'concentration' => 'Tiúchan',
      'dosePerUnitLabel' => ({required Object unit}) => 'Dáileog i ${unit}',
      'editItem' => 'Cuir eagar ar an earra',
      'usedAmount' => 'Méid úsáidte',
      'deleteItem' => ({required Object name}) => 'Scrios ${name}?',
      'allItemsFilter' => 'Gach uile',
      'medicationItemsFilter' => 'Cógas',
      'genericItems' => 'Tomhaltáin',
      'medicationItemType' => 'Cógas',
      'genericItemType' => 'Tomhaltán',
      'supplyType' => 'Cineál',
      'syringe' => 'Steallairí',
      'wipe' => 'Ciarsúir',
      'needle' => 'Snáthaidí',
      'gloves' => 'Lámhainní',
      'bandage' => 'Bindealáin',
      'syringeType' => 'Cineál steallaire',
      'needleType' => 'Cineál snáthaide',
      'notSpecified' => 'Ní sainithe',
      'syringeTypeStandard' => 'Caighdeánach',
      'syringeTypeLowDeadSpace' => 'Spás marbh íseal',
      'syringeTypeFixedNeedle' => 'Snáthaid greamaithe',
      'needleTypeStandard' => 'Caighdeánach',
      'needleTypeLowDeadSpace' => 'Spás marbh íseal',
      'add' => 'Cuir Leis',
      'save' => 'Sábháil',
      'cancel' => 'Cealaigh',
      'ok' => 'Ceart',
      'next' => 'Ar aghaidh',
      'delete' => 'Scrios',
      'deleteElement' => 'Scrios an t-earra seo?',
      'irreversibleAction' => 'Ní féidir leat an gníomh seo a chealú.',
      'name' => 'Ainm',
      'molecule' => 'Móilín',
      'ester' => 'Eistear',
      'estradiol' => 'Éastraidé-ól',
      'progesterone' => 'Próigeistéarón',
      'testosterone' => 'Teististéarón',
      'nandrolone' => 'Nandrólón',
      'dihydrotestosterone' => 'Dé-hidritéististéarón',
      'spironolactone' => 'Spireanólachtón',
      'cyproteroneAcetate' => 'Aicéatáit chiopróitéaróin',
      'leuprorelinAcetate' => 'Aicéatáit leopróiréiline',
      'bicalutamide' => 'Déchalútaimíd',
      'decapeptyl' => 'Triptireilín',
      'raloxifene' => 'Ralocsaiféin',
      'tamoxifen' => 'Tamocsaifein',
      'finasteride' => 'Fionaisteiríd',
      'dutasteride' => 'Dútaisteiríd',
      'minoxidil' => 'Mionaicsidíl',
      'pioglitazone' => 'Pioglaiteasón',
      'enanthate' => 'Heaptánóáit',
      'valerate' => 'Peantánóáit',
      'cypionate' => 'Ciopaíonáit',
      'undecylate' => 'Uindeacánóáit',
      'benzoate' => 'Beansóáit',
      'cypionateSuspension' => 'Fuaidreán ciopaíonáite',
      'medicationEstradiolEnanthate' => 'Heaptánóáit éastraidé-óil',
      'medicationEstradiolValerate' => 'Peantánóáit éastraidé-óil',
      'medicationEstradiolCypionate' => 'Ciopaíonáit éastraidé-óil',
      'medicationEstradiolUndecylate' => 'Uindeacánóáit éastraidé-óil',
      'medicationEstradiolBenzoate' => 'Beansóáit éastraidé-óil',
      'medicationEstradiolCypionateSuspension' =>
        'Fuaidreán chiopaíonáit éastraidé-óil',
      'medicationTestosteroneEnanthate' => 'Heapánóáit téististéaróin',
      'medicationTestosteroneValerate' => 'Peantánóáit téististéaróin',
      'medicationTestosteroneCypionate' => 'Ciopaíonáit téististéaróin',
      'medicationTestosteroneUndecylate' => 'Uindeacánóáit téististéaróin',
      'medicationTestosteroneBenzoate' => 'Beansóáit téististéaróin',
      'medicationTestosteroneCypionateSuspension' =>
        'Fuaidreán chiopaíonáit téististéaróin',
      'injection' => 'Instealladh',
      'oral' => 'Béil',
      'sublingual' => 'Fotheangach',
      'patch' => 'Paiste',
      'gel' => 'Glóthach',
      'implant' => 'Ionphlandú',
      'suppository' => 'Sopastóir',
      'transdermalSpray' => 'Sprae trasdeirmeach',
      'transdermalDrops' => 'Braonta trasdeirmeacha',
      'deliveryForm' => 'Sórt',
      'deliveryFormPump' => 'Caidéal',
      'deliveryFormSachet' => 'Saicín',
      'deliveryFormGram' => 'Feadán',
      'unitMilligram' => 'mg',
      'unitMicrogramPerDay' => 'µg/lá',
      'unitPgPerMl' => 'pg/mL',
      'unitPmolPerL' => 'pmol/L',
      'unitNgPerDl' => 'ng/dL',
      'unitNmolPerL' => 'nmol/L',
      'unitNgPerMl' => 'ng/mL',
      'unitNgPerL' => 'ng/L',
      'unitMicrogramPerL' => 'µg/L',
      'valueComparisonEqual' => 'Cothrom le',
      'valueComparisonBelow' => 'Ag nó faoi',
      'valueComparisonAbove' => 'Ag nó os cionn',
      'injectionSideLeft' => 'Clé',
      'injectionSideRight' => 'Deas',
      'placementLeft' => 'Taobh clé',
      'placementRight' => 'Taobh deas',
      'placementLeftThigh' => 'Ceathrú chlé',
      'placementRightThigh' => 'Ceathrú dheas',
      'placementLeftArm' => 'Lámh chlé',
      'placementRightArm' => 'Lámh dheas',
      'placementLeftButtock' => 'Más clé',
      'placementRightButtock' => 'Más deas',
      'placementLeftAbdomen' => 'Abdóman clé',
      'placementRightAbdomen' => 'Abdóman deas',
      'applicationSites' => 'Láithreacha forchuir',
      'applicationSitesDescription' =>
        'Bainistigh na láithreacha a dhéanann tú uainíocht orthu',
      'applicationSitesInstructions' =>
        'Bainistigh na láithreacha a dhéanann tú uainíocht orthu. Moltar láithreacha bunaithe ar do stáir iontógálacha. Brúigh go fada chun athord a chur orthu.',
      'addApplicationSite' => 'Cuir láthair leis',
      'customSiteLabel' => 'Ainm láithreach saincheaptha',
      'noApplicationSitesYet' => 'Láthair ar bith fós',
      'addSiteToGetStarted' => 'Le tosú, cuir láthair leis thíos.',
      'placementSuggestionPerScheduleTitle' => 'Mol mar atá sa sceideal',
      'placementSuggestionPerScheduleDescription' =>
        'Bunaigh an moladh don chéad láthair eile ar stáir an sceidil seo amháin.',
      'requiredField' => 'Réimse riachtanach',
      'mustBePositiveNumber' => 'Ní mór de bheith uimhir dheimhneach',
      'mustBeBetween1And28' => 'Ní mór de bheith idir 1 agus 28',
      'mustBeAtMost' => ({required Object max}) =>
          'Ní mór de bheith ${max} ar a mhéad',
      'invalidTotalAmount' => 'Méid iomlán neamhbhailí',
      'cannotExceedTotalCapacity' =>
        'Ní féidir leis an toilleadh iomlán a shárú',
      'hrtStartDate' => 'Dáta thús TAH',
      'hrtStartDateDefault' => 'Dáta do chéad iontógála',
      'daysAgoCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'lá amháin ó shin',
            other: '${count} lá ó shin',
            two: '${count} lá ó shin',
            few: '${count} lá ó shin',
            many: '${count} lá ó shin',
          ),
      'inDaysCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'i gceann lá amháin',
            other: 'i gceann ${count} lá',
            two: 'i gceann ${count} lá',
            few: 'i gceann ${count} lá',
            many: 'i gceann ${count} lá',
          ),
      'scheduleFrequencyEveryNDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'Gach lá',
            other: 'Gach ${count} lá',
            two: 'Gach ${count} lá',
            few: 'Gach ${count} lá',
            many: 'Gach ${count} lá',
          ),
      'scheduleFrequencyOnDayEveryNMonths' => (
              {required num count, required Object day}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'An ${day}ú lá, gach mí',
            other: 'An ${day}ú lá, gach ${count} mí',
            two: 'An ${day}ú lá, gach dhá mhí',
            few: 'An ${day}ú lá, gach ${count} mhí',
            many: 'An ${day}ú lá, gach ${count} mí',
          ),
      'schedulesCreated' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'Sceideal amháin cruthaithe',
            other: '${count} sceideal cruthaithe',
            two: '${count} sceideal cruthaithe',
            few: '${count} sceideal cruthaithe',
            many: '${count} sceideal cruthaithe',
          ),
      'onHrtForDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'Ar TAH le lá amháin',
            other: 'Ar TAH le ${count} lá',
            two: 'Ar TAH le dhá lá',
            few: 'Ar TAH le ${count} lá',
            many: 'Ar TAH le ${count} lá',
          ),
      'onHrtForWeeks' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'Ar TAH le seachtain amháin',
            other: 'Ar TAH le ${count} seachtain',
            two: 'Ar TAH le dhá sheachtain',
            few: 'Ar TAH le ${count} sheachtain',
            many: 'Ar TAH le ${count} seachtain',
          ),
      'onHrtForMonths' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'Ar TAH le mí amháin',
            other: 'Ar TAH le ${count} mí',
            two: 'Ar TAH le dhá mhí',
            few: 'Ar TAH le ${count} mhí',
            many: 'Ar TAH le ${count} mí',
          ),
      'onHrtForYears' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'Ar TAH le bliain amháin',
            other: 'Ar TAH le ${count} bliana',
            two: 'Ar TAH le dhá bhliain',
            few: 'Ar TAH le ${count} bhliana',
            many: 'Ar TAH le ${count} mbliana',
          ),
      'intakesLoggedCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'Logáiltear iontógáil amháin',
            other: 'Logáiltear ${count} iontógáil',
            two: 'Logáiltear dhá iontógáil',
            few: 'Logáiltear ${count} iontógáil',
            many: 'Logáiltear ${count} iontógáil',
          ),
      'remaining' => ({required num count, required Object unit}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: '${count} ${unit} atá fágtha',
            other: '${count} ${unit} atá fágtha',
            two: '${count} ${unit} atá fágtha',
            few: '${count} ${unit} atá fágtha',
            many: '${count} ${unit} atá fágtha',
          ),
      'syringeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'Tá steallaire amháin fágtha',
            other: 'Tá ${count} steallaire fágtha',
            two: 'Tá dhá steallaire fágtha',
            few: 'Tá ${count} steallaire fágtha',
            many: 'Tá ${count} steallaire fágtha',
          ),
      'wipeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'Tá ciarsúr amháin fágtha',
            other: 'Tá ${count} ciarsúir fágtha',
            two: 'Tá dhá chiarsúr fágtha',
            few: 'Tá ${count} chiarsúir fágtha',
            many: 'Tá ${count} gciarsúir fágtha',
          ),
      'needleRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'Tá snáthaid amháin fágtha',
            other: 'Tá ${count} snáthaidí fágtha',
            two: 'Tá dhá snáthaid fágtha',
            few: 'Tá ${count} snáthaidí fágtha',
            many: 'Tá ${count} snáthaidí fágtha',
          ),
      'glovesRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'Tá lámhainn amháin fágtha',
            other: 'Tá ${count} lámhainní fágtha',
            two: 'Tá dhá lámhainn fágtha',
            few: 'Tá ${count} lámhainní fágtha',
            many: 'Tá ${count} lámhainní fágtha',
          ),
      'bandageRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'Tá bindealán amháin fágtha',
            other: 'Tá ${count} bindealáin fágtha',
            two: 'Tá dhá bhindealán fágtha',
            few: 'Tá ${count} bhindealáin fágtha',
            many: 'Tá ${count} mbindealáin fágtha',
          ),
      'administrationRouteUnitMl' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'ml',
            other: 'ml',
            two: 'ml',
            few: 'ml',
            many: 'ml',
          ),
      'administrationRouteUnitPill' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'phiolla',
            other: 'piolla',
            two: 'phiolla',
            few: 'phiolla',
            many: 'bpiolla',
          ),
      'administrationRouteUnitPatch' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'phaiste',
            other: 'paiste',
            two: 'phaiste',
            few: 'phaiste',
            many: 'mpaiste',
          ),
      'administrationRouteUnitPump' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'phumpa',
            other: 'pumpa',
            two: 'phumpa',
            few: 'phumpa',
            many: 'bpumpa',
          ),
      'administrationRouteUnitSachet' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'shaicín',
            other: 'saicín',
            two: 'shaicín',
            few: 'shaicín',
            many: 'saicín',
          ),
      'administrationRouteUnitGram' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'ghram',
            other: 'graim',
            two: 'ghram',
            few: 'ghraim',
            many: 'ngraim',
          ),
      'administrationRouteUnitImplant' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'ionphlandú',
            other: 'ionphlandú',
            two: 'ionphlandú',
            few: 'ionphlandú',
            many: 'ionphlandú',
          ),
      'administrationRouteUnitSuppository' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'shopastóir',
            other: 'sopastóir',
            two: 'shopastóir',
            few: 'shopastóir',
            many: 'sopastóir',
          ),
      'administrationRouteUnitSpray' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ga'))(
            count,
            one: 'sprae',
            other: 'sprae',
            two: 'sprae',
            few: 'sprae',
            many: 'sprae',
          ),
      _ => null,
    };
  }
}
