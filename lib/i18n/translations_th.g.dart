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
class TranslationsTh extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsTh(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.th,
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

  /// Metadata for the translations of <th>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsTh _root = this; // ignore: unused_field

  @override
  TranslationsTh $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsTh(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appTitle => 'Mona';
  @override
  String get nav_home => 'Mona';
  @override
  String get nav_intakes => 'การเทคฮอร์โมน';
  @override
  String get nav_levels => 'ระดับ';
  @override
  String get nav_supplies => 'สต็อก';
  @override
  String get takeAnIntake => 'ทานยา';
  @override
  String get addAnItem => 'เพื่มสต็อก';
  @override
  String get empty_home => 'เริ่มด้วยการเพื่มตารางเวลาในการตั้งค่า';
  @override
  String get allDone => 'ครบหมดแล้ว!';
  @override
  String get noIntakesDue => 'ไม่มีโดสที่ต้องรับเพิ่มในวันนี้';
  @override
  String get upcoming => 'เร็วๆนี้';
  @override
  String get taken => 'ทานแล้ว';
  @override
  String get yesterday => 'เมื่อวาน';
  @override
  String get tomorrow => 'พรุ่งนี้';
  @override
  String get lastTaken => 'ทานไป';
  @override
  String get neverTakenYet => 'ยังไม่เคยทาน';
  @override
  String get scheduleFrequencyDaily => 'ทุกวัน';
  @override
  String get scheduleFrequencyInterval => 'เป็นระยะ';
  @override
  String get scheduleFrequencyWeekly => 'ทุกสัปดาห์';
  @override
  String get newUpdateAvailable => 'มีอัพเดตใหม่!';
  @override
  String get goToSettings => 'ไปที่การตั้งค่า';
  @override
  String get settingsTitle => 'การตั้งค่า';
  @override
  String get notifications => 'การแจ้งเตือน';
  @override
  String get schedulesAndNotifications => 'กำหนดเวลาและการแจ้งเตือน';
  @override
  String get general => 'ทั่วไป';
  @override
  String get schedules => 'ตารางเวลา';
  @override
  String get noSchedules => 'ไม่มีตารางเวลา';
  @override
  String get language => 'ภาษา';
  @override
  String get languageFollowDevice => 'ตามภาษาของระบบ';
  @override
  String get enableNotifications => 'เปิดการแจ้งเตือน';
  @override
  String get enableNotificationsDescription => 'ส่งการแจ้งเตือน';
  @override
  String get notificationsDisabledTitle => 'การแจ้งเตือนถูกปิดไว้';
  @override
  String get clickToOpenSettings => 'แตะเพื่อเปิดการตั้งค่า';
  @override
  String get exactRemindersDisabled => 'การแจ้งเตือนแบบตรงเวลาได้ปิดอยู่';
  @override
  String get remindersDelayed =>
      'การแจ้งเตือนอาจล่าช้าได้ แตะเพื่อเปิดการตั้งค่า';
  @override
  String get autoUpdate => 'อัพเดตอัตโนมัติ';
  @override
  String get autoUpdateDescription => 'ตรวจหาอัพเดตโดยอัตโนมัติตอนเปิดแอพ';
  @override
  String get checkForUpdates => 'ตรวจหาอัพเดตใหม่';
  @override
  String get checkForUpdatesDescription =>
      'ตรวจหาอัพเดตใหม่\nต้องมีการเชื่อมต่ออินเทอร์เน็ต\n(ไม่มีข้อมูลใดๆออกนอกเครื่อง)';
  @override
  String appVersion({required Object version}) => 'Mona เวอร์ชั่น ${version}';
  @override
  String exportFailed({required Object error}) => 'นำออกล้มเหลว: ${error}';
  @override
  String get importDataTitle => 'นำเข้าข้อมูล';
  @override
  String get importDataSubtitle => 'กู้คืนข้อมูลจากแบ็คอัพ JSON';
  @override
  String get importDataOverwriteWarning =>
      'จะแทนที่ข้อมูลทั้งหมดด้วยข้อมูลจากแบ็คอัพ โดยที่ย้อนกลับไม่ได้ ทำต่อ?';
  @override
  String get importConfirm => 'นำเข้า';
  @override
  String get importSuccessfulTitle => 'นำเข้าสำเร็จ';
  @override
  String get importRestartRequired =>
      'โปรดปิดแล้วเปิดแอพใหม่เพื่อให้ข้อมูลที่กู้คืนมาแสดงผล';
  @override
  String get closeApp => 'ปิดแอพ';
  @override
  String importFailed({required Object error}) => 'นำเข้าล้มเหลว: ${error}';
  @override
  String get updates => 'อัพเดต';
  @override
  String get dataManagement => 'การจัดการข้อมูล';
  @override
  String get exportDataTitle => 'ส่งออกข้อมูล';
  @override
  String get exportDataSubtitle => 'บันทึกข้อมูลไปยังไฟล์ JSON';
  @override
  String get units => 'หน่วย';
  @override
  String get updateNoCompatibleApk => 'ไม่มีอัพเดตที่รับรองระบบของคุณ';
  @override
  String get updateAppUpToDate => 'แอพเป็นเวอร์ชั่นล่าสุดแล้ว';
  @override
  String get updateCheckNetworkError => 'ไม่สามารถตรวจสอบอัพเดทในขณะนี้ได้';
  @override
  String get updateDialogTitle => 'มีอัพเดตใหม่';
  @override
  String updateDialogBody({required Object latest, required Object current}) =>
      'มีเวอร์ชั่นใหม่ ${latest} (ติดตั้งอยู่: ${current})\n\nมีอัพเดตใหม่ที่พร้อมที่จะติดตั้งแล้ว';
  @override
  String get updateDownloadAndInstall => 'ดาวน์โหลดและติดตั้ง';
  @override
  String get updateInstallPermissionRequired =>
      'ต้องอนุญาตการติดตั้งอัพเดตก่อน';
  @override
  String get updateDownloadingTitle => 'กำลังดาวน์โหลดอัพเดต…';
  @override
  String updateFailedOpenInstaller({required Object message}) =>
      'เปิดตัวติดตั้งล้มเหลว: ${message}';
  @override
  String get updateDownloadFailed =>
      'ดาวน์โหลดล้มเหลว โปรดตรวจสอบเครือข่ายของคุณ';
  @override
  String notificationMedicationReminderTitle({required Object scheduleName}) =>
      'เวลาทาน ${scheduleName}';
  @override
  String notificationMedicationReminderBodyDate({required Object date}) =>
      'กำหนดไว้วันที่ ${date}';
  @override
  String notificationMedicationReminderBodyTime({required Object time}) =>
      'กำหนดไว้เวลา ${time}';
  @override
  String notificationMedicationReminderBodyWeekday({required Object weekday}) =>
      'กำหนดไว้วัน${weekday}';
  @override
  String get addSchedule => 'เพื่มตารางเวลา';
  @override
  String get addScheduleToGetStarted => 'เพื่มตารางเวลาเพื่อเรื่ม';
  @override
  String get newSchedule => 'ตารางเวลาใหม่';
  @override
  String get every => 'ทุกๆ';
  @override
  String get days => 'วัน';
  @override
  String get startDate => 'วันที่เรื่ม';
  @override
  String get pickATime => 'เลือกเวลา';
  @override
  String get addIntakeTime => 'เพื่มเวลา';
  @override
  String get editScheduleInfo => 'แก้ไขข้อมูลยา';
  @override
  String get scheduling => 'การจัดเวลา';
  @override
  String get editSchedule => 'แก้ไขข้อมูลยา';
  @override
  String deleteSchedule({required Object name}) => 'ลบ ${name}?';
  @override
  String get addNotification => 'เพื่มการแจ้งเตือน';
  @override
  String get empty_intakes => 'ยาที่ทานแล้วจะมาอยู่ที่นี่';
  @override
  String get chooseSchedule => 'เลือกตารางเวลา';
  @override
  String get addSchedulesFirst => 'เพื่มตารางเวลาก่อน';
  @override
  String get editIntake => 'แก้ไขการเทคฮอร์โมน';
  @override
  String get date => 'วันที่';
  @override
  String get amount => 'ปริมาณ';
  @override
  String get takenAmount => 'ปริมาณ';
  @override
  String get wastedAmount => 'เสียไป';
  @override
  String get none => 'ไม่มี';
  @override
  String get supplyItem => 'ของในสต็อก';
  @override
  String get injectionSide => 'ข้างที่ฉีด';
  @override
  String get deleteIntake => 'ลบโดสยานี้?';
  @override
  String takeMedication({required Object scheduleName}) =>
      'ทาน ${scheduleName}';
  @override
  String get takeIntake => 'ทานโดสยา';
  @override
  String get intakeRecorded => 'บันทึกการเทคฮอร์โมนแล้ว';
  @override
  String get deadSpace => 'ปริมาณเว้นเปล่า';
  @override
  String get notes => 'บันทึก';
  @override
  String get microliters => 'ไมโครลิตร';
  @override
  String get milliliters => 'มิลลิลิตร';
  @override
  String get bloodTestsTitle => 'การตรวจเลือด';
  @override
  String get empty_blood_tests =>
      'ผลตรวจเลือดจะมาขึ้นที่นี่ เรื่มด้วยการกดปุ่ม “เพื่ม”';
  @override
  String get addBloodTest => 'เพิ่มผลตรวจเลือด';
  @override
  String get editBloodTest => 'แก้ไขผลตรวจเลือด';
  @override
  String get newBloodTest => 'ผลตรวจเลือดใหม่';
  @override
  String get deleteBloodTest => 'ลบผลตรวจเลือดนี้ใหม';
  @override
  String get estradiolLevelLabel => 'ระดับเอสตราไดออล';
  @override
  String get testosteroneLevelLabel => 'ระดับเทสโทสเตอโรน';
  @override
  String get bloodTestDateLabel => 'วันที่ตรวจ';
  @override
  String chartNowConcentration({required Object value}) => 'ตอนนี้ ${value}';
  @override
  String chartBloodTestLevelTooltip(
          {required Object date, required Object level}) =>
      'ณ ${date}: ${level}';
  @override
  String chartLevelTooltip({required Object date, required Object level}) =>
      'ณ ${date}: ${level}';
  @override
  String get empty_supplies => 'ไม่มีสต็อกอยู่ โปรดเพื่มสต็อก';
  @override
  String get newItem => 'สต็อกใหม่';
  @override
  String get adminRoute => 'วิธีนำเข้าร่างกาย';
  @override
  String get totalAmount => 'ปริมาณทั้งหมด';
  @override
  String get concentration => 'ความเข้มข้น';
  @override
  String get editItem => 'แก้ไขสต็อก';
  @override
  String get usedAmount => 'ปริมาณที่ใช้ไป';
  @override
  String deleteItem({required Object name}) => 'ลบ ${name}?';
  @override
  String get allItemsFilter => 'ทั้งหมด';
  @override
  String get medicationItemsFilter => 'ยา';
  @override
  String get genericItems => 'ของใช้';
  @override
  String get medicationItemType => 'ยา';
  @override
  String get genericItemType => 'ของใช้';
  @override
  String get supplyType => 'ชนิด';
  @override
  String get syringe => 'กระบอกฉีดยา';
  @override
  String get wipe => 'ผ้าเช็ด';
  @override
  String get needle => 'เข็มฉีดยา';
  @override
  String get gloves => 'ถุงมือ';
  @override
  String get bandage => 'พลาสเตอร์';
  @override
  String get add => 'เพื่ม';
  @override
  String get save => 'บันทึก';
  @override
  String get cancel => 'ยกเลิก';
  @override
  String get next => 'ถัดไป';
  @override
  String get delete => 'ลบ';
  @override
  String get deleteElement => 'ลบสต็อกนี้ใหม?';
  @override
  String get irreversibleAction => 'จะไม่สามารถย้อนกลับได้';
  @override
  String get name => 'ชื่อ';
  @override
  String get molecule => 'ชนิดยา';
  @override
  String get ester => 'เอสเทอร์';
  @override
  String get estradiol => 'เอสตราไดออล';
  @override
  String get progesterone => 'โปรเจสเตอโรน';
  @override
  String get testosterone => 'เทสโทสเตอโรน';
  @override
  String get nandrolone => 'นันโดรโลน';
  @override
  String get dihydrotestosterone => 'ไดไฮโดรเทสโทสเตอโรน';
  @override
  String get spironolactone => 'สไปโรโนแลคโทน';
  @override
  String get cyproteroneAcetate => 'ไซโปรเทอโรน อะซิเตท';
  @override
  String get leuprorelinAcetate => 'ลิวโปรเรลิน อะซิเตท';
  @override
  String get bicalutamide => 'บิคาลูทาไมด์';
  @override
  String get decapeptyl => 'เดแคปติล';
  @override
  String get raloxifene => 'ราลอกซิเฟน';
  @override
  String get tamoxifen => 'ทาม็อกซิเฟน';
  @override
  String get finasteride => 'ฟินาสเตอไรด์';
  @override
  String get dutasteride => 'ดูทาสเตอไรด์';
  @override
  String get minoxidil => 'มิน็อกซิดิล';
  @override
  String get pioglitazone => 'ปิโอไกลตาโซน';
  @override
  String get enanthate => 'เอนันเทต';
  @override
  String get valerate => 'วาเลอเรต';
  @override
  String get cypionate => 'ไซพิโอเนต';
  @override
  String get undecylate => 'อันเดซิเลต';
  @override
  String get benzoate => 'เบนโซเอต';
  @override
  String get cypionateSuspension => 'สารแขวนลอยไซพิโอเนต';
  @override
  String get medicationEstradiolEnanthate => 'เอสตราไดออล เอนันเทต';
  @override
  String get medicationEstradiolValerate => 'เอสตราไดออล วาเลอเรต';
  @override
  String get medicationEstradiolCypionate => 'เอสตราไดออล ไซพิโอเนต';
  @override
  String get medicationEstradiolUndecylate => 'เอสตราไดออล อันเดซิเลต';
  @override
  String get medicationEstradiolBenzoate => 'เอสตราไดออล เบนโซเอต';
  @override
  String get medicationEstradiolCypionateSuspension =>
      'สารแขวนลอยในเอสตราไดออล ไซพิโอเนต';
  @override
  String get medicationTestosteroneEnanthate => 'เทสโทสเตอโรน เอนันเทต';
  @override
  String get medicationTestosteroneValerate => 'เทสโทสเตอโรน วาเลอเรต';
  @override
  String get medicationTestosteroneCypionate => 'เทสโทสเตอโรน ไซพิโอเนต';
  @override
  String get medicationTestosteroneUndecylate => 'เทสโทสเตอโรน อันเดซิเลต';
  @override
  String get medicationTestosteroneBenzoate => 'เทสโทสเตอโรน เบนโซเอต';
  @override
  String get medicationTestosteroneCypionateSuspension =>
      'สารแขวนลอยในเทสโทสเตอโรน ไซพิโอเนต';
  @override
  String get injection => 'ยาฉีด';
  @override
  String get oral => 'ยาทาน';
  @override
  String get sublingual => 'ยาแช่ใต้ลิ้น';
  @override
  String get patch => 'แผ่นแปะ';
  @override
  String get gel => 'ยาเจล';
  @override
  String get implant => 'ยาเม็ดแบบฝัง';
  @override
  String get suppository => 'ยาเหน็บทวาร';
  @override
  String get transdermalSpray => 'สเปรย์ซึมผิวหนัง';
  @override
  String get transdermalDrops => 'ยาหยอดซึมผิวหนัง';
  @override
  String get unitMilligram => 'มิลลิกรัม';
  @override
  String get unitPgPerMl => 'พิโกกรัม/มิลลิลิตร';
  @override
  String get unitPmolPerL => 'พิโกโมล/มิลลิลิตร';
  @override
  String get unitNgPerDl => 'นาโนกรัม/เดซิลิตร';
  @override
  String get unitNmolPerL => 'นาโนโมล/ลิตร';
  @override
  String get injectionSideLeft => 'ซ้าย';
  @override
  String get injectionSideRight => 'ขวา';
  @override
  String get placementLeft => 'ด้านซ้าย';
  @override
  String get placementRight => 'ด้านขวา';
  @override
  String get requiredField => 'ต้องใส่';
  @override
  String get mustBePositiveNumber => 'ต้องเป็นตัวเลขมากกว่า 0';
  @override
  String get invalidTotalAmount => 'จำนวนรวมผิดรูปแบบ';
  @override
  String get cannotExceedTotalCapacity => 'จำนวนเกินรวมไม่ได้';
  @override
  String get medicalSettings => 'การใช้ยา';
  @override
  String get theme => 'ธีม';
  @override
  String get themeCustomizeColors => 'ปรับแต่งสีสัน';
  @override
  String get customThemeEnabled => 'ไม่ใช้ธีมของระบบ';
  @override
  String get themeGenerate => 'สุ่มธีมสีใหม่';
  @override
  String get themeVariant => 'ธีมสี';
  @override
  String get themeContrast => 'ระดับการตัดสี';
  @override
  String get themeContrastStandard => 'ปกติ';
  @override
  String get themeContrastMedium => 'ปานกลาง';
  @override
  String get themeContrastHigh => 'สูง';
  @override
  String get placementLeftThigh => 'ต้นขาด้านซ้าย';
  @override
  String get placementRightThigh => 'ต้นขาด้านขวา';
  @override
  String get placementLeftArm => 'แขนด้านซ้าย';
  @override
  String get placementRightArm => 'แขนด้านขวา';
  @override
  String get placementLeftButtock => 'แก้มก้นฝั่งซ้าย';
  @override
  String get placementRightButtock => 'แก้มก้นฝั่งขวา';
  @override
  String get placementLeftAbdomen => 'ช่องท้องด้านซ้าย';
  @override
  String get placementRightAbdomen => 'ช่องท้องด้านขวา';
  @override
  String get applicationSitesDescription => 'จัดการตำแหน่งฉีดยาต่างๆ';
  @override
  String get addApplicationSite => 'เพื่มตำแหน่ง';
  @override
  String get customSiteLabel => 'กำหนดตำแหน่งเอง';
  @override
  String get noApplicationSitesYet => 'ยังไม่มีตำแหน่ง';
  @override
  String get addSiteToGetStarted => 'โปรดเพื่มตำแหน่ง';
  @override
  String get placementSuggestionPerScheduleTitle =>
      'แนะนำตำแหน่งฉีดโดยแยกตาราง';
  @override
  String get placementSuggestionPerScheduleDescription =>
      'แนะนำตำแหน่งฉีดถัดไปตามประวัติการฉีดของตารางเวลานั้นๆเท่านั้น';
  @override
  String get scheduleFrequencyMonthly => 'ทุกเดือน';
  @override
  String get dayOfMonth => 'วันที่';
  @override
  String get months => 'เดือน';
  @override
  String get mustBeBetween1And28 => 'ระหว่างวันที่ 1 ถึง 28 เท่านั้น';
  @override
  String get HrtCounterDescription =>
      'แสดงว่าคุณเทคฮอร์โมนมานานขนาดใหนและเทคกี่ครั้ง';
  @override
  String get asNeeded => 'ตามที่ต้องการ';
  @override
  String get scheduleFrequencyDailyDescription => 'ทุกวัน ตามเวลาที่กำหนด';
  @override
  String get scheduleFrequencyAsNeeded => 'ตามที่ต้องการกำหนดเอง';
  @override
  String get reportBug => 'แจ้งบัคที่พบ';
  @override
  String get reportBugDescription => 'รายงานปัญหาใน GitHub';
  @override
  String get translateApp => 'ช่วยแปลแอพนี้';
  @override
  String get translateAppDescription => 'ช่วยแปล Mona บน Weblate';
  @override
  String get missingTranslation => 'มีการแปลตรงไหนบกพร่องไหม?';
  @override
  String get donate => 'บริจาค';
  @override
  String get donateDescription => 'สนับสนุน Mona บน Ko-fi';
  @override
  String get scheduleFrequencyIntervalDescription => 'วันเว้นวัน ตามที่กำหนด';
  @override
  String get scheduleFrequencyWeeklyDescription => 'ทุกสัปดาห์ ในวันที่กำหนด';
  @override
  String get scheduleFrequencyMonthlyDescription => 'ทุกเดือน ในวันที่กำหนด';
  @override
  String get scheduleFrequencyAsNeededDescription => 'ไม่กำหนดเวลา';
  @override
  String get anchorToLastIntake => 'คำนวณจากโดสก่อนหน้า';
  @override
  String get getInvolved => 'ช่วยเหลือเรา';
  @override
  String get backupSaved => 'สำรองข้อมูลสำเร็จ';
  @override
  String get anchorToLastIntakeDescription =>
      'จัดเวลาการเทคครั้งต่อไปหลังจากการเทคครั้งส่าสุดเต็มตามระยะห่างที่ตั้งไว้';
  @override
  String get secretSettings => 'การตั้งค่าลับ';
  @override
  String get slimeMode => 'โหมด Slime';
  @override
  String get HrtCounter => 'ระยะเวลาที่เทคฮอร์โมนมาแล้ว';
  @override
  String get hrtWidgetPlaceholder => 'เปิด Mona เพื่อเพื่มการเทคครั้งแรก';
  @override
  String get hrtWidgetPreviewSample => 'เทคฮอร์โมนมาแล้ว 8 เดือน';
  @override
  String get hrtWidgetPreviewIntakeSample => 'บันทึกไปแล้ว 16 ครั้ง';
  @override
  String get startOfDay => 'เรื่มวัน';
  @override
  String startOfDayDescription({required Object time}) =>
      'เวลาก่อน ${time} นับไปสู่วันที่แล้ว';
  @override
  String get chooseItem => 'เลือกของ';
  @override
  String get noItemsToAdd => 'ไม่มีของให้เลือก';
  @override
  String get injectionType => 'ชนิดการฉีดยา';
  @override
  String get intramuscular => 'ภายในกล้ามเนื้อ';
  @override
  String get subcutaneous => 'ใต้ผิวหนัง';
  @override
  String get empty_levels =>
      'เพื่มผลตรวจเลือดหรือบันทึกการฉีดเอสตราไดออลเพื่อเรื่ม';
  @override
  String get estradiolLevelsTitle => 'ระดับเอสตราไดออล';
  @override
  String get week => 'สัปดาห์';
  @override
  String get twoWeeks => '2 สัปดาห์';
  @override
  String get threeMonths => '3 เดือน';
  @override
  String get sixMonths => '6 เดือน';
  @override
  String get month => 'เดือน';
  @override
  String get year => 'ปี';
  @override
  String dosePerUnitLabel({required Object unit}) => 'โดสยาต่อ ${unit}';
  @override
  String get deliveryForm => 'รูปแบบ';
  @override
  String get deliveryFormPump => 'ปั้ม';
  @override
  String get deliveryFormSachet => 'ซอง';
  @override
  String get deliveryFormGram => 'ท่อ';
  @override
  String get unitMicrogramPerDay => 'ไมโครกรัม/วัน';
  @override
  String get unitNgPerMl => 'นาโนกรัม/มิลลิลิตร';
  @override
  String get unitNgPerL => 'นาโนกรัม/ลิตร';
  @override
  String get unitMicrogramPerL => 'ไมโครกรัม/ลิตร';
  @override
  String get valueComparisonEqual => 'เท่ากับ';
  @override
  String get valueComparisonBelow => 'ที่หรือต่ำกว่า';
  @override
  String get valueComparisonAbove => 'ที่หรือสูงกว่า';
  @override
  String get applicationSites => 'สถานที่ใช้ยา';
  @override
  String get applicationSitesInstructions =>
      'จัดการสถานที่ใช้ยาที่จะวนเรื่อยๆ สถานที่จะถูกแนะนำตามประวัติการเทค กดค้างเพื่อเรียงใหม่';
  @override
  String mustBeAtMost({required Object max}) => 'ได้มากที่สุด ${max}';
  @override
  String daysAgoCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: '${count} วันที่แล้ว',
      );
  @override
  String inDaysCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: 'ใน ${count} วัน',
      );
  @override
  String scheduleFrequencyEveryNDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: '${count} วันครั้ง',
      );
  @override
  String schedulesCreated({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: 'สร้างแล้ว ${count}',
      );
  @override
  String remaining({required num count, required Object unit}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: 'เหลืออยู่ ${count} ${unit}',
      );
  @override
  String syringeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: '${count} กระบอก',
      );
  @override
  String wipeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: '${count} ผืน',
      );
  @override
  String needleRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: '${count} เข็ม',
      );
  @override
  String glovesRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: '${count} ถุง',
      );
  @override
  String bandageRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: '${count} ชิ้น',
      );
  @override
  String administrationRouteUnitMl({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: 'มิลลิลิตร',
      );
  @override
  String administrationRouteUnitPill({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: 'เม็ด',
      );
  @override
  String administrationRouteUnitPatch({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: 'แผ่น',
      );
  @override
  String administrationRouteUnitPump({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: 'ปั้ม',
      );
  @override
  String administrationRouteUnitImplant({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: 'ฝัง ที่',
      );
  @override
  String administrationRouteUnitSuppository({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: 'ยาเหน็บ เม็ด',
      );
  @override
  String administrationRouteUnitSpray({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: 'สเปรย์',
      );
  @override
  String scheduleFrequencyOnDayEveryNMonths(
          {required num count, required Object day}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: 'วันที่ ${day} ทุกๆ ${count} เดือน',
      );
  @override
  String onHrtForDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: 'เทคฮอร์โมนมาแล้ว ${count} วัน',
      );
  @override
  String onHrtForWeeks({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: 'เทคฮอร์โมนมาแล้ว ${count} สัปดาห์',
      );
  @override
  String onHrtForMonths({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: 'เทคฮอร์โมนมาแล้ว ${count} เดือน',
      );
  @override
  String onHrtForYears({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: 'เทคฮอร์โมนมาแล้ว ${count} ปี',
      );
  @override
  String intakesLoggedCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        other: 'บันทึกไปแล้ว ${count} ครั้ง',
      );
  @override
  String administrationRouteUnitSachet({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        one: 'sachet',
        other: 'ซอง',
      );
  @override
  String administrationRouteUnitGram({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
        count,
        one: 'gram',
        other: 'กรัม',
      );
}

/// The flat map containing all translations for locale <th>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTh {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'appTitle' => 'Mona',
      'nav_home' => 'Mona',
      'nav_intakes' => 'การเทคฮอร์โมน',
      'nav_levels' => 'ระดับ',
      'nav_supplies' => 'สต็อก',
      'takeAnIntake' => 'ทานยา',
      'addAnItem' => 'เพื่มสต็อก',
      'empty_home' => 'เริ่มด้วยการเพื่มตารางเวลาในการตั้งค่า',
      'allDone' => 'ครบหมดแล้ว!',
      'noIntakesDue' => 'ไม่มีโดสที่ต้องรับเพิ่มในวันนี้',
      'upcoming' => 'เร็วๆนี้',
      'taken' => 'ทานแล้ว',
      'yesterday' => 'เมื่อวาน',
      'tomorrow' => 'พรุ่งนี้',
      'lastTaken' => 'ทานไป',
      'neverTakenYet' => 'ยังไม่เคยทาน',
      'scheduleFrequencyDaily' => 'ทุกวัน',
      'scheduleFrequencyInterval' => 'เป็นระยะ',
      'scheduleFrequencyWeekly' => 'ทุกสัปดาห์',
      'newUpdateAvailable' => 'มีอัพเดตใหม่!',
      'goToSettings' => 'ไปที่การตั้งค่า',
      'settingsTitle' => 'การตั้งค่า',
      'notifications' => 'การแจ้งเตือน',
      'schedulesAndNotifications' => 'กำหนดเวลาและการแจ้งเตือน',
      'general' => 'ทั่วไป',
      'schedules' => 'ตารางเวลา',
      'noSchedules' => 'ไม่มีตารางเวลา',
      'language' => 'ภาษา',
      'languageFollowDevice' => 'ตามภาษาของระบบ',
      'enableNotifications' => 'เปิดการแจ้งเตือน',
      'enableNotificationsDescription' => 'ส่งการแจ้งเตือน',
      'notificationsDisabledTitle' => 'การแจ้งเตือนถูกปิดไว้',
      'clickToOpenSettings' => 'แตะเพื่อเปิดการตั้งค่า',
      'exactRemindersDisabled' => 'การแจ้งเตือนแบบตรงเวลาได้ปิดอยู่',
      'remindersDelayed' => 'การแจ้งเตือนอาจล่าช้าได้ แตะเพื่อเปิดการตั้งค่า',
      'autoUpdate' => 'อัพเดตอัตโนมัติ',
      'autoUpdateDescription' => 'ตรวจหาอัพเดตโดยอัตโนมัติตอนเปิดแอพ',
      'checkForUpdates' => 'ตรวจหาอัพเดตใหม่',
      'checkForUpdatesDescription' =>
        'ตรวจหาอัพเดตใหม่\nต้องมีการเชื่อมต่ออินเทอร์เน็ต\n(ไม่มีข้อมูลใดๆออกนอกเครื่อง)',
      'appVersion' => ({required Object version}) =>
          'Mona เวอร์ชั่น ${version}',
      'exportFailed' => ({required Object error}) => 'นำออกล้มเหลว: ${error}',
      'importDataTitle' => 'นำเข้าข้อมูล',
      'importDataSubtitle' => 'กู้คืนข้อมูลจากแบ็คอัพ JSON',
      'importDataOverwriteWarning' =>
        'จะแทนที่ข้อมูลทั้งหมดด้วยข้อมูลจากแบ็คอัพ โดยที่ย้อนกลับไม่ได้ ทำต่อ?',
      'importConfirm' => 'นำเข้า',
      'importSuccessfulTitle' => 'นำเข้าสำเร็จ',
      'importRestartRequired' =>
        'โปรดปิดแล้วเปิดแอพใหม่เพื่อให้ข้อมูลที่กู้คืนมาแสดงผล',
      'closeApp' => 'ปิดแอพ',
      'importFailed' => ({required Object error}) => 'นำเข้าล้มเหลว: ${error}',
      'updates' => 'อัพเดต',
      'dataManagement' => 'การจัดการข้อมูล',
      'exportDataTitle' => 'ส่งออกข้อมูล',
      'exportDataSubtitle' => 'บันทึกข้อมูลไปยังไฟล์ JSON',
      'units' => 'หน่วย',
      'updateNoCompatibleApk' => 'ไม่มีอัพเดตที่รับรองระบบของคุณ',
      'updateAppUpToDate' => 'แอพเป็นเวอร์ชั่นล่าสุดแล้ว',
      'updateCheckNetworkError' => 'ไม่สามารถตรวจสอบอัพเดทในขณะนี้ได้',
      'updateDialogTitle' => 'มีอัพเดตใหม่',
      'updateDialogBody' => (
              {required Object latest, required Object current}) =>
          'มีเวอร์ชั่นใหม่ ${latest} (ติดตั้งอยู่: ${current})\n\nมีอัพเดตใหม่ที่พร้อมที่จะติดตั้งแล้ว',
      'updateDownloadAndInstall' => 'ดาวน์โหลดและติดตั้ง',
      'updateInstallPermissionRequired' => 'ต้องอนุญาตการติดตั้งอัพเดตก่อน',
      'updateDownloadingTitle' => 'กำลังดาวน์โหลดอัพเดต…',
      'updateFailedOpenInstaller' => ({required Object message}) =>
          'เปิดตัวติดตั้งล้มเหลว: ${message}',
      'updateDownloadFailed' => 'ดาวน์โหลดล้มเหลว โปรดตรวจสอบเครือข่ายของคุณ',
      'notificationMedicationReminderTitle' =>
        ({required Object scheduleName}) => 'เวลาทาน ${scheduleName}',
      'notificationMedicationReminderBodyDate' => ({required Object date}) =>
          'กำหนดไว้วันที่ ${date}',
      'notificationMedicationReminderBodyTime' => ({required Object time}) =>
          'กำหนดไว้เวลา ${time}',
      'notificationMedicationReminderBodyWeekday' =>
        ({required Object weekday}) => 'กำหนดไว้วัน${weekday}',
      'addSchedule' => 'เพื่มตารางเวลา',
      'addScheduleToGetStarted' => 'เพื่มตารางเวลาเพื่อเรื่ม',
      'newSchedule' => 'ตารางเวลาใหม่',
      'every' => 'ทุกๆ',
      'days' => 'วัน',
      'startDate' => 'วันที่เรื่ม',
      'pickATime' => 'เลือกเวลา',
      'addIntakeTime' => 'เพื่มเวลา',
      'editScheduleInfo' => 'แก้ไขข้อมูลยา',
      'scheduling' => 'การจัดเวลา',
      'editSchedule' => 'แก้ไขข้อมูลยา',
      'deleteSchedule' => ({required Object name}) => 'ลบ ${name}?',
      'addNotification' => 'เพื่มการแจ้งเตือน',
      'empty_intakes' => 'ยาที่ทานแล้วจะมาอยู่ที่นี่',
      'chooseSchedule' => 'เลือกตารางเวลา',
      'addSchedulesFirst' => 'เพื่มตารางเวลาก่อน',
      'editIntake' => 'แก้ไขการเทคฮอร์โมน',
      'date' => 'วันที่',
      'amount' => 'ปริมาณ',
      'takenAmount' => 'ปริมาณ',
      'wastedAmount' => 'เสียไป',
      'none' => 'ไม่มี',
      'supplyItem' => 'ของในสต็อก',
      'injectionSide' => 'ข้างที่ฉีด',
      'deleteIntake' => 'ลบโดสยานี้?',
      'takeMedication' => ({required Object scheduleName}) =>
          'ทาน ${scheduleName}',
      'takeIntake' => 'ทานโดสยา',
      'intakeRecorded' => 'บันทึกการเทคฮอร์โมนแล้ว',
      'deadSpace' => 'ปริมาณเว้นเปล่า',
      'notes' => 'บันทึก',
      'microliters' => 'ไมโครลิตร',
      'milliliters' => 'มิลลิลิตร',
      'bloodTestsTitle' => 'การตรวจเลือด',
      'empty_blood_tests' =>
        'ผลตรวจเลือดจะมาขึ้นที่นี่ เรื่มด้วยการกดปุ่ม “เพื่ม”',
      'addBloodTest' => 'เพิ่มผลตรวจเลือด',
      'editBloodTest' => 'แก้ไขผลตรวจเลือด',
      'newBloodTest' => 'ผลตรวจเลือดใหม่',
      'deleteBloodTest' => 'ลบผลตรวจเลือดนี้ใหม',
      'estradiolLevelLabel' => 'ระดับเอสตราไดออล',
      'testosteroneLevelLabel' => 'ระดับเทสโทสเตอโรน',
      'bloodTestDateLabel' => 'วันที่ตรวจ',
      'chartNowConcentration' => ({required Object value}) => 'ตอนนี้ ${value}',
      'chartBloodTestLevelTooltip' => (
              {required Object date, required Object level}) =>
          'ณ ${date}: ${level}',
      'chartLevelTooltip' => ({required Object date, required Object level}) =>
          'ณ ${date}: ${level}',
      'empty_supplies' => 'ไม่มีสต็อกอยู่ โปรดเพื่มสต็อก',
      'newItem' => 'สต็อกใหม่',
      'adminRoute' => 'วิธีนำเข้าร่างกาย',
      'totalAmount' => 'ปริมาณทั้งหมด',
      'concentration' => 'ความเข้มข้น',
      'editItem' => 'แก้ไขสต็อก',
      'usedAmount' => 'ปริมาณที่ใช้ไป',
      'deleteItem' => ({required Object name}) => 'ลบ ${name}?',
      'allItemsFilter' => 'ทั้งหมด',
      'medicationItemsFilter' => 'ยา',
      'genericItems' => 'ของใช้',
      'medicationItemType' => 'ยา',
      'genericItemType' => 'ของใช้',
      'supplyType' => 'ชนิด',
      'syringe' => 'กระบอกฉีดยา',
      'wipe' => 'ผ้าเช็ด',
      'needle' => 'เข็มฉีดยา',
      'gloves' => 'ถุงมือ',
      'bandage' => 'พลาสเตอร์',
      'add' => 'เพื่ม',
      'save' => 'บันทึก',
      'cancel' => 'ยกเลิก',
      'next' => 'ถัดไป',
      'delete' => 'ลบ',
      'deleteElement' => 'ลบสต็อกนี้ใหม?',
      'irreversibleAction' => 'จะไม่สามารถย้อนกลับได้',
      'name' => 'ชื่อ',
      'molecule' => 'ชนิดยา',
      'ester' => 'เอสเทอร์',
      'estradiol' => 'เอสตราไดออล',
      'progesterone' => 'โปรเจสเตอโรน',
      'testosterone' => 'เทสโทสเตอโรน',
      'nandrolone' => 'นันโดรโลน',
      'dihydrotestosterone' => 'ไดไฮโดรเทสโทสเตอโรน',
      'spironolactone' => 'สไปโรโนแลคโทน',
      'cyproteroneAcetate' => 'ไซโปรเทอโรน อะซิเตท',
      'leuprorelinAcetate' => 'ลิวโปรเรลิน อะซิเตท',
      'bicalutamide' => 'บิคาลูทาไมด์',
      'decapeptyl' => 'เดแคปติล',
      'raloxifene' => 'ราลอกซิเฟน',
      'tamoxifen' => 'ทาม็อกซิเฟน',
      'finasteride' => 'ฟินาสเตอไรด์',
      'dutasteride' => 'ดูทาสเตอไรด์',
      'minoxidil' => 'มิน็อกซิดิล',
      'pioglitazone' => 'ปิโอไกลตาโซน',
      'enanthate' => 'เอนันเทต',
      'valerate' => 'วาเลอเรต',
      'cypionate' => 'ไซพิโอเนต',
      'undecylate' => 'อันเดซิเลต',
      'benzoate' => 'เบนโซเอต',
      'cypionateSuspension' => 'สารแขวนลอยไซพิโอเนต',
      'medicationEstradiolEnanthate' => 'เอสตราไดออล เอนันเทต',
      'medicationEstradiolValerate' => 'เอสตราไดออล วาเลอเรต',
      'medicationEstradiolCypionate' => 'เอสตราไดออล ไซพิโอเนต',
      'medicationEstradiolUndecylate' => 'เอสตราไดออล อันเดซิเลต',
      'medicationEstradiolBenzoate' => 'เอสตราไดออล เบนโซเอต',
      'medicationEstradiolCypionateSuspension' =>
        'สารแขวนลอยในเอสตราไดออล ไซพิโอเนต',
      'medicationTestosteroneEnanthate' => 'เทสโทสเตอโรน เอนันเทต',
      'medicationTestosteroneValerate' => 'เทสโทสเตอโรน วาเลอเรต',
      'medicationTestosteroneCypionate' => 'เทสโทสเตอโรน ไซพิโอเนต',
      'medicationTestosteroneUndecylate' => 'เทสโทสเตอโรน อันเดซิเลต',
      'medicationTestosteroneBenzoate' => 'เทสโทสเตอโรน เบนโซเอต',
      'medicationTestosteroneCypionateSuspension' =>
        'สารแขวนลอยในเทสโทสเตอโรน ไซพิโอเนต',
      'injection' => 'ยาฉีด',
      'oral' => 'ยาทาน',
      'sublingual' => 'ยาแช่ใต้ลิ้น',
      'patch' => 'แผ่นแปะ',
      'gel' => 'ยาเจล',
      'implant' => 'ยาเม็ดแบบฝัง',
      'suppository' => 'ยาเหน็บทวาร',
      'transdermalSpray' => 'สเปรย์ซึมผิวหนัง',
      'transdermalDrops' => 'ยาหยอดซึมผิวหนัง',
      'unitMilligram' => 'มิลลิกรัม',
      'unitPgPerMl' => 'พิโกกรัม/มิลลิลิตร',
      'unitPmolPerL' => 'พิโกโมล/มิลลิลิตร',
      'unitNgPerDl' => 'นาโนกรัม/เดซิลิตร',
      'unitNmolPerL' => 'นาโนโมล/ลิตร',
      'injectionSideLeft' => 'ซ้าย',
      'injectionSideRight' => 'ขวา',
      'placementLeft' => 'ด้านซ้าย',
      'placementRight' => 'ด้านขวา',
      'requiredField' => 'ต้องใส่',
      'mustBePositiveNumber' => 'ต้องเป็นตัวเลขมากกว่า 0',
      'invalidTotalAmount' => 'จำนวนรวมผิดรูปแบบ',
      'cannotExceedTotalCapacity' => 'จำนวนเกินรวมไม่ได้',
      'medicalSettings' => 'การใช้ยา',
      'theme' => 'ธีม',
      'themeCustomizeColors' => 'ปรับแต่งสีสัน',
      'customThemeEnabled' => 'ไม่ใช้ธีมของระบบ',
      'themeGenerate' => 'สุ่มธีมสีใหม่',
      'themeVariant' => 'ธีมสี',
      'themeContrast' => 'ระดับการตัดสี',
      'themeContrastStandard' => 'ปกติ',
      'themeContrastMedium' => 'ปานกลาง',
      'themeContrastHigh' => 'สูง',
      'placementLeftThigh' => 'ต้นขาด้านซ้าย',
      'placementRightThigh' => 'ต้นขาด้านขวา',
      'placementLeftArm' => 'แขนด้านซ้าย',
      'placementRightArm' => 'แขนด้านขวา',
      'placementLeftButtock' => 'แก้มก้นฝั่งซ้าย',
      'placementRightButtock' => 'แก้มก้นฝั่งขวา',
      'placementLeftAbdomen' => 'ช่องท้องด้านซ้าย',
      'placementRightAbdomen' => 'ช่องท้องด้านขวา',
      'applicationSitesDescription' => 'จัดการตำแหน่งฉีดยาต่างๆ',
      'addApplicationSite' => 'เพื่มตำแหน่ง',
      'customSiteLabel' => 'กำหนดตำแหน่งเอง',
      'noApplicationSitesYet' => 'ยังไม่มีตำแหน่ง',
      'addSiteToGetStarted' => 'โปรดเพื่มตำแหน่ง',
      'placementSuggestionPerScheduleTitle' => 'แนะนำตำแหน่งฉีดโดยแยกตาราง',
      'placementSuggestionPerScheduleDescription' =>
        'แนะนำตำแหน่งฉีดถัดไปตามประวัติการฉีดของตารางเวลานั้นๆเท่านั้น',
      'scheduleFrequencyMonthly' => 'ทุกเดือน',
      'dayOfMonth' => 'วันที่',
      'months' => 'เดือน',
      'mustBeBetween1And28' => 'ระหว่างวันที่ 1 ถึง 28 เท่านั้น',
      'HrtCounterDescription' =>
        'แสดงว่าคุณเทคฮอร์โมนมานานขนาดใหนและเทคกี่ครั้ง',
      'asNeeded' => 'ตามที่ต้องการ',
      'scheduleFrequencyDailyDescription' => 'ทุกวัน ตามเวลาที่กำหนด',
      'scheduleFrequencyAsNeeded' => 'ตามที่ต้องการกำหนดเอง',
      'reportBug' => 'แจ้งบัคที่พบ',
      'reportBugDescription' => 'รายงานปัญหาใน GitHub',
      'translateApp' => 'ช่วยแปลแอพนี้',
      'translateAppDescription' => 'ช่วยแปล Mona บน Weblate',
      'missingTranslation' => 'มีการแปลตรงไหนบกพร่องไหม?',
      'donate' => 'บริจาค',
      'donateDescription' => 'สนับสนุน Mona บน Ko-fi',
      'scheduleFrequencyIntervalDescription' => 'วันเว้นวัน ตามที่กำหนด',
      'scheduleFrequencyWeeklyDescription' => 'ทุกสัปดาห์ ในวันที่กำหนด',
      'scheduleFrequencyMonthlyDescription' => 'ทุกเดือน ในวันที่กำหนด',
      'scheduleFrequencyAsNeededDescription' => 'ไม่กำหนดเวลา',
      'anchorToLastIntake' => 'คำนวณจากโดสก่อนหน้า',
      'getInvolved' => 'ช่วยเหลือเรา',
      'backupSaved' => 'สำรองข้อมูลสำเร็จ',
      'anchorToLastIntakeDescription' =>
        'จัดเวลาการเทคครั้งต่อไปหลังจากการเทคครั้งส่าสุดเต็มตามระยะห่างที่ตั้งไว้',
      'secretSettings' => 'การตั้งค่าลับ',
      'slimeMode' => 'โหมด Slime',
      'HrtCounter' => 'ระยะเวลาที่เทคฮอร์โมนมาแล้ว',
      'hrtWidgetPlaceholder' => 'เปิด Mona เพื่อเพื่มการเทคครั้งแรก',
      'hrtWidgetPreviewSample' => 'เทคฮอร์โมนมาแล้ว 8 เดือน',
      'hrtWidgetPreviewIntakeSample' => 'บันทึกไปแล้ว 16 ครั้ง',
      'startOfDay' => 'เรื่มวัน',
      'startOfDayDescription' => ({required Object time}) =>
          'เวลาก่อน ${time} นับไปสู่วันที่แล้ว',
      'chooseItem' => 'เลือกของ',
      'noItemsToAdd' => 'ไม่มีของให้เลือก',
      'injectionType' => 'ชนิดการฉีดยา',
      'intramuscular' => 'ภายในกล้ามเนื้อ',
      'subcutaneous' => 'ใต้ผิวหนัง',
      'empty_levels' => 'เพื่มผลตรวจเลือดหรือบันทึกการฉีดเอสตราไดออลเพื่อเรื่ม',
      'estradiolLevelsTitle' => 'ระดับเอสตราไดออล',
      'week' => 'สัปดาห์',
      'twoWeeks' => '2 สัปดาห์',
      'threeMonths' => '3 เดือน',
      'sixMonths' => '6 เดือน',
      'month' => 'เดือน',
      'year' => 'ปี',
      'dosePerUnitLabel' => ({required Object unit}) => 'โดสยาต่อ ${unit}',
      'deliveryForm' => 'รูปแบบ',
      'deliveryFormPump' => 'ปั้ม',
      'deliveryFormSachet' => 'ซอง',
      'deliveryFormGram' => 'ท่อ',
      'unitMicrogramPerDay' => 'ไมโครกรัม/วัน',
      'unitNgPerMl' => 'นาโนกรัม/มิลลิลิตร',
      'unitNgPerL' => 'นาโนกรัม/ลิตร',
      'unitMicrogramPerL' => 'ไมโครกรัม/ลิตร',
      'valueComparisonEqual' => 'เท่ากับ',
      'valueComparisonBelow' => 'ที่หรือต่ำกว่า',
      'valueComparisonAbove' => 'ที่หรือสูงกว่า',
      'applicationSites' => 'สถานที่ใช้ยา',
      'applicationSitesInstructions' =>
        'จัดการสถานที่ใช้ยาที่จะวนเรื่อยๆ สถานที่จะถูกแนะนำตามประวัติการเทค กดค้างเพื่อเรียงใหม่',
      'mustBeAtMost' => ({required Object max}) => 'ได้มากที่สุด ${max}',
      'daysAgoCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: '${count} วันที่แล้ว',
          ),
      'inDaysCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: 'ใน ${count} วัน',
          ),
      'scheduleFrequencyEveryNDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: '${count} วันครั้ง',
          ),
      'schedulesCreated' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: 'สร้างแล้ว ${count}',
          ),
      'remaining' => ({required num count, required Object unit}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: 'เหลืออยู่ ${count} ${unit}',
          ),
      'syringeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: '${count} กระบอก',
          ),
      'wipeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: '${count} ผืน',
          ),
      'needleRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: '${count} เข็ม',
          ),
      'glovesRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: '${count} ถุง',
          ),
      'bandageRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: '${count} ชิ้น',
          ),
      'administrationRouteUnitMl' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: 'มิลลิลิตร',
          ),
      'administrationRouteUnitPill' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: 'เม็ด',
          ),
      'administrationRouteUnitPatch' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: 'แผ่น',
          ),
      'administrationRouteUnitPump' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: 'ปั้ม',
          ),
      'administrationRouteUnitImplant' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: 'ฝัง ที่',
          ),
      'administrationRouteUnitSuppository' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: 'ยาเหน็บ เม็ด',
          ),
      'administrationRouteUnitSpray' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: 'สเปรย์',
          ),
      'scheduleFrequencyOnDayEveryNMonths' => (
              {required num count, required Object day}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: 'วันที่ ${day} ทุกๆ ${count} เดือน',
          ),
      'onHrtForDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: 'เทคฮอร์โมนมาแล้ว ${count} วัน',
          ),
      'onHrtForWeeks' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: 'เทคฮอร์โมนมาแล้ว ${count} สัปดาห์',
          ),
      'onHrtForMonths' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: 'เทคฮอร์โมนมาแล้ว ${count} เดือน',
          ),
      'onHrtForYears' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: 'เทคฮอร์โมนมาแล้ว ${count} ปี',
          ),
      'intakesLoggedCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            other: 'บันทึกไปแล้ว ${count} ครั้ง',
          ),
      'administrationRouteUnitSachet' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            one: 'sachet',
            other: 'ซอง',
          ),
      'administrationRouteUnitGram' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('th'))(
            count,
            one: 'gram',
            other: 'กรัม',
          ),
      _ => null,
    };
  }
}
