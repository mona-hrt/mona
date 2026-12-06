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
class TranslationsUr extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsUr(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.ur,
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

  /// Metadata for the translations of <ur>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsUr _root = this; // ignore: unused_field

  @override
  TranslationsUr $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsUr(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appTitle => 'مونا';
  @override
  String get nav_home => 'مونا';
  @override
  String get nav_intakes => 'مدخل';
  @override
  String get nav_levels => 'لیولز';
  @override
  String get nav_supplies => 'ادویات';
  @override
  String get takeAnIntake => 'اک مدخل لیجیے';
  @override
  String get addAnItem => 'شے شامل';
  @override
  String get empty_home => 'ترتیبات میں شیڈیول شامل کر کے شروع کیجیے';
  @override
  String get allDone => 'سب مکمل!';
  @override
  String get noIntakesDue => 'آج کوئی مدخل نہیں';
  @override
  String get upcoming => 'عنقریب';
  @override
  String get asNeeded => 'ضرورت کے مطابق';
  @override
  String get taken => 'نوش شدہ';
  @override
  String get yesterday => 'گزشتہ کل';
  @override
  String get tomorrow => 'اگلا کل';
  @override
  String get lastTaken => 'آخری بار نوش شدہ';
  @override
  String get neverTakenYet => 'ابھی تک نوش نہیں کیا';
  @override
  String get scheduleFrequencyDaily => 'یومیہ';
  @override
  String get scheduleFrequencyDailyDescription => 'ہر دن، مقرر اوقات پر';
  @override
  String get scheduleFrequencyInterval => 'انتر';
  @override
  String get scheduleFrequencyIntervalDescription => 'ہر کچھ دن بعد';
  @override
  String get scheduleFrequencyWeekly => 'ہفتہ وار';
  @override
  String get scheduleFrequencyWeeklyDescription => 'ہفتے کے کچھ دن';
  @override
  String get scheduleFrequencyMonthly => 'مہانا';
  @override
  String get scheduleFrequencyMonthlyDescription => 'ہر مہینے ایک ہی دن';
  @override
  String get scheduleFrequencyAsNeeded => 'ضرورت کے تحت';
  @override
  String get scheduleFrequencyAsNeededDescription => 'کوئی مقرر شیڈیول نہیں';
  @override
  String get newUpdateAvailable => 'نئی پیش رفت دستیاب ہے\u202B!';
  @override
  String get goToSettings => 'ترتیبات میں جائیے';
  @override
  String get settingsTitle => 'ترتیبات';
  @override
  String get notifications => 'اطلاعات';
  @override
  String get schedulesAndNotifications => 'شیڈیول اور اطلاعات';
  @override
  String get general => 'عمومی';
  @override
  String get schedules => 'شیڈیولات';
  @override
  String get noSchedules => 'کوئی شیڈیول نہیں';
  @override
  String get language => 'زبان';
  @override
  String get languageFollowDevice => 'زبان آلہ کی پیروی';
  @override
  String get enableNotifications => 'اطلاعات فاعل';
  @override
  String get enableNotificationsDescription => 'یاد دہانی';
  @override
  String get anchorToLastIntake => 'آخری مدخل کے مطابق دوبارہ حساب';
  @override
  String get anchorToLastIntakeDescription =>
      'دوسرے مدخل کو آخری بار لینے کے پورے انتر کے بعد شیڈیول کرتا ہے';
  @override
  String get notificationsDisabledTitle => 'اطلاعات غیر فاعل ہیں';
  @override
  String get clickToOpenSettings => 'ترتیبات کھولنے کے لئے تھپتھپائیے';
  @override
  String get exactRemindersDisabled => 'ٹھیک یاد دہانی اوقات غیر فاعل ہیں';
  @override
  String get remindersDelayed =>
      'یاد دہانی میں دیر ہو سکتی ہے۔ تھپتھپا کر ترتیبات کھولیے۔';
  @override
  String get medicalSettings => 'طبی ترتیبات';
  @override
  String get theme => 'بناوٹ';
  @override
  String get themeCustomizeColors => 'ایپ کے رنگوں کو حسب ضرورت کیجیے';
  @override
  String get customThemeEnabled => 'حسب ضرورت بناوٹ';
  @override
  String get themeGenerate => 'تخلیق';
  @override
  String get themeVariant => 'منحرف';
  @override
  String get themeContrast => 'کنتر است';
  @override
  String get themeContrastStandard => 'معیاری';
  @override
  String get themeContrastMedium => 'درمیانی';
  @override
  String get themeContrastHigh => 'زیادہ';
  @override
  String get autoUpdate => 'خودکار-پیش رفت';
  @override
  String get autoUpdateDescription =>
      'ایپ کھلنے کے بعد خودکاری سے نئی پیش رفت دیکھتا ہے';
  @override
  String get checkForUpdates => 'پیش رفت کے لئے جانچ';
  @override
  String get checkForUpdatesDescription =>
      'تازہ ورژن کے لئے دستی دیکھیے\n\u202Bیہ آپ کو انٹرنیٹ سے جوڑ دے گا\n(کوئی کوائف نہیں بھیجا جائے گا)';
  @override
  String appVersion({required Object version}) =>
      '\u202B\u202B\u202BMona ورژن ${version}';
  @override
  String exportFailed({required Object error}) =>
      'پر آمد کرنا ناکام: \u202B${error}';
  @override
  String get importDataTitle => 'کوائف بر آمد';
  @override
  String get importDataSubtitle => '\u202BJSON ذخیرہ سے کوائف بحال کیجیے';
  @override
  String get importDataOverwriteWarning =>
      'یہ آپکے موجودہ کوائف کو ذخیرہ سے تبدیل کر دے گا۔ اس کاروائی کو سلجھایا نہیں جا سکتا۔ جاری رکھا جائے؟';
  @override
  String get importConfirm => 'بر آمد';
  @override
  String get importSuccessfulTitle => 'بر آمد کامیاب';
  @override
  String get importRestartRequired =>
      'بحال شدہ کوائف کی اطلاق کے لئے ایپ کی تجدید کیجیے۔';
  @override
  String get closeApp => 'ایپ بند';
  @override
  String importFailed({required Object error}) =>
      'بر آمد کرنا ناکام: \u202B${error}';
  @override
  String get updates => 'پیش رافت';
  @override
  String get dataManagement => 'کوائف تنظیمات';
  @override
  String get exportDataTitle => 'کوائف پر آمد';
  @override
  String get exportDataSubtitle =>
      'اپنے کوائف کو \u202BJSON مسل میں محفوظ کیجیے';
  @override
  String get units => 'اکائی';
  @override
  String get updateNoCompatibleApk =>
      'آپ کے آلہ کے لئے کوئی مطابق پذیر پیش رفت نہیں ملی۔';
  @override
  String get updateAppUpToDate => '\u202B\u202Bآپ کا ایپ جدید ہے!';
  @override
  String get updateCheckNetworkError => 'پیش رفت کے لئے ابھی دیکھا نہ جا سکا۔';
  @override
  String get updateDialogTitle => 'پیش رفت دستیاب';
  @override
  String updateDialogBody({required Object latest, required Object current}) =>
      '\u202B${latest} ورژن دستیاب ہے! (موجودہ: ${current})\n\nآپ کے آلہ کے لئے مطابق پذیر پیش رفت تنصیب کے لئے تیار ہے۔';
  @override
  String get updateDownloadAndInstall => 'ڈاؤنلوڈ اور نصب';
  @override
  String get updateInstallPermissionRequired =>
      'پیش رفت نصب کرنے کے لئے اجازت درکار ہے۔';
  @override
  String get updateDownloadingTitle => 'پیش رفت ڈاؤنلوڈ ہو رہی ہے...';
  @override
  String updateFailedOpenInstaller({required Object message}) =>
      'تنصیب کار کھولنا ناکام: \u202B${message}';
  @override
  String get updateDownloadFailed =>
      'ڈاؤنلوڈ ناکام۔ براہ کرم اپنا رابطہ دیکھیے۔';
  @override
  String notificationMedicationReminderTitle({required Object scheduleName}) =>
      '\u202B${scheduleName} لینے کا وقت';
  @override
  String notificationMedicationReminderBodyDate({required Object date}) =>
      '\u202B${date} کے لئے شیڈیول';
  @override
  String notificationMedicationReminderBodyTime({required Object time}) =>
      '\u202B${time} کے لئے شیڈیول';
  @override
  String notificationMedicationReminderBodyWeekday({required Object weekday}) =>
      '\u202B${weekday} کے لئے شیڈیول';
  @override
  String get addSchedule => 'شیڈیول شمول';
  @override
  String get addScheduleToGetStarted => 'شروع ہونے کے لئے شیڈیول شامل کیجیے۔';
  @override
  String get newSchedule => 'نیا شیڈیول';
  @override
  String get every => 'ہر';
  @override
  String get days => 'دن';
  @override
  String get dayOfMonth => 'مہینے کا دن';
  @override
  String get months => 'مہینے';
  @override
  String get startDate => 'شروع تاریخ';
  @override
  String get pickATime => 'وقت منتخب کیجیے';
  @override
  String get addIntakeTime => 'وقت شامل';
  @override
  String get editScheduleInfo => 'شیڈیول معلومات کی ترمیم';
  @override
  String get scheduling => 'شیڈیول ہورہا ہے';
  @override
  String get editSchedule => 'شیڈیول ترمیم';
  @override
  String deleteSchedule({required Object name}) => '\u202B${name} کو حذف؟';
  @override
  String get addNotification => 'اطلاع شامل';
  @override
  String get empty_intakes => 'نوش شدہ مدخل ادھر نمودار ہوں گی';
  @override
  String get HrtCounter => '\u202BHRT پر وقت';
  @override
  String get HrtCounterDescription =>
      '\u202Bآپ کتنے وقت سے HRT پر ہیں اور اپنی مکمل مدخل دکھائیے\u202B';
  @override
  String get hrtWidgetPlaceholder =>
      '\u202Bاپنی پہلی مدخل لاگ کرنے کے لئے Mona کھولیے';
  @override
  String get hrtWidgetPreviewSample => '\u202B8 مہینوں سے HRT پر';
  @override
  String get hrtWidgetPreviewIntakeSample => '16 مدخل لاگ شدہ';
  @override
  String get startOfDay => 'دن کا شروع';
  @override
  String startOfDayDescription({required Object time}) =>
      '\u202B${time} سے پہلے کا وقت پچھلے دن کی جانب گنا جاتا ہے';
  @override
  String get chooseSchedule => 'شیڈیول منتخب کیجیے';
  @override
  String get addSchedulesFirst => 'پہلے شیڈیولات شامل کیجیے۔';
  @override
  String get editIntake => 'مدخل ترمیم';
  @override
  String get date => 'تاریخ';
  @override
  String get amount => 'مقدار';
  @override
  String get takenAmount => 'نوش شدہ مقدار';
  @override
  String get wastedAmount => 'ضائع شدہ مقدار';
  @override
  String get none => 'کوئی نہیں';
  @override
  String get supplyItem => 'سپلائی شے';
  @override
  String get chooseItem => 'شے منتخب کیجیے';
  @override
  String get noItemsToAdd => 'کوئی شے دستیاب نہیں';
  @override
  String get injectionSide => 'ٹیکا سائیڈ';
  @override
  String get deleteIntake => 'اس مدخل کو حذف کیا جائے؟';
  @override
  String takeMedication({required Object scheduleName}) =>
      '\u202B${scheduleName} لیجیے';
  @override
  String get takeIntake => 'مدخل لیجیے';
  @override
  String get intakeRecorded => 'مدخل ریکارڈ ہوا';
  @override
  String get getInvolved => 'منصوبے کا حصہ بنیں';
  @override
  String get reportBug => 'خطا درج کریں';
  @override
  String get reportBugDescription => 'گٹ حب پر مسئلہ کھو لیں';
  @override
  String get translateApp => 'اس ایپ کا ترجمہ کریں';
  @override
  String get translateAppDescription =>
      'مونا کو ویب لٹ پر ترجمہ کرنے میں مدد کریں';
  @override
  String get missingTranslation => 'کوئی ترجمہ غائب ہے؟';
  @override
  String get donate => 'عطیہ کریں';
  @override
  String get donateDescription =>
      '\u202B\u202B\u202Bمونا کی Ko-fi پر پاسداری کریں';
  @override
  String get backupSaved => 'ذخیرہ حفظ ہوا';
  @override
  String get secretSettings => 'خفیہ ترتیبات';
  @override
  String get slimeMode => 'سلائم اسلوب';
  @override
  String get LevelsCalibration => 'قطر سنجی';
  @override
  String get LevelsCalibrationDescription => 'بلڈ ٹیسٹ کی بنا پر قطر سنجی';
  @override
  String get notes => '\u202Bکیفیت نامہ (نوٹس)';
  @override
  String get injectionType => 'ٹیکا کی قسم';
  @override
  String get intramuscular => '\u202Bعضلاتی (intramuscular)';
  @override
  String get subcutaneous => 'زیر جلدی';
  @override
  String get microliters => 'μL';
  @override
  String get milliliters => 'mL';
  @override
  String get empty_levels =>
      'شروعات کے لئے بلڈ ٹیسٹ یا ایسٹراڈیول (مہیجۂ زن) ٹیکا شامل کریں';
  @override
  String get bloodTestsTitle => 'بلڈ ٹیسٹس';
  @override
  String get estradiolLevelsTitle => 'ایسٹراڈیول (مہیجۂ زن) سطحیں';
  @override
  String get week => 'ہفتہ';
  @override
  String get twoWeeks => '۲ ہفتے';
  @override
  String get threeMonths => '۳ مہینے';
  @override
  String get sixMonths => '۶ مہینے';
  @override
  String get month => 'مہینہ';
  @override
  String get year => 'سال';
  @override
  String get empty_blood_tests =>
      '\u202B\u202B\u202B\u202B\u202Bلیے گئے بلڈ ٹیسٹس ادھر نمودار ہوں گے۔ شامل بٹن کو استعمال کر کے شروعات کریں!';
  @override
  String get addBloodTest => 'بلڈ ٹیسٹ شامل کریں';
  @override
  String get editBloodTest => 'بلڈ ٹیسٹ کی ترمیم';
  @override
  String get newBloodTest => 'نیا بلڈ ٹیسٹ';
  @override
  String get deleteBloodTest => 'اس بلڈ ٹیسٹ کو ہرج کیا جائے؟';
  @override
  String get estradiolLevelLabel => 'ایسٹراڈیول (مہیجۂ زن) سطح';
  @override
  String get testosteroneLevelLabel => 'ٹیسٹاسٹیرون سطح';
  @override
  String get bloodTestDateLabel => 'ٹیسٹ کی تاریخ';
  @override
  String chartNowConcentration({required Object value}) =>
      'ابھی \u202B${value}';
  @override
  String chartBloodTestLevelTooltip(
          {required Object date, required Object level}) =>
      '\u202B\u202B\u202B${date}: ${level}';
  @override
  String chartLevelTooltip({required Object date, required Object level}) =>
      '\u202B\u202B${date}: ${level}';
  @override
  String get empty_supplies =>
      'کوئی سپلائِ نہیں۔ شروع کرنے کے لئے شے شامل کریں۔';
  @override
  String get newItem => 'نئی شے';
  @override
  String get adminRoute => 'انتظامیہ رستہ';
  @override
  String get totalAmount => 'کل مقدار';
  @override
  String get concentration => 'مرکوزیت';
  @override
  String dosePerUnitLabel({required Object unit}) =>
      'خوراک فی \u202B\u202B\u202B${unit}';
  @override
  String get editItem => 'شے کی ترمیم کریں';
  @override
  String get usedAmount => 'استعمال شدہ مقدار';
  @override
  String deleteItem({required Object name}) =>
      '\u202B\u202B\u202B${name} کو ہرج کیا جائے؟';
  @override
  String get allItemsFilter => 'کل';
  @override
  String get medicationItemsFilter => 'دوا';
  @override
  String get genericItems => 'قابل صرف (کنسیومیبلز)';
  @override
  String get medicationItemType => 'دوا';
  @override
  String get genericItemType => 'قابل صرف (کنسیومیبل)';
  @override
  String get supplyType => 'قسم';
  @override
  String get syringe => 'محاقن (سرنجیں)';
  @override
  String get wipe => 'وائپپس';
  @override
  String get needle => 'سوئیاں';
  @override
  String get gloves => 'بند دستے';
  @override
  String get bandage => 'پٹیاں';
  @override
  String get addWastedAmount => 'ضائع کردہ مقدار شامل کریں';
  @override
  String get clear => 'صاف';
  @override
  String get deadSpace => 'مردہ جگہ';
  @override
  String get addDeadSpace => 'مردہ جگہ شامل کریں';
  @override
  String get suggested => 'تجویز کردہ';
  @override
  String get deadSpaceStandard => 'معیاری';
  @override
  String get deadSpaceLowDeadSpaceSyringe => 'کم مردہ جگہ ولی سرنج';
  @override
  String get deadSpaceLowDeadSpaceNeedle => 'کم مردہ جگہ والی سوئی';
  @override
  String get deadSpaceFixedNeedle => 'مقرر کردہ سوئی سرنج';
  @override
  String get deadSpaceCustom => 'حسب ضرورت';
  @override
  String get enterDeadSpace => 'مردہ جگہ درج کریں';
  @override
  String get syringeType => 'سرنج کی قسم';
  @override
  String get needleType => 'سوئی کی قسم';
  @override
  String get notSpecified => 'متعین نہیں کردہ';
  @override
  String get syringeTypeStandard => 'معیاری';
  @override
  String get syringeTypeLowDeadSpace => 'کم مردہ جگہ';
  @override
  String get syringeTypeFixedNeedle => 'مقرر کردہ سوئی';
  @override
  String get needleTypeStandard => 'معیاری';
  @override
  String get needleTypeLowDeadSpace => 'کم مردہ جگہ';
  @override
  String get add => 'شامل';
  @override
  String get save => 'حفظ';
  @override
  String get cancel => 'منسوخ';
  @override
  String get ok => 'ٹھیک ہے';
  @override
  String get next => 'اگلا';
  @override
  String get delete => 'حذف';
  @override
  String get deleteElement => 'اس شے کو حذف کیا جائے؟';
  @override
  String get irreversibleAction => 'اس کاروائی کو سلجھایا نہیں جا سکتا۔';
  @override
  String get name => 'نام';
  @override
  String get molecule => 'سالمہ (مولیکیول)';
  @override
  String get ester => 'اسٹر';
  @override
  String get estradiol => 'ایسٹراڈیول (مہیجۂ زن)';
  @override
  String get progesterone => 'پروجیسٹرون';
  @override
  String get testosterone => 'ٹیسٹاسٹیرون';
  @override
  String get nandrolone => 'نینڈرولون';
  @override
  String get dihydrotestosterone => 'ڈائی ہائیڈرو ٹیسٹوسٹیرون';
  @override
  String get spironolactone => 'اسپیرونولیکٹون';
  @override
  String get cyproteroneAcetate => 'سائپروٹیرون ایسیٹیٹ';
  @override
  String get leuprorelinAcetate => 'لیوپروریلن ایسیٹیٹ';
  @override
  String get bicalutamide => 'بائیکالوٹامائیڈ';
  @override
  String get decapeptyl => 'ڈیکاپیپٹائل';
  @override
  String get raloxifene => 'رالوکسیفین';
  @override
  String get tamoxifen => 'ٹاموکسیفن';
  @override
  String get finasteride => 'فناسٹرائیڈ';
  @override
  String get dutasteride => 'ڈوٹاسٹرائیڈ';
  @override
  String get minoxidil => 'مینوکسڈل';
  @override
  String get pioglitazone => 'پیوگلیٹازون';
  @override
  String get enanthate => 'اینانتھیٹ';
  @override
  String get valerate => 'ویلیریٹ';
  @override
  String get cypionate => 'سائپونیٹ';
  @override
  String get undecylate => 'انڈی سائیکلیٹ';
  @override
  String get benzoate => 'بینزوئٹ';
  @override
  String get cypionateSuspension => 'سائپونیٹ سسپنشن';
  @override
  String get medicationEstradiolEnanthate => 'ایسٹراڈیول اینانتھیٹ';
  @override
  String get medicationEstradiolValerate => 'ایسٹراڈیول ویلیریٹ';
  @override
  String get medicationEstradiolCypionate => 'ایسٹراڈیول سائپیونیٹ';
  @override
  String get medicationEstradiolUndecylate => 'ایسٹراڈیول انڈیسائلیٹ';
  @override
  String get medicationEstradiolBenzoate => 'ایسٹراڈیول بینزوئٹ';
  @override
  String get medicationEstradiolCypionateSuspension =>
      'ایسٹراڈیول سائپیونیٹ سسپنشن';
  @override
  String get medicationTestosteroneEnanthate => 'ٹیسٹوسٹیرون اینانتھیٹ';
  @override
  String get medicationTestosteroneValerate => 'ٹیسٹوسٹیرون ویلیریٹ';
  @override
  String get medicationTestosteroneCypionate => 'ٹیسٹوسٹیرون سائپونیٹ';
  @override
  String get medicationTestosteroneUndecylate => 'ٹیسٹوسٹیرون انڈیسائلیٹ';
  @override
  String get medicationTestosteroneBenzoate => 'ٹیسٹوسٹیرون بینزوئٹ';
  @override
  String get medicationTestosteroneCypionateSuspension =>
      'ٹیسٹوسٹیرون سائپیونیٹ سسپنشن';
  @override
  String get injection => 'ٹیکا';
  @override
  String get oral => 'زبانی';
  @override
  String get sublingual => 'زیر زبان';
  @override
  String get patch => 'پیچ';
  @override
  String get gel => 'جیل';
  @override
  String get implant => 'نصبه (امپلانٹ)';
  @override
  String get suppository => 'شافہ';
  @override
  String get transdermalSpray => 'ٹرانسڈرمل اسپرے';
  @override
  String get transdermalDrops => 'ٹرانسڈرمل قطرے';
  @override
  String get deliveryForm => 'شکل';
  @override
  String get deliveryFormPump => 'پمپ';
  @override
  String get deliveryFormSachet => 'ساشے';
  @override
  String get deliveryFormGram => 'ٹیوب';
  @override
  String get unitMilligram => 'mg';
  @override
  String get unitMicrogramPerDay => 'µg/\u202B\u202Bدن';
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
  String get valueComparisonEqual => 'برابر';
  @override
  String get valueComparisonBelow => 'کم یا برابر';
  @override
  String get valueComparisonAbove => 'زیادہ یا برابر';
  @override
  String get injectionSideLeft => 'بائیں';
  @override
  String get injectionSideRight => 'دائیں';
  @override
  String get placementLeft => 'بائیں جانب';
  @override
  String get placementRight => 'دائیں جانب';
  @override
  String get placementLeftThigh => 'بائیں ران';
  @override
  String get placementRightThigh => 'دائیں ران';
  @override
  String get placementLeftArm => 'بایاں بازو';
  @override
  String get placementRightArm => 'دایاں بازو';
  @override
  String get placementLeftButtock => 'بایاں کولھا';
  @override
  String get placementRightButtock => 'دایاں کولھا';
  @override
  String get placementLeftAbdomen => 'بایاں بطن';
  @override
  String get placementRightAbdomen => 'دایاں بطن';
  @override
  String get applicationSites => 'لگانے کی جگاہیں';
  @override
  String get applicationSitesDescription =>
      'ان جگہوں کا انتظام کریں جہاں آپ لگاتے ہیں';
  @override
  String get applicationSitesInstructions =>
      'ان جگہوں کا انتظام کریں جہاں آپ لگاتے ہیں۔ جگہیں آپ کی مدخل تاریخ کی بنیاد پر تجویز کی جاتی ہیں۔ دیر تک دبا کر ترتیب دیں۔';
  @override
  String get addApplicationSite => 'جگہ شامل کریں';
  @override
  String get customSiteLabel => 'حسب ضرورت جگہ کا نام';
  @override
  String get noApplicationSitesYet => 'ابھی تک کوئی جگہ نہیں';
  @override
  String get addSiteToGetStarted => 'شروعات کرنے کے لئے نیچے جگہ شامل کریں۔';
  @override
  String get placementSuggestionPerScheduleTitle =>
      'شیڈول کی بنا پر تجویز کیا جائے';
  @override
  String get placementSuggestionPerScheduleDescription =>
      'اگلی جگہ کی تجویز کو اس صرف اس شیڈول کی تاریخ کی بنیاد پر کیا جائے۔';
  @override
  String get requiredField => 'فیلڈ درکار';
  @override
  String get mustBePositiveNumber => 'مثبت نمبر ہونا چاہیے';
  @override
  String get mustBeBetween1And28 => '۱ تا ۲۸ کے درمیاں میں ہونا چاہیے';
  @override
  String mustBeAtMost({required Object max}) =>
      '\u202Bزیادہ سے زیادہ ${max} ہونا چاہیے';
  @override
  String get invalidTotalAmount => 'نا جائز کل مقدار';
  @override
  String get cannotExceedTotalCapacity => 'کل گنجائش سے تجاوز نہیں کیا جا سکتا';
  @override
  String daysAgoCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: '\u202B\u202B\u202B${count} دن قبل',
        other: '\u202B${count} دن قبل',
      );
  @override
  String inDaysCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: '\u202B${count} دن میں\u202B',
        other: '\u202B${count} دنوں میں',
      );
  @override
  String scheduleFrequencyEveryNDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'ہر دن',
        other: 'ہر \u202B${count} دن بعد',
      );
  @override
  String scheduleFrequencyOnDayEveryNMonths(
          {required num count, required Object day}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: '\u202B${day} دن، ہر مہینے',
        other: '\u202B${day} دن، ہر ${count} مہینے',
      );
  @override
  String schedulesCreated({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: '\u202B${count} بنایا',
        other: '\u202B${count} بنائے',
      );
  @override
  String onHrtForDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'اک دن سے \u202BHRT پر',
        other: '\u202B${count} دنوں سے HRT پر',
      );
  @override
  String onHrtForWeeks({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'اک ہفتے سے \u202BHRT پر',
        other: '\u202B${count} ہفتوں سے HRT پر',
      );
  @override
  String onHrtForMonths({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: '\u202Aاک مہینے سے \u202B\u202B\u202B\u202BHRT پر',
        other: '\u202B${count} مہینوں سے \u202BHRT پر',
      );
  @override
  String onHrtForYears({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'اک سال سے \u202BHRT پر',
        other: '\u202B${count} سال سے HRT پر',
      );
  @override
  String intakesLoggedCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'اک مدخل لاگ شدہ',
        other: '\u202B${count} مدخل لاگ شدہ',
      );
  @override
  String remaining({required num count, required Object unit}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'اک باقی',
        other: '\u202B${count} ${unit} باقی',
      );
  @override
  String syringeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: '۱ سرنج باقی',
        other: '${count} سرنجیں باقی',
      );
  @override
  String wipeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'اک وائپ باقی',
        other: '${count} وائپس باقی',
      );
  @override
  String needleRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: '۱ سوئیں باقی',
        other: '\u202B${count} سوئیاں باقی',
      );
  @override
  String glovesRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: '۱ بند دستا باقی',
        other: '\u202B${count} بند دستے باقی',
      );
  @override
  String bandageRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'ا پٹی باقی',
        other: '\u202B${count} پٹیاں باقی',
      );
  @override
  String administrationRouteUnitMl({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'ml',
        other: 'ml',
      );
  @override
  String administrationRouteUnitPill({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'گولی',
        other: 'گولیاں',
      );
  @override
  String administrationRouteUnitPatch({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'پیچ',
        other: 'پیچز',
      );
  @override
  String administrationRouteUnitPump({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'پمپ',
        other: 'پمپس',
      );
  @override
  String administrationRouteUnitSachet({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'ساشا',
        other: 'ساشے',
      );
  @override
  String administrationRouteUnitGram({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'گرام',
        other: 'گرام',
      );
  @override
  String administrationRouteUnitImplant({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'نصبه (امپلانٹ)',
        other: 'نصبے (امپلانٹز)',
      );
  @override
  String administrationRouteUnitSuppository({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'شافہ',
        other: 'شافے',
      );
  @override
  String administrationRouteUnitSpray({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
        count,
        one: 'اسپرے',
        other: 'اسپریز',
      );
}

/// The flat map containing all translations for locale <ur>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsUr {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'appTitle' => 'مونا',
      'nav_home' => 'مونا',
      'nav_intakes' => 'مدخل',
      'nav_levels' => 'لیولز',
      'nav_supplies' => 'ادویات',
      'takeAnIntake' => 'اک مدخل لیجیے',
      'addAnItem' => 'شے شامل',
      'empty_home' => 'ترتیبات میں شیڈیول شامل کر کے شروع کیجیے',
      'allDone' => 'سب مکمل!',
      'noIntakesDue' => 'آج کوئی مدخل نہیں',
      'upcoming' => 'عنقریب',
      'asNeeded' => 'ضرورت کے مطابق',
      'taken' => 'نوش شدہ',
      'yesterday' => 'گزشتہ کل',
      'tomorrow' => 'اگلا کل',
      'lastTaken' => 'آخری بار نوش شدہ',
      'neverTakenYet' => 'ابھی تک نوش نہیں کیا',
      'scheduleFrequencyDaily' => 'یومیہ',
      'scheduleFrequencyDailyDescription' => 'ہر دن، مقرر اوقات پر',
      'scheduleFrequencyInterval' => 'انتر',
      'scheduleFrequencyIntervalDescription' => 'ہر کچھ دن بعد',
      'scheduleFrequencyWeekly' => 'ہفتہ وار',
      'scheduleFrequencyWeeklyDescription' => 'ہفتے کے کچھ دن',
      'scheduleFrequencyMonthly' => 'مہانا',
      'scheduleFrequencyMonthlyDescription' => 'ہر مہینے ایک ہی دن',
      'scheduleFrequencyAsNeeded' => 'ضرورت کے تحت',
      'scheduleFrequencyAsNeededDescription' => 'کوئی مقرر شیڈیول نہیں',
      'newUpdateAvailable' => 'نئی پیش رفت دستیاب ہے\u202B!',
      'goToSettings' => 'ترتیبات میں جائیے',
      'settingsTitle' => 'ترتیبات',
      'notifications' => 'اطلاعات',
      'schedulesAndNotifications' => 'شیڈیول اور اطلاعات',
      'general' => 'عمومی',
      'schedules' => 'شیڈیولات',
      'noSchedules' => 'کوئی شیڈیول نہیں',
      'language' => 'زبان',
      'languageFollowDevice' => 'زبان آلہ کی پیروی',
      'enableNotifications' => 'اطلاعات فاعل',
      'enableNotificationsDescription' => 'یاد دہانی',
      'anchorToLastIntake' => 'آخری مدخل کے مطابق دوبارہ حساب',
      'anchorToLastIntakeDescription' =>
        'دوسرے مدخل کو آخری بار لینے کے پورے انتر کے بعد شیڈیول کرتا ہے',
      'notificationsDisabledTitle' => 'اطلاعات غیر فاعل ہیں',
      'clickToOpenSettings' => 'ترتیبات کھولنے کے لئے تھپتھپائیے',
      'exactRemindersDisabled' => 'ٹھیک یاد دہانی اوقات غیر فاعل ہیں',
      'remindersDelayed' =>
        'یاد دہانی میں دیر ہو سکتی ہے۔ تھپتھپا کر ترتیبات کھولیے۔',
      'medicalSettings' => 'طبی ترتیبات',
      'theme' => 'بناوٹ',
      'themeCustomizeColors' => 'ایپ کے رنگوں کو حسب ضرورت کیجیے',
      'customThemeEnabled' => 'حسب ضرورت بناوٹ',
      'themeGenerate' => 'تخلیق',
      'themeVariant' => 'منحرف',
      'themeContrast' => 'کنتر است',
      'themeContrastStandard' => 'معیاری',
      'themeContrastMedium' => 'درمیانی',
      'themeContrastHigh' => 'زیادہ',
      'autoUpdate' => 'خودکار-پیش رفت',
      'autoUpdateDescription' =>
        'ایپ کھلنے کے بعد خودکاری سے نئی پیش رفت دیکھتا ہے',
      'checkForUpdates' => 'پیش رفت کے لئے جانچ',
      'checkForUpdatesDescription' =>
        'تازہ ورژن کے لئے دستی دیکھیے\n\u202Bیہ آپ کو انٹرنیٹ سے جوڑ دے گا\n(کوئی کوائف نہیں بھیجا جائے گا)',
      'appVersion' => ({required Object version}) =>
          '\u202B\u202B\u202BMona ورژن ${version}',
      'exportFailed' => ({required Object error}) =>
          'پر آمد کرنا ناکام: \u202B${error}',
      'importDataTitle' => 'کوائف بر آمد',
      'importDataSubtitle' => '\u202BJSON ذخیرہ سے کوائف بحال کیجیے',
      'importDataOverwriteWarning' =>
        'یہ آپکے موجودہ کوائف کو ذخیرہ سے تبدیل کر دے گا۔ اس کاروائی کو سلجھایا نہیں جا سکتا۔ جاری رکھا جائے؟',
      'importConfirm' => 'بر آمد',
      'importSuccessfulTitle' => 'بر آمد کامیاب',
      'importRestartRequired' =>
        'بحال شدہ کوائف کی اطلاق کے لئے ایپ کی تجدید کیجیے۔',
      'closeApp' => 'ایپ بند',
      'importFailed' => ({required Object error}) =>
          'بر آمد کرنا ناکام: \u202B${error}',
      'updates' => 'پیش رافت',
      'dataManagement' => 'کوائف تنظیمات',
      'exportDataTitle' => 'کوائف پر آمد',
      'exportDataSubtitle' => 'اپنے کوائف کو \u202BJSON مسل میں محفوظ کیجیے',
      'units' => 'اکائی',
      'updateNoCompatibleApk' =>
        'آپ کے آلہ کے لئے کوئی مطابق پذیر پیش رفت نہیں ملی۔',
      'updateAppUpToDate' => '\u202B\u202Bآپ کا ایپ جدید ہے!',
      'updateCheckNetworkError' => 'پیش رفت کے لئے ابھی دیکھا نہ جا سکا۔',
      'updateDialogTitle' => 'پیش رفت دستیاب',
      'updateDialogBody' => (
              {required Object latest, required Object current}) =>
          '\u202B${latest} ورژن دستیاب ہے! (موجودہ: ${current})\n\nآپ کے آلہ کے لئے مطابق پذیر پیش رفت تنصیب کے لئے تیار ہے۔',
      'updateDownloadAndInstall' => 'ڈاؤنلوڈ اور نصب',
      'updateInstallPermissionRequired' =>
        'پیش رفت نصب کرنے کے لئے اجازت درکار ہے۔',
      'updateDownloadingTitle' => 'پیش رفت ڈاؤنلوڈ ہو رہی ہے...',
      'updateFailedOpenInstaller' => ({required Object message}) =>
          'تنصیب کار کھولنا ناکام: \u202B${message}',
      'updateDownloadFailed' => 'ڈاؤنلوڈ ناکام۔ براہ کرم اپنا رابطہ دیکھیے۔',
      'notificationMedicationReminderTitle' =>
        ({required Object scheduleName}) => '\u202B${scheduleName} لینے کا وقت',
      'notificationMedicationReminderBodyDate' => ({required Object date}) =>
          '\u202B${date} کے لئے شیڈیول',
      'notificationMedicationReminderBodyTime' => ({required Object time}) =>
          '\u202B${time} کے لئے شیڈیول',
      'notificationMedicationReminderBodyWeekday' =>
        ({required Object weekday}) => '\u202B${weekday} کے لئے شیڈیول',
      'addSchedule' => 'شیڈیول شمول',
      'addScheduleToGetStarted' => 'شروع ہونے کے لئے شیڈیول شامل کیجیے۔',
      'newSchedule' => 'نیا شیڈیول',
      'every' => 'ہر',
      'days' => 'دن',
      'dayOfMonth' => 'مہینے کا دن',
      'months' => 'مہینے',
      'startDate' => 'شروع تاریخ',
      'pickATime' => 'وقت منتخب کیجیے',
      'addIntakeTime' => 'وقت شامل',
      'editScheduleInfo' => 'شیڈیول معلومات کی ترمیم',
      'scheduling' => 'شیڈیول ہورہا ہے',
      'editSchedule' => 'شیڈیول ترمیم',
      'deleteSchedule' => ({required Object name}) => '\u202B${name} کو حذف؟',
      'addNotification' => 'اطلاع شامل',
      'empty_intakes' => 'نوش شدہ مدخل ادھر نمودار ہوں گی',
      'HrtCounter' => '\u202BHRT پر وقت',
      'HrtCounterDescription' =>
        '\u202Bآپ کتنے وقت سے HRT پر ہیں اور اپنی مکمل مدخل دکھائیے\u202B',
      'hrtWidgetPlaceholder' =>
        '\u202Bاپنی پہلی مدخل لاگ کرنے کے لئے Mona کھولیے',
      'hrtWidgetPreviewSample' => '\u202B8 مہینوں سے HRT پر',
      'hrtWidgetPreviewIntakeSample' => '16 مدخل لاگ شدہ',
      'startOfDay' => 'دن کا شروع',
      'startOfDayDescription' => ({required Object time}) =>
          '\u202B${time} سے پہلے کا وقت پچھلے دن کی جانب گنا جاتا ہے',
      'chooseSchedule' => 'شیڈیول منتخب کیجیے',
      'addSchedulesFirst' => 'پہلے شیڈیولات شامل کیجیے۔',
      'editIntake' => 'مدخل ترمیم',
      'date' => 'تاریخ',
      'amount' => 'مقدار',
      'takenAmount' => 'نوش شدہ مقدار',
      'wastedAmount' => 'ضائع شدہ مقدار',
      'none' => 'کوئی نہیں',
      'supplyItem' => 'سپلائی شے',
      'chooseItem' => 'شے منتخب کیجیے',
      'noItemsToAdd' => 'کوئی شے دستیاب نہیں',
      'injectionSide' => 'ٹیکا سائیڈ',
      'deleteIntake' => 'اس مدخل کو حذف کیا جائے؟',
      'takeMedication' => ({required Object scheduleName}) =>
          '\u202B${scheduleName} لیجیے',
      'takeIntake' => 'مدخل لیجیے',
      'intakeRecorded' => 'مدخل ریکارڈ ہوا',
      'getInvolved' => 'منصوبے کا حصہ بنیں',
      'reportBug' => 'خطا درج کریں',
      'reportBugDescription' => 'گٹ حب پر مسئلہ کھو لیں',
      'translateApp' => 'اس ایپ کا ترجمہ کریں',
      'translateAppDescription' => 'مونا کو ویب لٹ پر ترجمہ کرنے میں مدد کریں',
      'missingTranslation' => 'کوئی ترجمہ غائب ہے؟',
      'donate' => 'عطیہ کریں',
      'donateDescription' => '\u202B\u202B\u202Bمونا کی Ko-fi پر پاسداری کریں',
      'backupSaved' => 'ذخیرہ حفظ ہوا',
      'secretSettings' => 'خفیہ ترتیبات',
      'slimeMode' => 'سلائم اسلوب',
      'LevelsCalibration' => 'قطر سنجی',
      'LevelsCalibrationDescription' => 'بلڈ ٹیسٹ کی بنا پر قطر سنجی',
      'notes' => '\u202Bکیفیت نامہ (نوٹس)',
      'injectionType' => 'ٹیکا کی قسم',
      'intramuscular' => '\u202Bعضلاتی (intramuscular)',
      'subcutaneous' => 'زیر جلدی',
      'microliters' => 'μL',
      'milliliters' => 'mL',
      'empty_levels' =>
        'شروعات کے لئے بلڈ ٹیسٹ یا ایسٹراڈیول (مہیجۂ زن) ٹیکا شامل کریں',
      'bloodTestsTitle' => 'بلڈ ٹیسٹس',
      'estradiolLevelsTitle' => 'ایسٹراڈیول (مہیجۂ زن) سطحیں',
      'week' => 'ہفتہ',
      'twoWeeks' => '۲ ہفتے',
      'threeMonths' => '۳ مہینے',
      'sixMonths' => '۶ مہینے',
      'month' => 'مہینہ',
      'year' => 'سال',
      'empty_blood_tests' =>
        '\u202B\u202B\u202B\u202B\u202Bلیے گئے بلڈ ٹیسٹس ادھر نمودار ہوں گے۔ شامل بٹن کو استعمال کر کے شروعات کریں!',
      'addBloodTest' => 'بلڈ ٹیسٹ شامل کریں',
      'editBloodTest' => 'بلڈ ٹیسٹ کی ترمیم',
      'newBloodTest' => 'نیا بلڈ ٹیسٹ',
      'deleteBloodTest' => 'اس بلڈ ٹیسٹ کو ہرج کیا جائے؟',
      'estradiolLevelLabel' => 'ایسٹراڈیول (مہیجۂ زن) سطح',
      'testosteroneLevelLabel' => 'ٹیسٹاسٹیرون سطح',
      'bloodTestDateLabel' => 'ٹیسٹ کی تاریخ',
      'chartNowConcentration' => ({required Object value}) =>
          'ابھی \u202B${value}',
      'chartBloodTestLevelTooltip' => (
              {required Object date, required Object level}) =>
          '\u202B\u202B\u202B${date}: ${level}',
      'chartLevelTooltip' => ({required Object date, required Object level}) =>
          '\u202B\u202B${date}: ${level}',
      'empty_supplies' => 'کوئی سپلائِ نہیں۔ شروع کرنے کے لئے شے شامل کریں۔',
      'newItem' => 'نئی شے',
      'adminRoute' => 'انتظامیہ رستہ',
      'totalAmount' => 'کل مقدار',
      'concentration' => 'مرکوزیت',
      'dosePerUnitLabel' => ({required Object unit}) =>
          'خوراک فی \u202B\u202B\u202B${unit}',
      'editItem' => 'شے کی ترمیم کریں',
      'usedAmount' => 'استعمال شدہ مقدار',
      'deleteItem' => ({required Object name}) =>
          '\u202B\u202B\u202B${name} کو ہرج کیا جائے؟',
      'allItemsFilter' => 'کل',
      'medicationItemsFilter' => 'دوا',
      'genericItems' => 'قابل صرف (کنسیومیبلز)',
      'medicationItemType' => 'دوا',
      'genericItemType' => 'قابل صرف (کنسیومیبل)',
      'supplyType' => 'قسم',
      'syringe' => 'محاقن (سرنجیں)',
      'wipe' => 'وائپپس',
      'needle' => 'سوئیاں',
      'gloves' => 'بند دستے',
      'bandage' => 'پٹیاں',
      'addWastedAmount' => 'ضائع کردہ مقدار شامل کریں',
      'clear' => 'صاف',
      'deadSpace' => 'مردہ جگہ',
      'addDeadSpace' => 'مردہ جگہ شامل کریں',
      'suggested' => 'تجویز کردہ',
      'deadSpaceStandard' => 'معیاری',
      'deadSpaceLowDeadSpaceSyringe' => 'کم مردہ جگہ ولی سرنج',
      'deadSpaceLowDeadSpaceNeedle' => 'کم مردہ جگہ والی سوئی',
      'deadSpaceFixedNeedle' => 'مقرر کردہ سوئی سرنج',
      'deadSpaceCustom' => 'حسب ضرورت',
      'enterDeadSpace' => 'مردہ جگہ درج کریں',
      'syringeType' => 'سرنج کی قسم',
      'needleType' => 'سوئی کی قسم',
      'notSpecified' => 'متعین نہیں کردہ',
      'syringeTypeStandard' => 'معیاری',
      'syringeTypeLowDeadSpace' => 'کم مردہ جگہ',
      'syringeTypeFixedNeedle' => 'مقرر کردہ سوئی',
      'needleTypeStandard' => 'معیاری',
      'needleTypeLowDeadSpace' => 'کم مردہ جگہ',
      'add' => 'شامل',
      'save' => 'حفظ',
      'cancel' => 'منسوخ',
      'ok' => 'ٹھیک ہے',
      'next' => 'اگلا',
      'delete' => 'حذف',
      'deleteElement' => 'اس شے کو حذف کیا جائے؟',
      'irreversibleAction' => 'اس کاروائی کو سلجھایا نہیں جا سکتا۔',
      'name' => 'نام',
      'molecule' => 'سالمہ (مولیکیول)',
      'ester' => 'اسٹر',
      'estradiol' => 'ایسٹراڈیول (مہیجۂ زن)',
      'progesterone' => 'پروجیسٹرون',
      'testosterone' => 'ٹیسٹاسٹیرون',
      'nandrolone' => 'نینڈرولون',
      'dihydrotestosterone' => 'ڈائی ہائیڈرو ٹیسٹوسٹیرون',
      'spironolactone' => 'اسپیرونولیکٹون',
      'cyproteroneAcetate' => 'سائپروٹیرون ایسیٹیٹ',
      'leuprorelinAcetate' => 'لیوپروریلن ایسیٹیٹ',
      'bicalutamide' => 'بائیکالوٹامائیڈ',
      'decapeptyl' => 'ڈیکاپیپٹائل',
      'raloxifene' => 'رالوکسیفین',
      'tamoxifen' => 'ٹاموکسیفن',
      'finasteride' => 'فناسٹرائیڈ',
      'dutasteride' => 'ڈوٹاسٹرائیڈ',
      'minoxidil' => 'مینوکسڈل',
      'pioglitazone' => 'پیوگلیٹازون',
      'enanthate' => 'اینانتھیٹ',
      'valerate' => 'ویلیریٹ',
      'cypionate' => 'سائپونیٹ',
      'undecylate' => 'انڈی سائیکلیٹ',
      'benzoate' => 'بینزوئٹ',
      'cypionateSuspension' => 'سائپونیٹ سسپنشن',
      'medicationEstradiolEnanthate' => 'ایسٹراڈیول اینانتھیٹ',
      'medicationEstradiolValerate' => 'ایسٹراڈیول ویلیریٹ',
      'medicationEstradiolCypionate' => 'ایسٹراڈیول سائپیونیٹ',
      'medicationEstradiolUndecylate' => 'ایسٹراڈیول انڈیسائلیٹ',
      'medicationEstradiolBenzoate' => 'ایسٹراڈیول بینزوئٹ',
      'medicationEstradiolCypionateSuspension' => 'ایسٹراڈیول سائپیونیٹ سسپنشن',
      'medicationTestosteroneEnanthate' => 'ٹیسٹوسٹیرون اینانتھیٹ',
      'medicationTestosteroneValerate' => 'ٹیسٹوسٹیرون ویلیریٹ',
      'medicationTestosteroneCypionate' => 'ٹیسٹوسٹیرون سائپونیٹ',
      'medicationTestosteroneUndecylate' => 'ٹیسٹوسٹیرون انڈیسائلیٹ',
      'medicationTestosteroneBenzoate' => 'ٹیسٹوسٹیرون بینزوئٹ',
      'medicationTestosteroneCypionateSuspension' =>
        'ٹیسٹوسٹیرون سائپیونیٹ سسپنشن',
      'injection' => 'ٹیکا',
      'oral' => 'زبانی',
      'sublingual' => 'زیر زبان',
      'patch' => 'پیچ',
      'gel' => 'جیل',
      'implant' => 'نصبه (امپلانٹ)',
      'suppository' => 'شافہ',
      'transdermalSpray' => 'ٹرانسڈرمل اسپرے',
      'transdermalDrops' => 'ٹرانسڈرمل قطرے',
      'deliveryForm' => 'شکل',
      'deliveryFormPump' => 'پمپ',
      'deliveryFormSachet' => 'ساشے',
      'deliveryFormGram' => 'ٹیوب',
      'unitMilligram' => 'mg',
      'unitMicrogramPerDay' => 'µg/\u202B\u202Bدن',
      'unitPgPerMl' => 'pg/mL',
      'unitPmolPerL' => 'pmol/L',
      'unitNgPerDl' => 'ng/dL',
      'unitNmolPerL' => 'nmol/L',
      'unitNgPerMl' => 'ng/mL',
      'unitNgPerL' => 'ng/L',
      'unitMicrogramPerL' => 'µg/L',
      'valueComparisonEqual' => 'برابر',
      'valueComparisonBelow' => 'کم یا برابر',
      'valueComparisonAbove' => 'زیادہ یا برابر',
      'injectionSideLeft' => 'بائیں',
      'injectionSideRight' => 'دائیں',
      'placementLeft' => 'بائیں جانب',
      'placementRight' => 'دائیں جانب',
      'placementLeftThigh' => 'بائیں ران',
      'placementRightThigh' => 'دائیں ران',
      'placementLeftArm' => 'بایاں بازو',
      'placementRightArm' => 'دایاں بازو',
      'placementLeftButtock' => 'بایاں کولھا',
      'placementRightButtock' => 'دایاں کولھا',
      'placementLeftAbdomen' => 'بایاں بطن',
      'placementRightAbdomen' => 'دایاں بطن',
      'applicationSites' => 'لگانے کی جگاہیں',
      'applicationSitesDescription' =>
        'ان جگہوں کا انتظام کریں جہاں آپ لگاتے ہیں',
      'applicationSitesInstructions' =>
        'ان جگہوں کا انتظام کریں جہاں آپ لگاتے ہیں۔ جگہیں آپ کی مدخل تاریخ کی بنیاد پر تجویز کی جاتی ہیں۔ دیر تک دبا کر ترتیب دیں۔',
      'addApplicationSite' => 'جگہ شامل کریں',
      'customSiteLabel' => 'حسب ضرورت جگہ کا نام',
      'noApplicationSitesYet' => 'ابھی تک کوئی جگہ نہیں',
      'addSiteToGetStarted' => 'شروعات کرنے کے لئے نیچے جگہ شامل کریں۔',
      'placementSuggestionPerScheduleTitle' => 'شیڈول کی بنا پر تجویز کیا جائے',
      'placementSuggestionPerScheduleDescription' =>
        'اگلی جگہ کی تجویز کو اس صرف اس شیڈول کی تاریخ کی بنیاد پر کیا جائے۔',
      'requiredField' => 'فیلڈ درکار',
      'mustBePositiveNumber' => 'مثبت نمبر ہونا چاہیے',
      'mustBeBetween1And28' => '۱ تا ۲۸ کے درمیاں میں ہونا چاہیے',
      'mustBeAtMost' => ({required Object max}) =>
          '\u202Bزیادہ سے زیادہ ${max} ہونا چاہیے',
      'invalidTotalAmount' => 'نا جائز کل مقدار',
      'cannotExceedTotalCapacity' => 'کل گنجائش سے تجاوز نہیں کیا جا سکتا',
      'daysAgoCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: '\u202B\u202B\u202B${count} دن قبل',
            other: '\u202B${count} دن قبل',
          ),
      'inDaysCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: '\u202B${count} دن میں\u202B',
            other: '\u202B${count} دنوں میں',
          ),
      'scheduleFrequencyEveryNDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'ہر دن',
            other: 'ہر \u202B${count} دن بعد',
          ),
      'scheduleFrequencyOnDayEveryNMonths' => (
              {required num count, required Object day}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: '\u202B${day} دن، ہر مہینے',
            other: '\u202B${day} دن، ہر ${count} مہینے',
          ),
      'schedulesCreated' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: '\u202B${count} بنایا',
            other: '\u202B${count} بنائے',
          ),
      'onHrtForDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'اک دن سے \u202BHRT پر',
            other: '\u202B${count} دنوں سے HRT پر',
          ),
      'onHrtForWeeks' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'اک ہفتے سے \u202BHRT پر',
            other: '\u202B${count} ہفتوں سے HRT پر',
          ),
      'onHrtForMonths' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: '\u202Aاک مہینے سے \u202B\u202B\u202B\u202BHRT پر',
            other: '\u202B${count} مہینوں سے \u202BHRT پر',
          ),
      'onHrtForYears' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'اک سال سے \u202BHRT پر',
            other: '\u202B${count} سال سے HRT پر',
          ),
      'intakesLoggedCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'اک مدخل لاگ شدہ',
            other: '\u202B${count} مدخل لاگ شدہ',
          ),
      'remaining' => ({required num count, required Object unit}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'اک باقی',
            other: '\u202B${count} ${unit} باقی',
          ),
      'syringeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: '۱ سرنج باقی',
            other: '${count} سرنجیں باقی',
          ),
      'wipeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'اک وائپ باقی',
            other: '${count} وائپس باقی',
          ),
      'needleRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: '۱ سوئیں باقی',
            other: '\u202B${count} سوئیاں باقی',
          ),
      'glovesRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: '۱ بند دستا باقی',
            other: '\u202B${count} بند دستے باقی',
          ),
      'bandageRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'ا پٹی باقی',
            other: '\u202B${count} پٹیاں باقی',
          ),
      'administrationRouteUnitMl' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'ml',
            other: 'ml',
          ),
      'administrationRouteUnitPill' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'گولی',
            other: 'گولیاں',
          ),
      'administrationRouteUnitPatch' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'پیچ',
            other: 'پیچز',
          ),
      'administrationRouteUnitPump' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'پمپ',
            other: 'پمپس',
          ),
      'administrationRouteUnitSachet' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'ساشا',
            other: 'ساشے',
          ),
      'administrationRouteUnitGram' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'گرام',
            other: 'گرام',
          ),
      'administrationRouteUnitImplant' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'نصبه (امپلانٹ)',
            other: 'نصبے (امپلانٹز)',
          ),
      'administrationRouteUnitSuppository' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'شافہ',
            other: 'شافے',
          ),
      'administrationRouteUnitSpray' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ur'))(
            count,
            one: 'اسپرے',
            other: 'اسپریز',
          ),
      _ => null,
    };
  }
}
