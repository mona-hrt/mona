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
class TranslationsTr extends Translations
    with BaseTranslations<AppLocale, Translations> {
  /// You can call this constructor and build your own translation instance of this locale.
  /// Constructing via the enum [AppLocale.build] is preferred.
  TranslationsTr(
      {Map<String, Node>? overrides,
      PluralResolver? cardinalResolver,
      PluralResolver? ordinalResolver,
      TranslationMetadata<AppLocale, Translations>? meta})
      : assert(overrides == null,
            'Set "translation_overrides: true" in order to enable this feature.'),
        $meta = meta ??
            TranslationMetadata(
              locale: AppLocale.tr,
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

  /// Metadata for the translations of <tr>.
  @override
  final TranslationMetadata<AppLocale, Translations> $meta;

  /// Access flat map
  @override
  dynamic operator [](String key) =>
      $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

  late final TranslationsTr _root = this; // ignore: unused_field

  @override
  TranslationsTr $copyWith(
          {TranslationMetadata<AppLocale, Translations>? meta}) =>
      TranslationsTr(meta: meta ?? this.$meta);

  // Translations
  @override
  String get appTitle => 'Mona';
  @override
  String get nav_home => 'Mona';
  @override
  String get nav_intakes => 'Girişler';
  @override
  String get nav_levels => 'Seviyeler';
  @override
  String get nav_supplies => 'Malzemeler';
  @override
  String get takeAnIntake => 'Bir alım yap';
  @override
  String get addAnItem => 'Ürün ekle';
  @override
  String get empty_home => 'Ayarlardan bir program ekleyerek başla';
  @override
  String get allDone => 'Hepsi tamam!';
  @override
  String get noIntakesDue => 'Bugün yapılacak giriş yok';
  @override
  String get upcoming => 'Yakında';
  @override
  String get asNeeded => 'Gerektiğinde';
  @override
  String get taken => 'Alındı';
  @override
  String get yesterday => 'dün';
  @override
  String get tomorrow => 'yarın';
  @override
  String get lastTaken => 'Son alındı';
  @override
  String get neverTakenYet => 'Hiç alınmadı';
  @override
  String get scheduleFrequencyDaily => 'Günlük';
  @override
  String get scheduleFrequencyDailyDescription => 'Her gün, belirli zamanlarda';
  @override
  String get scheduleFrequencyInterval => 'Arada';
  @override
  String get scheduleFrequencyIntervalDescription => 'Her birkaç günde';
  @override
  String get scheduleFrequencyWeekly => 'Haftalık';
  @override
  String get scheduleFrequencyWeeklyDescription => 'Haftanın belirli günleri';
  @override
  String get scheduleFrequencyMonthly => 'Aylık';
  @override
  String get scheduleFrequencyMonthlyDescription => 'Her ayın aynı gününde';
  @override
  String get scheduleFrequencyAsNeeded => 'Gerektiğinde';
  @override
  String get scheduleFrequencyAsNeededDescription => 'Sabit program yok';
  @override
  String get newUpdateAvailable => 'Yeni bir güncelleme var!';
  @override
  String get goToSettings => 'Ayarlara git';
  @override
  String get settingsTitle => 'Ayarlar';
  @override
  String get notifications => 'Bildirimler';
  @override
  String get schedulesAndNotifications => 'Programlar & bildirimler';
  @override
  String get general => 'Genel';
  @override
  String get schedules => 'Programlar';
  @override
  String get noSchedules => 'Program yok';
  @override
  String get language => 'Dil';
  @override
  String get languageFollowDevice => 'Cihaz dilini takip et';
  @override
  String get enableNotifications => 'Bildirimleri aç';
  @override
  String get enableNotificationsDescription => 'Hatırlatıcı gönder';
  @override
  String get anchorToLastIntake => 'Son alıma göre tekrar hesapla';
  @override
  String get anchorToLastIntakeDescription =>
      'Sonraki alımını aldıktan tam bir aralık sonra bir sonraki ilacı almayı planlar';
  @override
  String get notificationsDisabledTitle => 'Bildirimler kapalı';
  @override
  String get clickToOpenSettings => 'Ayarları açmak için basın';
  @override
  String get exactRemindersDisabled => 'Tam hatırlatma saatleri kapalı';
  @override
  String get remindersDelayed =>
      'Hatırlatıcılar biraz gecikebilir. Ayarları açmak için dokunun.';
  @override
  String get medicalSettings => 'Medikal ayarlar';
  @override
  String get theme => 'Tema';
  @override
  String get themeCustomizeColors => 'Uygulama renklerini özelleştir';
  @override
  String get customThemeEnabled => 'Özel tema';
  @override
  String get themeGenerate => 'Üret';
  @override
  String get themeVariant => 'Varyant';
  @override
  String get themeContrast => 'Kontrast';
  @override
  String get themeContrastStandard => 'Standart';
  @override
  String get themeContrastMedium => 'Orta';
  @override
  String get themeContrastHigh => 'Yüksek';
  @override
  String get autoUpdate => 'Otomatik Güncelleme';
  @override
  String get autoUpdateDescription =>
      'Uygulama açıldığında güncellemeleri otomatik denetle';
  @override
  String get checkForUpdates => 'Güncellemeleri Denetle';
  @override
  String get checkForUpdatesDescription =>
      'Son sürüm için manuel denetle\nBu seni internete bağlayacak\n(Veri gönderilmeyecek)';
  @override
  String appVersion({required Object version}) => 'Mona versiyon ${version}';
  @override
  String get getInvolved => 'Dahil ol';
  @override
  String get reportBug => 'Hata bildir';
  @override
  String get reportBugDescription => 'Github\'da bir sorun aç';
  @override
  String get translateApp => 'Uygulamayı çevir';
  @override
  String get translateAppDescription =>
      'Mona\'yı Weblate üzerinde çevirmeye yardım et';
  @override
  String get missingTranslation => 'Bir çeviri mi eksik?';
  @override
  String get donate => 'Bağış Yap';
  @override
  String get donateDescription => 'Mona\'yı Ko-fi üzerinde destekle';
  @override
  String get backupSaved => 'Yedekleme kaydedildi';
  @override
  String exportFailed({required Object error}) =>
      'Dışa aktarma başarısız: ${error}';
  @override
  String get importDataTitle => 'Veri İçe Aktar';
  @override
  String get importDataSubtitle => 'JSON yedeğinden veri geri yükle';
  @override
  String get importDataOverwriteWarning =>
      'Bu yedek ile tüm mevcut verinizin üzerine yazacak. Bu işlem geri alınamaz. Devam etmek istiyor musun?';
  @override
  String get importConfirm => 'İçe Aktar';
  @override
  String get importSuccessfulTitle => 'İçe Aktarma Başarılı';
  @override
  String get importRestartRequired =>
      'Geri yüklemeyi uygulamak için lütfen uygulamayı yeniden başlat.';
  @override
  String get closeApp => 'Uygulamayı Kapat';
  @override
  String importFailed({required Object error}) =>
      'İçe aktarma başarısız: ${error}';
  @override
  String get updates => 'Güncellemeler';
  @override
  String get dataManagement => 'Veri Yönetimi';
  @override
  String get exportDataTitle => 'Veri Dışa Aktar';
  @override
  String get exportDataSubtitle => 'Verini JSON dosyasına kaydet';
  @override
  String get units => 'Birimler';
  @override
  String get updateNoCompatibleApk =>
      'Cihazın için uygun güncelleme bulunamadı.';
  @override
  String get updateAppUpToDate => 'Uygulaman güncel!';
  @override
  String get updateCheckNetworkError =>
      'Güncellemeler şimdilik denetlenemiyor.';
  @override
  String get updateDialogTitle => 'Güncelleme Mevcut';
  @override
  String updateDialogBody({required Object latest, required Object current}) =>
      'Versiyon ${latest} mevcut! (Şu anki: ${current}\n\nCihazın ile uyumlu bir güncelleme kurulmak için hazır.';
  @override
  String get updateDownloadAndInstall => 'İndir & Yükle';
  @override
  String get updateInstallPermissionRequired =>
      'Güncellemeleri yüklemek için izin gerekli.';
  @override
  String get updateDownloadingTitle => 'Güncelleme İndiriliyor...';
  @override
  String updateFailedOpenInstaller({required Object message}) =>
      'Yükleyiciyi açarken hata: ${message}';
  @override
  String get updateDownloadFailed =>
      'İndirme başarısız. Lütfen bağlantını kontrol et.';
  @override
  String get secretSettings => 'Gizli ayarlar';
  @override
  String get slimeMode => 'Slime modu';
  @override
  String notificationMedicationReminderTitle({required Object scheduleName}) =>
      '${scheduleName} alma zamanı';
  @override
  String notificationMedicationReminderBodyDate({required Object date}) =>
      '${date} için planlandı';
  @override
  String notificationMedicationReminderBodyTime({required Object time}) =>
      '${time} için planlandı';
  @override
  String notificationMedicationReminderBodyWeekday({required Object weekday}) =>
      '${weekday} için planlandı';
  @override
  String get addSchedule => 'Program ekle';
  @override
  String get addScheduleToGetStarted => 'Başlamak için bir program ekle.';
  @override
  String get newSchedule => 'Yeni program';
  @override
  String get every => 'Her';
  @override
  String get days => 'gün';
  @override
  String get dayOfMonth => 'Ayın günü';
  @override
  String get months => 'ay';
  @override
  String get startDate => 'Başlangıç tarihi';
  @override
  String get pickATime => 'Bir zaman seç';
  @override
  String get addIntakeTime => 'Bir zaman ekle';
  @override
  String get editScheduleInfo => 'Program bilgisini düzenle';
  @override
  String get scheduling => 'Planlama';
  @override
  String get editSchedule => 'Planı düzenle';
  @override
  String deleteSchedule({required Object name}) => 'Sil ${name}?';
  @override
  String get addNotification => 'Bildirim ekle';
  @override
  String get empty_intakes => 'Alınmış ilaçlar burada görünecek';
  @override
  String get HrtCounter => 'HRT\'deki Süre';
  @override
  String get HrtCounterDescription =>
      'Ne zamandır HRT\'de olduğunu ve kaç giriş yaptığını göster';
  @override
  String get hrtWidgetPlaceholder => 'İlk girişini yapmak için Mona\'yı aç';
  @override
  String get hrtWidgetPreviewSample => '8 aydır HRT\'de';
  @override
  String get hrtWidgetPreviewIntakeSample => '16 giriş yapıldı';
  @override
  String get startOfDay => 'Günün başlangıcı';
  @override
  String startOfDayDescription({required Object time}) =>
      '${time} den öncesi bir önceki güne sayılır';
  @override
  String get chooseSchedule => 'Program seç';
  @override
  String get addSchedulesFirst => 'Önce program ekleyin.';
  @override
  String get editIntake => 'Girişi düzenle';
  @override
  String get date => 'Tarih';
  @override
  String get amount => 'Miktar';
  @override
  String get takenAmount => 'Alınan miktar';
  @override
  String get wastedAmount => 'İsraf edilmiş miktar';
  @override
  String get none => 'Hiçbiri';
  @override
  String get supplyItem => 'Sarf malzemesi';
  @override
  String get chooseItem => 'Malzeme seç';
  @override
  String get noItemsToAdd => 'Mevcut malzeme yok';
  @override
  String get injectionSide => 'Enjeksiyon yönü';
  @override
  String get deleteIntake => 'Bu girişi sil?';
  @override
  String takeMedication({required Object scheduleName}) => '${scheduleName} al';
  @override
  String get takeIntake => 'İlaci al';
  @override
  String get intakeRecorded => 'Giriş kaydedildi';
  @override
  String get notes => 'Notlar';
  @override
  String get injectionType => 'Enjeksiyon tipi';
  @override
  String get intramuscular => 'Kas içi';
  @override
  String get subcutaneous => 'Deri altı';
  @override
  String get microliters => 'μL';
  @override
  String get milliliters => 'mL';
  @override
  String get empty_levels =>
      'Başlamak için bir kan tahlili veya estradiol enjeksiyonu ekle';
  @override
  String get bloodTestsTitle => 'Kan Tahlilleri';
  @override
  String get estradiolLevelsTitle => 'Estradiol seviyesi';
  @override
  String get week => 'W';
  @override
  String get twoWeeks => '2 W';
  @override
  String get threeMonths => '3 M';
  @override
  String get sixMonths => '6 M';
  @override
  String get month => 'M';
  @override
  String get year => 'Y';
  @override
  String get empty_blood_tests =>
      'Verilen kan tahlilleri burada gözükecek. Ekle tuşunu kullanarak başla!';
  @override
  String get addBloodTest => 'Kan tahlili ekle';
  @override
  String get editBloodTest => 'Kan tahlilini düzenle';
  @override
  String get newBloodTest => 'Yeni kan tahlili';
  @override
  String get deleteBloodTest => 'Bu kan tahlilini sil?';
  @override
  String get estradiolLevelLabel => 'Estradiol seviyesi';
  @override
  String get testosteroneLevelLabel => 'Testosteron seviyesi';
  @override
  String get bloodTestDateLabel => 'Tahlil tarihi';
  @override
  String chartNowConcentration({required Object value}) => 'Şimdi ${value}';
  @override
  String chartBloodTestLevelTooltip(
          {required Object date, required Object level}) =>
      '${date}: ${level}';
  @override
  String chartLevelTooltip({required Object date, required Object level}) =>
      '${date}: ${level}';
  @override
  String get empty_supplies => 'Malzeme yok. Başlamak için bir malzeme ekle.';
  @override
  String get newItem => 'Yeni ürün';
  @override
  String get adminRoute => 'Alma yolu';
  @override
  String get totalAmount => 'Toplam miktar';
  @override
  String get concentration => 'Konsantrasyon';
  @override
  String dosePerUnitLabel({required Object unit}) => '${unit} başına doz';
  @override
  String get editItem => 'Malzemeyi düzenle';
  @override
  String get usedAmount => 'Kullanılan miktar';
  @override
  String deleteItem({required Object name}) => 'Sil ${name}?';
  @override
  String get allItemsFilter => 'Hepsi';
  @override
  String get medicationItemsFilter => 'İlaç';
  @override
  String get genericItems => 'Sarf malzemeleri';
  @override
  String get medicationItemType => 'İlaç';
  @override
  String get genericItemType => 'Sarf malzemesi';
  @override
  String get supplyType => 'Tür';
  @override
  String get syringe => 'Şırıngalar';
  @override
  String get wipe => 'Bezler';
  @override
  String get needle => 'İğneler';
  @override
  String get gloves => 'Eldivenler';
  @override
  String get bandage => 'Bandajlar';
  @override
  String get add => 'Ekle';
  @override
  String get save => 'Kaydet';
  @override
  String get cancel => 'İptal et';
  @override
  String get next => 'Sonraki';
  @override
  String get delete => 'Sil';
  @override
  String get deleteElement => 'Bu malzemeyi sil?';
  @override
  String get irreversibleAction => 'Bu eylem geri alınamaz.';
  @override
  String get name => 'İsim';
  @override
  String get molecule => 'Molekül';
  @override
  String get ester => 'Ester';
  @override
  String get estradiol => 'Estradiol';
  @override
  String get progesterone => 'Progesteron';
  @override
  String get testosterone => 'Testosteron';
  @override
  String get nandrolone => 'Nandrolon';
  @override
  String get dihydrotestosterone => 'Dihidrotestosteron';
  @override
  String get spironolactone => 'Spironolakton';
  @override
  String get cyproteroneAcetate => 'Siprateron asetat';
  @override
  String get leuprorelinAcetate => 'Löprolid asetat';
  @override
  String get bicalutamide => 'Bikalutamid';
  @override
  String get decapeptyl => 'Dekapeptil';
  @override
  String get raloxifene => 'Raloksifen';
  @override
  String get tamoxifen => 'Tamoksifen';
  @override
  String get finasteride => 'Finasterid';
  @override
  String get dutasteride => 'Dutasterid';
  @override
  String get minoxidil => 'Minoksidil';
  @override
  String get pioglitazone => 'Pioglitazon';
  @override
  String get enanthate => 'Enantat';
  @override
  String get valerate => 'Valerat';
  @override
  String get cypionate => 'Sipionat';
  @override
  String get undecylate => 'Undesilat';
  @override
  String get benzoate => 'Benzoat';
  @override
  String get cypionateSuspension => 'Siproat süspansiyonu';
  @override
  String get medicationEstradiolEnanthate => 'Estradiol enantat';
  @override
  String get medicationEstradiolValerate => 'Estradiol valerat';
  @override
  String get medicationEstradiolCypionate => 'Estradiol sipionat';
  @override
  String get medicationEstradiolUndecylate => 'Estradiol undesilat';
  @override
  String get medicationEstradiolBenzoate => 'Estradiol benzoat';
  @override
  String get medicationEstradiolCypionateSuspension =>
      'Estradiol sipionat süspansiyonu';
  @override
  String get medicationTestosteroneEnanthate => 'Testosteron enantat';
  @override
  String get medicationTestosteroneValerate => 'Testosteron valerat';
  @override
  String get medicationTestosteroneCypionate => 'Testosteron sipionat';
  @override
  String get medicationTestosteroneUndecylate => 'Testosterone undesilat';
  @override
  String get medicationTestosteroneBenzoate => 'Testosteron benzoat';
  @override
  String get medicationTestosteroneCypionateSuspension =>
      'Testosteron sipionat süspansiyonu';
  @override
  String get injection => 'Enjeksiyon';
  @override
  String get oral => 'Oral';
  @override
  String get sublingual => 'Dil altı';
  @override
  String get patch => 'Bant';
  @override
  String get gel => 'Jel';
  @override
  String get implant => 'İmplant';
  @override
  String get suppository => 'Fitil';
  @override
  String get transdermalSpray => 'Transdermal sprey';
  @override
  String get transdermalDrops => 'Transdermal damla';
  @override
  String get deliveryForm => 'Form';
  @override
  String get deliveryFormPump => 'Pompa';
  @override
  String get deliveryFormSachet => 'Paket';
  @override
  String get deliveryFormGram => 'Tüp';
  @override
  String get unitMilligram => 'mg';
  @override
  String get unitMicrogramPerDay => 'µg/day';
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
  String get valueComparisonEqual => 'Eşittir';
  @override
  String get valueComparisonBelow => 'Veya altında';
  @override
  String get valueComparisonAbove => 'Veya üstünde';
  @override
  String get injectionSideLeft => 'Sol';
  @override
  String get injectionSideRight => 'Sağ';
  @override
  String get placementLeft => 'Sol taraf';
  @override
  String get placementRight => 'Sağ taraf';
  @override
  String get placementLeftThigh => 'Sol uyluk';
  @override
  String get placementRightThigh => 'Sağ uyluk';
  @override
  String get placementLeftArm => 'Sol kol';
  @override
  String get placementRightArm => 'Sağ kol';
  @override
  String get placementLeftButtock => 'Sol kalça';
  @override
  String get placementRightButtock => 'Sağ kalça';
  @override
  String get placementLeftAbdomen => 'Sol karın';
  @override
  String get placementRightAbdomen => 'Sağ karın';
  @override
  String get applicationSites => 'Uygulama bölgeleri';
  @override
  String get applicationSitesDescription =>
      'Dönüşümlü olarak uygulama bölgelerinizi yönetin';
  @override
  String get applicationSitesInstructions =>
      'Dönüşümlü uygulama bölgelerini yönetin. Bölgeler kullanım geçmişine göre önerilir. Yeniden sıralamak için basılı tut.';
  @override
  String get addApplicationSite => 'Bölge ekle';
  @override
  String get customSiteLabel => 'Özel bölge adı';
  @override
  String get noApplicationSitesYet => 'Henüz bölge yok';
  @override
  String get addSiteToGetStarted =>
      'Başlamak için aşağıya bir uygulama bölgesi ekle.';
  @override
  String get placementSuggestionPerScheduleTitle => 'Programa göre öner';
  @override
  String get placementSuggestionPerScheduleDescription =>
      'Sonraki uygulama bölgesi önerisini yalnızca bu programın geçmişine dayandır.';
  @override
  String get requiredField => 'Zorunlu alan';
  @override
  String get mustBePositiveNumber => 'Pozitif bir sayı olmalı';
  @override
  String get mustBeBetween1And28 => '1 ve 28 arasında olmalı';
  @override
  String mustBeAtMost({required Object max}) => 'En fazla ${max} olmalı';
  @override
  String get invalidTotalAmount => 'Geçersiz toplam miktar';
  @override
  String get cannotExceedTotalCapacity => 'Toplam kapasiteyi geçemezsin';
  @override
  String get LevelsCalibration => 'Kalibrasyon';
  @override
  String get LevelsCalibrationDescription =>
      'Simülatörü kan tahlillerini baz alarak kalibre et';
  @override
  String get addWastedAmount => 'Boşa harcanan miktar ekle';
  @override
  String get clear => 'Temizle';
  @override
  String get deadSpace => 'Ölü alan';
  @override
  String get addDeadSpace => 'Ölü alan ekle';
  @override
  String get suggested => 'Önerilen';
  @override
  String get deadSpaceStandard => 'Standart';
  @override
  String get deadSpaceLowDeadSpaceSyringe => 'Düşük ölü alanlı şırınga';
  @override
  String get deadSpaceLowDeadSpaceNeedle => 'Düşük ölü alanlı iğne';
  @override
  String get deadSpaceFixedNeedle => 'Düzeltilmiş şırınga iğnesi';
  @override
  String get deadSpaceCustom => 'Özel';
  @override
  String get enterDeadSpace => 'Ölü alan gir';
  @override
  String get syringeType => 'Şırınga tipi';
  @override
  String get needleType => 'İğne tipi';
  @override
  String get notSpecified => 'Belirtilmemiş';
  @override
  String get syringeTypeStandard => 'Standart';
  @override
  String get syringeTypeLowDeadSpace => 'Düşük ölü alan';
  @override
  String get syringeTypeFixedNeedle => 'Düzeltilmiş iğne';
  @override
  String get needleTypeStandard => 'Standart';
  @override
  String get needleTypeLowDeadSpace => 'Düşük ölü alan';
  @override
  String get ok => 'Tamam';
  @override
  String get hrtStartDate => 'HRT\'ye başlama tarihi';
  @override
  String get hrtStartDateDefault => 'İlk alımını yaptığın tarih';
  @override
  String daysAgoCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: '${count} gün önce',
        other: '${count} gün önve',
      );
  @override
  String inDaysCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: '${count} gün içinde',
        other: '${count} gün içinde',
      );
  @override
  String scheduleFrequencyEveryNDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: 'Her gün',
        other: 'Her ${count} gün',
      );
  @override
  String scheduleFrequencyOnDayEveryNMonths(
          {required num count, required Object day}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: 'Gün ${day}, her ay',
        other: 'Gün ${day}, her ${count} ay',
      );
  @override
  String schedulesCreated({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: '${count} oluşturuldu',
        other: '${count} oluşturuldu',
      );
  @override
  String onHrtForDays({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: '1 gündür HRT\'de',
        other: '${count} gündür HRT\'de',
      );
  @override
  String onHrtForWeeks({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: '1 haftadır HRT\'de',
        other: '${count} haftadır HRT\'de',
      );
  @override
  String onHrtForMonths({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: '1 aydır HRT\'de',
        other: '${count} aydır HRT\'de',
      );
  @override
  String onHrtForYears({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: '1 yıldır HRT\'de',
        other: '${count} yıldır HRT\'de',
      );
  @override
  String intakesLoggedCount({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: '1 giriş yapıldı',
        other: '${count} giriş yapıldı',
      );
  @override
  String remaining({required num count, required Object unit}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: '${count} ${unit} kaldı',
        other: '${count} ${unit} kaldı',
      );
  @override
  String syringeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: '1 şırınga kaldı',
        other: '${count} şırınga kaldı',
      );
  @override
  String wipeRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: '1 bez kaldı',
        other: '${count} bez kaldı',
      );
  @override
  String needleRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: '1 iğne kaldı',
        other: '${count} iğne kaldı',
      );
  @override
  String glovesRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: '1 eldiven kaldı',
        other: '${count} eldiven kaldı',
      );
  @override
  String bandageRemaining({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: '1 bandaj kaldı',
        other: '${count} bandaj kaldı',
      );
  @override
  String administrationRouteUnitMl({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: 'ml',
        other: 'ml',
      );
  @override
  String administrationRouteUnitPill({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: 'hap',
        other: 'hap',
      );
  @override
  String administrationRouteUnitPatch({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: 'Bant',
        other: 'Bant',
      );
  @override
  String administrationRouteUnitPump({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: 'pompa',
        other: 'pompa',
      );
  @override
  String administrationRouteUnitSachet({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: 'paket',
        other: 'paket',
      );
  @override
  String administrationRouteUnitGram({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: 'gram',
        other: 'gram',
      );
  @override
  String administrationRouteUnitImplant({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: 'implant',
        other: 'implant',
      );
  @override
  String administrationRouteUnitSuppository({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: 'fitil',
        other: 'fitil',
      );
  @override
  String administrationRouteUnitSpray({required num count}) =>
      (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
        count,
        one: 'sprey',
        other: 'sprey',
      );
}

/// The flat map containing all translations for locale <tr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTr {
  dynamic _flatMapFunction(String path) {
    return switch (path) {
      'appTitle' => 'Mona',
      'nav_home' => 'Mona',
      'nav_intakes' => 'Girişler',
      'nav_levels' => 'Seviyeler',
      'nav_supplies' => 'Malzemeler',
      'takeAnIntake' => 'Bir alım yap',
      'addAnItem' => 'Ürün ekle',
      'empty_home' => 'Ayarlardan bir program ekleyerek başla',
      'allDone' => 'Hepsi tamam!',
      'noIntakesDue' => 'Bugün yapılacak giriş yok',
      'upcoming' => 'Yakında',
      'asNeeded' => 'Gerektiğinde',
      'taken' => 'Alındı',
      'yesterday' => 'dün',
      'tomorrow' => 'yarın',
      'lastTaken' => 'Son alındı',
      'neverTakenYet' => 'Hiç alınmadı',
      'scheduleFrequencyDaily' => 'Günlük',
      'scheduleFrequencyDailyDescription' => 'Her gün, belirli zamanlarda',
      'scheduleFrequencyInterval' => 'Arada',
      'scheduleFrequencyIntervalDescription' => 'Her birkaç günde',
      'scheduleFrequencyWeekly' => 'Haftalık',
      'scheduleFrequencyWeeklyDescription' => 'Haftanın belirli günleri',
      'scheduleFrequencyMonthly' => 'Aylık',
      'scheduleFrequencyMonthlyDescription' => 'Her ayın aynı gününde',
      'scheduleFrequencyAsNeeded' => 'Gerektiğinde',
      'scheduleFrequencyAsNeededDescription' => 'Sabit program yok',
      'newUpdateAvailable' => 'Yeni bir güncelleme var!',
      'goToSettings' => 'Ayarlara git',
      'settingsTitle' => 'Ayarlar',
      'notifications' => 'Bildirimler',
      'schedulesAndNotifications' => 'Programlar & bildirimler',
      'general' => 'Genel',
      'schedules' => 'Programlar',
      'noSchedules' => 'Program yok',
      'language' => 'Dil',
      'languageFollowDevice' => 'Cihaz dilini takip et',
      'enableNotifications' => 'Bildirimleri aç',
      'enableNotificationsDescription' => 'Hatırlatıcı gönder',
      'anchorToLastIntake' => 'Son alıma göre tekrar hesapla',
      'anchorToLastIntakeDescription' =>
        'Sonraki alımını aldıktan tam bir aralık sonra bir sonraki ilacı almayı planlar',
      'notificationsDisabledTitle' => 'Bildirimler kapalı',
      'clickToOpenSettings' => 'Ayarları açmak için basın',
      'exactRemindersDisabled' => 'Tam hatırlatma saatleri kapalı',
      'remindersDelayed' =>
        'Hatırlatıcılar biraz gecikebilir. Ayarları açmak için dokunun.',
      'medicalSettings' => 'Medikal ayarlar',
      'theme' => 'Tema',
      'themeCustomizeColors' => 'Uygulama renklerini özelleştir',
      'customThemeEnabled' => 'Özel tema',
      'themeGenerate' => 'Üret',
      'themeVariant' => 'Varyant',
      'themeContrast' => 'Kontrast',
      'themeContrastStandard' => 'Standart',
      'themeContrastMedium' => 'Orta',
      'themeContrastHigh' => 'Yüksek',
      'autoUpdate' => 'Otomatik Güncelleme',
      'autoUpdateDescription' =>
        'Uygulama açıldığında güncellemeleri otomatik denetle',
      'checkForUpdates' => 'Güncellemeleri Denetle',
      'checkForUpdatesDescription' =>
        'Son sürüm için manuel denetle\nBu seni internete bağlayacak\n(Veri gönderilmeyecek)',
      'appVersion' => ({required Object version}) => 'Mona versiyon ${version}',
      'getInvolved' => 'Dahil ol',
      'reportBug' => 'Hata bildir',
      'reportBugDescription' => 'Github\'da bir sorun aç',
      'translateApp' => 'Uygulamayı çevir',
      'translateAppDescription' =>
        'Mona\'yı Weblate üzerinde çevirmeye yardım et',
      'missingTranslation' => 'Bir çeviri mi eksik?',
      'donate' => 'Bağış Yap',
      'donateDescription' => 'Mona\'yı Ko-fi üzerinde destekle',
      'backupSaved' => 'Yedekleme kaydedildi',
      'exportFailed' => ({required Object error}) =>
          'Dışa aktarma başarısız: ${error}',
      'importDataTitle' => 'Veri İçe Aktar',
      'importDataSubtitle' => 'JSON yedeğinden veri geri yükle',
      'importDataOverwriteWarning' =>
        'Bu yedek ile tüm mevcut verinizin üzerine yazacak. Bu işlem geri alınamaz. Devam etmek istiyor musun?',
      'importConfirm' => 'İçe Aktar',
      'importSuccessfulTitle' => 'İçe Aktarma Başarılı',
      'importRestartRequired' =>
        'Geri yüklemeyi uygulamak için lütfen uygulamayı yeniden başlat.',
      'closeApp' => 'Uygulamayı Kapat',
      'importFailed' => ({required Object error}) =>
          'İçe aktarma başarısız: ${error}',
      'updates' => 'Güncellemeler',
      'dataManagement' => 'Veri Yönetimi',
      'exportDataTitle' => 'Veri Dışa Aktar',
      'exportDataSubtitle' => 'Verini JSON dosyasına kaydet',
      'units' => 'Birimler',
      'updateNoCompatibleApk' => 'Cihazın için uygun güncelleme bulunamadı.',
      'updateAppUpToDate' => 'Uygulaman güncel!',
      'updateCheckNetworkError' => 'Güncellemeler şimdilik denetlenemiyor.',
      'updateDialogTitle' => 'Güncelleme Mevcut',
      'updateDialogBody' => (
              {required Object latest, required Object current}) =>
          'Versiyon ${latest} mevcut! (Şu anki: ${current}\n\nCihazın ile uyumlu bir güncelleme kurulmak için hazır.',
      'updateDownloadAndInstall' => 'İndir & Yükle',
      'updateInstallPermissionRequired' =>
        'Güncellemeleri yüklemek için izin gerekli.',
      'updateDownloadingTitle' => 'Güncelleme İndiriliyor...',
      'updateFailedOpenInstaller' => ({required Object message}) =>
          'Yükleyiciyi açarken hata: ${message}',
      'updateDownloadFailed' =>
        'İndirme başarısız. Lütfen bağlantını kontrol et.',
      'secretSettings' => 'Gizli ayarlar',
      'slimeMode' => 'Slime modu',
      'notificationMedicationReminderTitle' =>
        ({required Object scheduleName}) => '${scheduleName} alma zamanı',
      'notificationMedicationReminderBodyDate' => ({required Object date}) =>
          '${date} için planlandı',
      'notificationMedicationReminderBodyTime' => ({required Object time}) =>
          '${time} için planlandı',
      'notificationMedicationReminderBodyWeekday' =>
        ({required Object weekday}) => '${weekday} için planlandı',
      'addSchedule' => 'Program ekle',
      'addScheduleToGetStarted' => 'Başlamak için bir program ekle.',
      'newSchedule' => 'Yeni program',
      'every' => 'Her',
      'days' => 'gün',
      'dayOfMonth' => 'Ayın günü',
      'months' => 'ay',
      'startDate' => 'Başlangıç tarihi',
      'pickATime' => 'Bir zaman seç',
      'addIntakeTime' => 'Bir zaman ekle',
      'editScheduleInfo' => 'Program bilgisini düzenle',
      'scheduling' => 'Planlama',
      'editSchedule' => 'Planı düzenle',
      'deleteSchedule' => ({required Object name}) => 'Sil ${name}?',
      'addNotification' => 'Bildirim ekle',
      'empty_intakes' => 'Alınmış ilaçlar burada görünecek',
      'HrtCounter' => 'HRT\'deki Süre',
      'HrtCounterDescription' =>
        'Ne zamandır HRT\'de olduğunu ve kaç giriş yaptığını göster',
      'hrtWidgetPlaceholder' => 'İlk girişini yapmak için Mona\'yı aç',
      'hrtWidgetPreviewSample' => '8 aydır HRT\'de',
      'hrtWidgetPreviewIntakeSample' => '16 giriş yapıldı',
      'startOfDay' => 'Günün başlangıcı',
      'startOfDayDescription' => ({required Object time}) =>
          '${time} den öncesi bir önceki güne sayılır',
      'chooseSchedule' => 'Program seç',
      'addSchedulesFirst' => 'Önce program ekleyin.',
      'editIntake' => 'Girişi düzenle',
      'date' => 'Tarih',
      'amount' => 'Miktar',
      'takenAmount' => 'Alınan miktar',
      'wastedAmount' => 'İsraf edilmiş miktar',
      'none' => 'Hiçbiri',
      'supplyItem' => 'Sarf malzemesi',
      'chooseItem' => 'Malzeme seç',
      'noItemsToAdd' => 'Mevcut malzeme yok',
      'injectionSide' => 'Enjeksiyon yönü',
      'deleteIntake' => 'Bu girişi sil?',
      'takeMedication' => ({required Object scheduleName}) =>
          '${scheduleName} al',
      'takeIntake' => 'İlaci al',
      'intakeRecorded' => 'Giriş kaydedildi',
      'notes' => 'Notlar',
      'injectionType' => 'Enjeksiyon tipi',
      'intramuscular' => 'Kas içi',
      'subcutaneous' => 'Deri altı',
      'microliters' => 'μL',
      'milliliters' => 'mL',
      'empty_levels' =>
        'Başlamak için bir kan tahlili veya estradiol enjeksiyonu ekle',
      'bloodTestsTitle' => 'Kan Tahlilleri',
      'estradiolLevelsTitle' => 'Estradiol seviyesi',
      'week' => 'W',
      'twoWeeks' => '2 W',
      'threeMonths' => '3 M',
      'sixMonths' => '6 M',
      'month' => 'M',
      'year' => 'Y',
      'empty_blood_tests' =>
        'Verilen kan tahlilleri burada gözükecek. Ekle tuşunu kullanarak başla!',
      'addBloodTest' => 'Kan tahlili ekle',
      'editBloodTest' => 'Kan tahlilini düzenle',
      'newBloodTest' => 'Yeni kan tahlili',
      'deleteBloodTest' => 'Bu kan tahlilini sil?',
      'estradiolLevelLabel' => 'Estradiol seviyesi',
      'testosteroneLevelLabel' => 'Testosteron seviyesi',
      'bloodTestDateLabel' => 'Tahlil tarihi',
      'chartNowConcentration' => ({required Object value}) => 'Şimdi ${value}',
      'chartBloodTestLevelTooltip' =>
        ({required Object date, required Object level}) => '${date}: ${level}',
      'chartLevelTooltip' => ({required Object date, required Object level}) =>
          '${date}: ${level}',
      'empty_supplies' => 'Malzeme yok. Başlamak için bir malzeme ekle.',
      'newItem' => 'Yeni ürün',
      'adminRoute' => 'Alma yolu',
      'totalAmount' => 'Toplam miktar',
      'concentration' => 'Konsantrasyon',
      'dosePerUnitLabel' => ({required Object unit}) => '${unit} başına doz',
      'editItem' => 'Malzemeyi düzenle',
      'usedAmount' => 'Kullanılan miktar',
      'deleteItem' => ({required Object name}) => 'Sil ${name}?',
      'allItemsFilter' => 'Hepsi',
      'medicationItemsFilter' => 'İlaç',
      'genericItems' => 'Sarf malzemeleri',
      'medicationItemType' => 'İlaç',
      'genericItemType' => 'Sarf malzemesi',
      'supplyType' => 'Tür',
      'syringe' => 'Şırıngalar',
      'wipe' => 'Bezler',
      'needle' => 'İğneler',
      'gloves' => 'Eldivenler',
      'bandage' => 'Bandajlar',
      'add' => 'Ekle',
      'save' => 'Kaydet',
      'cancel' => 'İptal et',
      'next' => 'Sonraki',
      'delete' => 'Sil',
      'deleteElement' => 'Bu malzemeyi sil?',
      'irreversibleAction' => 'Bu eylem geri alınamaz.',
      'name' => 'İsim',
      'molecule' => 'Molekül',
      'ester' => 'Ester',
      'estradiol' => 'Estradiol',
      'progesterone' => 'Progesteron',
      'testosterone' => 'Testosteron',
      'nandrolone' => 'Nandrolon',
      'dihydrotestosterone' => 'Dihidrotestosteron',
      'spironolactone' => 'Spironolakton',
      'cyproteroneAcetate' => 'Siprateron asetat',
      'leuprorelinAcetate' => 'Löprolid asetat',
      'bicalutamide' => 'Bikalutamid',
      'decapeptyl' => 'Dekapeptil',
      'raloxifene' => 'Raloksifen',
      'tamoxifen' => 'Tamoksifen',
      'finasteride' => 'Finasterid',
      'dutasteride' => 'Dutasterid',
      'minoxidil' => 'Minoksidil',
      'pioglitazone' => 'Pioglitazon',
      'enanthate' => 'Enantat',
      'valerate' => 'Valerat',
      'cypionate' => 'Sipionat',
      'undecylate' => 'Undesilat',
      'benzoate' => 'Benzoat',
      'cypionateSuspension' => 'Siproat süspansiyonu',
      'medicationEstradiolEnanthate' => 'Estradiol enantat',
      'medicationEstradiolValerate' => 'Estradiol valerat',
      'medicationEstradiolCypionate' => 'Estradiol sipionat',
      'medicationEstradiolUndecylate' => 'Estradiol undesilat',
      'medicationEstradiolBenzoate' => 'Estradiol benzoat',
      'medicationEstradiolCypionateSuspension' =>
        'Estradiol sipionat süspansiyonu',
      'medicationTestosteroneEnanthate' => 'Testosteron enantat',
      'medicationTestosteroneValerate' => 'Testosteron valerat',
      'medicationTestosteroneCypionate' => 'Testosteron sipionat',
      'medicationTestosteroneUndecylate' => 'Testosterone undesilat',
      'medicationTestosteroneBenzoate' => 'Testosteron benzoat',
      'medicationTestosteroneCypionateSuspension' =>
        'Testosteron sipionat süspansiyonu',
      'injection' => 'Enjeksiyon',
      'oral' => 'Oral',
      'sublingual' => 'Dil altı',
      'patch' => 'Bant',
      'gel' => 'Jel',
      'implant' => 'İmplant',
      'suppository' => 'Fitil',
      'transdermalSpray' => 'Transdermal sprey',
      'transdermalDrops' => 'Transdermal damla',
      'deliveryForm' => 'Form',
      'deliveryFormPump' => 'Pompa',
      'deliveryFormSachet' => 'Paket',
      'deliveryFormGram' => 'Tüp',
      'unitMilligram' => 'mg',
      'unitMicrogramPerDay' => 'µg/day',
      'unitPgPerMl' => 'pg/mL',
      'unitPmolPerL' => 'pmol/L',
      'unitNgPerDl' => 'ng/dL',
      'unitNmolPerL' => 'nmol/L',
      'unitNgPerMl' => 'ng/mL',
      'unitNgPerL' => 'ng/L',
      'unitMicrogramPerL' => 'µg/L',
      'valueComparisonEqual' => 'Eşittir',
      'valueComparisonBelow' => 'Veya altında',
      'valueComparisonAbove' => 'Veya üstünde',
      'injectionSideLeft' => 'Sol',
      'injectionSideRight' => 'Sağ',
      'placementLeft' => 'Sol taraf',
      'placementRight' => 'Sağ taraf',
      'placementLeftThigh' => 'Sol uyluk',
      'placementRightThigh' => 'Sağ uyluk',
      'placementLeftArm' => 'Sol kol',
      'placementRightArm' => 'Sağ kol',
      'placementLeftButtock' => 'Sol kalça',
      'placementRightButtock' => 'Sağ kalça',
      'placementLeftAbdomen' => 'Sol karın',
      'placementRightAbdomen' => 'Sağ karın',
      'applicationSites' => 'Uygulama bölgeleri',
      'applicationSitesDescription' =>
        'Dönüşümlü olarak uygulama bölgelerinizi yönetin',
      'applicationSitesInstructions' =>
        'Dönüşümlü uygulama bölgelerini yönetin. Bölgeler kullanım geçmişine göre önerilir. Yeniden sıralamak için basılı tut.',
      'addApplicationSite' => 'Bölge ekle',
      'customSiteLabel' => 'Özel bölge adı',
      'noApplicationSitesYet' => 'Henüz bölge yok',
      'addSiteToGetStarted' =>
        'Başlamak için aşağıya bir uygulama bölgesi ekle.',
      'placementSuggestionPerScheduleTitle' => 'Programa göre öner',
      'placementSuggestionPerScheduleDescription' =>
        'Sonraki uygulama bölgesi önerisini yalnızca bu programın geçmişine dayandır.',
      'requiredField' => 'Zorunlu alan',
      'mustBePositiveNumber' => 'Pozitif bir sayı olmalı',
      'mustBeBetween1And28' => '1 ve 28 arasında olmalı',
      'mustBeAtMost' => ({required Object max}) => 'En fazla ${max} olmalı',
      'invalidTotalAmount' => 'Geçersiz toplam miktar',
      'cannotExceedTotalCapacity' => 'Toplam kapasiteyi geçemezsin',
      'LevelsCalibration' => 'Kalibrasyon',
      'LevelsCalibrationDescription' =>
        'Simülatörü kan tahlillerini baz alarak kalibre et',
      'addWastedAmount' => 'Boşa harcanan miktar ekle',
      'clear' => 'Temizle',
      'deadSpace' => 'Ölü alan',
      'addDeadSpace' => 'Ölü alan ekle',
      'suggested' => 'Önerilen',
      'deadSpaceStandard' => 'Standart',
      'deadSpaceLowDeadSpaceSyringe' => 'Düşük ölü alanlı şırınga',
      'deadSpaceLowDeadSpaceNeedle' => 'Düşük ölü alanlı iğne',
      'deadSpaceFixedNeedle' => 'Düzeltilmiş şırınga iğnesi',
      'deadSpaceCustom' => 'Özel',
      'enterDeadSpace' => 'Ölü alan gir',
      'syringeType' => 'Şırınga tipi',
      'needleType' => 'İğne tipi',
      'notSpecified' => 'Belirtilmemiş',
      'syringeTypeStandard' => 'Standart',
      'syringeTypeLowDeadSpace' => 'Düşük ölü alan',
      'syringeTypeFixedNeedle' => 'Düzeltilmiş iğne',
      'needleTypeStandard' => 'Standart',
      'needleTypeLowDeadSpace' => 'Düşük ölü alan',
      'ok' => 'Tamam',
      'hrtStartDate' => 'HRT\'ye başlama tarihi',
      'hrtStartDateDefault' => 'İlk alımını yaptığın tarih',
      'daysAgoCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: '${count} gün önce',
            other: '${count} gün önve',
          ),
      'inDaysCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: '${count} gün içinde',
            other: '${count} gün içinde',
          ),
      'scheduleFrequencyEveryNDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: 'Her gün',
            other: 'Her ${count} gün',
          ),
      'scheduleFrequencyOnDayEveryNMonths' => (
              {required num count, required Object day}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: 'Gün ${day}, her ay',
            other: 'Gün ${day}, her ${count} ay',
          ),
      'schedulesCreated' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: '${count} oluşturuldu',
            other: '${count} oluşturuldu',
          ),
      'onHrtForDays' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: '1 gündür HRT\'de',
            other: '${count} gündür HRT\'de',
          ),
      'onHrtForWeeks' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: '1 haftadır HRT\'de',
            other: '${count} haftadır HRT\'de',
          ),
      'onHrtForMonths' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: '1 aydır HRT\'de',
            other: '${count} aydır HRT\'de',
          ),
      'onHrtForYears' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: '1 yıldır HRT\'de',
            other: '${count} yıldır HRT\'de',
          ),
      'intakesLoggedCount' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: '1 giriş yapıldı',
            other: '${count} giriş yapıldı',
          ),
      'remaining' => ({required num count, required Object unit}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: '${count} ${unit} kaldı',
            other: '${count} ${unit} kaldı',
          ),
      'syringeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: '1 şırınga kaldı',
            other: '${count} şırınga kaldı',
          ),
      'wipeRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: '1 bez kaldı',
            other: '${count} bez kaldı',
          ),
      'needleRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: '1 iğne kaldı',
            other: '${count} iğne kaldı',
          ),
      'glovesRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: '1 eldiven kaldı',
            other: '${count} eldiven kaldı',
          ),
      'bandageRemaining' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: '1 bandaj kaldı',
            other: '${count} bandaj kaldı',
          ),
      'administrationRouteUnitMl' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: 'ml',
            other: 'ml',
          ),
      'administrationRouteUnitPill' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: 'hap',
            other: 'hap',
          ),
      'administrationRouteUnitPatch' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: 'Bant',
            other: 'Bant',
          ),
      'administrationRouteUnitPump' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: 'pompa',
            other: 'pompa',
          ),
      'administrationRouteUnitSachet' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: 'paket',
            other: 'paket',
          ),
      'administrationRouteUnitGram' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: 'gram',
            other: 'gram',
          ),
      'administrationRouteUnitImplant' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: 'implant',
            other: 'implant',
          ),
      'administrationRouteUnitSuppository' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: 'fitil',
            other: 'fitil',
          ),
      'administrationRouteUnitSpray' => ({required num count}) =>
          (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(
            count,
            one: 'sprey',
            other: 'sprey',
          ),
      _ => null,
    };
  }
}
