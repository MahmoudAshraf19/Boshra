// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Boshra';

  @override
  String get onboarding1Title => 'Boshra... Teman setia di jalan kebaikan';

  @override
  String get onboarding1Desc =>
      'Jadikan harimu lebih dekat kepada Allah, dengan langkah sederhana dan ibadah yang selalu hadir bersamamu.';

  @override
  String get onboarding2Title => 'Semua kebutuhan ibadahmu, di satu tempat';

  @override
  String get onboarding2Desc =>
      'Al-Qur\'an, jadwal shalat, zikir, kiblat, dan doa... dalam satu pengalaman yang sederhana.';

  @override
  String get onboarding3Title =>
      'Langkah kecil setiap hari... membawa dampak besar';

  @override
  String get onboarding3Desc =>
      'Bangun kebiasaan iman, dan manfaatkan setiap momen harimu.';

  @override
  String get startJourney => 'Mulai perjalananmu';

  @override
  String get next => 'Lanjut';

  @override
  String get skip => 'Lewati';

  @override
  String get navHome => 'Beranda';

  @override
  String get navQuran => 'Al-Qur\'an';

  @override
  String get navAzkar => 'Zikir';

  @override
  String get navQibla => 'Kiblat';

  @override
  String get navRadio => 'Radio';

  @override
  String get navMore => 'Lainnya';

  @override
  String nextPrayerTitle(String prayerName) {
    return '$prayerName';
  }

  @override
  String untilNextPrayer(String prayerName) {
    return 'Menuju $prayerName';
  }

  @override
  String get greeting => 'Assalamu\'alaikum👋';

  @override
  String get surahs => 'Surah';

  @override
  String get juzs => 'Juz';

  @override
  String get prayerSettingsTitle => 'Pengaturan Shalat & Azan';

  @override
  String get prePrayerAlertTitle => 'Pengingat Sebelum Shalat (Pra-Azan)';

  @override
  String minutesBeforeAdhan(int minutes) {
    return '$minutes menit sebelum Azan';
  }

  @override
  String get enablePrayerAlertsTitle => 'Aktifkan Pengingat Shalat';

  @override
  String get fajr => 'Subuh';

  @override
  String get dhuhr => 'Zuhur';

  @override
  String get asr => 'Asar';

  @override
  String get maghrib => 'Magrib';

  @override
  String get isha => 'Isya';

  @override
  String get ayahOfTheDay => 'Ayat Hari Ini';

  @override
  String get listen => 'Dengarkan';

  @override
  String get tafseer => 'Tafsir';

  @override
  String surahAndVerse(String surahName, String verseNumber) {
    return '$surahName • Ayat $verseNumber';
  }

  @override
  String get dailyWird => 'Selesaikan Wirid Harianmu';

  @override
  String get morningAzkar => 'Zikir Pagi';

  @override
  String get eveningAzkar => 'Zikir Petang';

  @override
  String get continueReading => 'Lanjutkan';

  @override
  String get morningAzkarNotificationTitle => 'Zikir Pagi 🌅';

  @override
  String get morningAzkarNotificationBody =>
      'Awali harimu dengan mengingat Allah';

  @override
  String get eveningAzkarNotificationTitle => 'Zikir Petang 🌙';

  @override
  String get eveningAzkarNotificationBody =>
      'Akhiri harimu dengan mengingat Allah';

  @override
  String get quickAccess => 'Akses Cepat';

  @override
  String get qibla => 'Kiblat';

  @override
  String get recitation => 'Tilawah';

  @override
  String get quran => 'Al-Qur\'an';

  @override
  String get quranRadio => 'Radio Al-Qur\'an';

  @override
  String get azkar => 'Zikir';

  @override
  String get continueReadingCardTitle => 'Lanjut Membaca';

  @override
  String surahName(String surahName) {
    return 'Surah $surahName';
  }

  @override
  String ayahNumber(String number) {
    return 'Ayat $number';
  }

  @override
  String get selectedRecitationTitle => 'Tilawah Pilihan';

  @override
  String get live => 'Langsung';

  @override
  String get quranScreenTitle => 'Al-Qur\'an Al-Karim';

  @override
  String get startQuranJourney => 'Mulai perjalananmu bersama Al-Qur\'an';

  @override
  String get openSurahAndRead => 'Buka sebuah surah dan mulai membaca';

  @override
  String get browseSurahs => 'Jelajahi Surah';

  @override
  String get searchSurah => 'Cari surah...';

  @override
  String get tabSurahs => 'Surah';

  @override
  String get tabJuzs => 'Juz';

  @override
  String get tabHizbs => 'Hizb';

  @override
  String get meccan => 'Makkiyah';

  @override
  String get medinan => 'Madaniyah';

  @override
  String ayahsCount(Object count) {
    return '$count Ayat';
  }

  @override
  String get tafsirOption => 'Tafsir';

  @override
  String get recitationOption => 'Tilawah';

  @override
  String get downloadOption => 'Unduh';

  @override
  String get shareOption => 'Bagikan';

  @override
  String get infoOption => 'Informasi';

  @override
  String get copyOption => 'Salin';

  @override
  String get copiedSuccessfully => 'Ayat disalin ke papan klip';

  @override
  String get azkarScreenTitle => 'Zikir';

  @override
  String get azkarScreenSubtitle => 'Dekat dengan Allah... di setiap waktu';

  @override
  String get azkarCategoryMorning => 'Zikir Pagi';

  @override
  String get azkarCategoryMorningSub => 'Zikir-zikir di waktu pagi';

  @override
  String get azkarCategoryEvening => 'Zikir Petang';

  @override
  String get azkarCategoryEveningSub => 'Zikir-zikir di waktu petang';

  @override
  String get azkarCategoryPrayer => 'Setelah Shalat';

  @override
  String get azkarCategoryPrayerSub => 'Zikir-zikir setelah shalat';

  @override
  String get azkarCategorySleep => 'Zikir Tidur';

  @override
  String get azkarCategorySleepSub => 'Zikir-zikir sebelum tidur';

  @override
  String get azkarCategoryProtection => 'Zikir Perlindungan';

  @override
  String get azkarCategoryProtectionSub => 'Untuk perlindungan dan ketenangan';

  @override
  String get azkarCategoryDaily => 'Zikir Harian';

  @override
  String get azkarCategoryDailySub => 'Berbagai zikir sepanjang hari';

  @override
  String get azkarAllCategories => 'Semua Kategori';

  @override
  String get quranMessageNotificationTitle => 'Pesan dari Al-Qur\'an 🌿';

  @override
  String get saveBookmark => 'Simpan Penanda';

  @override
  String bookmarkSavedSuccessfully(String surahName, String ayahNumber) {
    return 'Penanda disimpan di Surah $surahName Ayat $ayahNumber';
  }

  @override
  String get qiblaDirection => 'Arah Kiblat';

  @override
  String get qiblaAccurate => 'Kiblat Akurat';

  @override
  String get youAreFacingQibla => 'Anda sekarang menghadap Kiblat';

  @override
  String get qiblaCalibration => 'Kalibrasi Kiblat';

  @override
  String get qiblaCalibrationDesc =>
      'Gerakkan ponsel perlahan membentuk angka 8 hingga kompas terkalibrasi.';

  @override
  String get findingLocation => 'Mencari lokasi...';

  @override
  String get locationPermissionError =>
      'Tidak dapat mengakses lokasi. Mohon aktifkan GPS.';

  @override
  String get locationPermissionTitle => 'Izinkan Akses Lokasi';

  @override
  String get locationPermissionDesc =>
      'Kami memerlukan lokasi Anda untuk menghitung arah Kiblat secara akurat berdasarkan posisi saat ini.';

  @override
  String get preciseQibla => 'Kiblat Akurat';

  @override
  String get exactLocation => 'Lokasi Tepat Anda';

  @override
  String get alwaysUpToDate => 'Selalu Diperbarui';

  @override
  String get allowLocationBtn => 'Izinkan Akses Lokasi';

  @override
  String get notNow => 'Nanti Saja';

  @override
  String get startupLocationTitle => 'Akses Lokasi';

  @override
  String startupLocationDescSaved(String locationName) {
    return 'Kami memerlukan lokasi Anda untuk Jadwal Shalat dan arah Kiblat yang akurat.\n\nJika tidak diizinkan, kami akan menggunakan lokasi terakhir yang tersimpan: $locationName.';
  }

  @override
  String get startupLocationDescDefault =>
      'Kami memerlukan lokasi Anda untuk Jadwal Shalat dan arah Kiblat yang akurat.\n\nJika tidak diizinkan, kami akan menggunakan lokasi default: Makkah, Arab Saudi.';

  @override
  String get moreScreenTitle => 'Lainnya';

  @override
  String get generalSettings => 'Umum';

  @override
  String get appearance => 'Tampilan';

  @override
  String get systemDefault => 'Default Sistem';

  @override
  String get appLanguage => 'Bahasa Aplikasi';

  @override
  String get alertsSettings => 'Pengingat';

  @override
  String get notifications => 'Notifikasi';

  @override
  String get adhanAndReminders => 'Azan & pengingat shalat';

  @override
  String get dataAndStorage => 'Data & Penyimpanan';

  @override
  String get storage => 'Penyimpanan';

  @override
  String get storageDesc => 'Kelola surah yang diunduh';

  @override
  String get infoAndSupport => 'Info & Dukungan';

  @override
  String get privacyAndPermissions => 'Privasi & Izin';

  @override
  String get aboutBoshra => 'Tentang Boshra';

  @override
  String get downloadedOption => 'Terunduh';

  @override
  String get totalUsed => 'Total Terpakai';

  @override
  String get systemApp => 'Sistem (Ukuran Aplikasi)';

  @override
  String get downloadedSurahs => 'Surah Terunduh';

  @override
  String get cache => 'Cache';

  @override
  String get manageDownloads => 'Kelola Unduhan';

  @override
  String get clearCache => 'Hapus Cache';

  @override
  String get clearAllDownloads => 'Hapus Semua Unduhan';

  @override
  String get clearWarning =>
      'Ini akan menghapus semua konten yang diunduh dan tidak dapat dibatalkan.';

  @override
  String get notEnoughSpace =>
      'Ruang penyimpanan tidak cukup (batas 3 GB tercapai).';

  @override
  String get clearCacheWarning =>
      'Apakah Anda yakin? Ini akan menghapus sebagian data sementara seperti lokasi tersimpan Anda.';

  @override
  String get clearAllData => 'Hapus Semua Data';

  @override
  String get clearDataWarning =>
      'Apakah Anda yakin? Ini akan menghapus semua data, pengaturan, dan unduhan Anda. Aplikasi akan kembali ke kondisi awal.';

  @override
  String get yesClear => 'Ya, Hapus';

  @override
  String get cancel => 'Batal';

  @override
  String get yourPrivacyMatters => 'Privasi Anda sangat penting bagi kami.';

  @override
  String get privacyRequestsDesc =>
      'Boshra hanya meminta izin yang diperlukan untuk menjalankan fitur-fiturnya.';

  @override
  String get permissions => 'Izin';

  @override
  String get locationPermDesc =>
      'Digunakan untuk menghitung jadwal shalat yang akurat dan menentukan arah Kiblat berdasarkan lokasi Anda.';

  @override
  String get statusAllowed => 'Diizinkan';

  @override
  String get statusDenied => 'Ditolak';

  @override
  String get notificationsPermDesc =>
      'Digunakan untuk mengirim jadwal shalat, pengingat Azan, dan pengingat Zikir.';

  @override
  String get yourData => 'Data Anda';

  @override
  String get yourDataDesc1 =>
      'Boshra tidak memerlukan akun atau masuk (login).';

  @override
  String get yourDataDesc2 =>
      'Preferensi, konten unduhan, dan pengaturan aplikasi lokal Anda disimpan di perangkat Anda untuk menjalankan fitur aplikasi.';

  @override
  String get privacy => 'Privasi';

  @override
  String get privacyPolicyDesc =>
      'Pelajari cara Boshra mengumpulkan, menggunakan, menyimpan, dan melindungi informasi.';

  @override
  String get termsAndConditions => 'Syarat & Ketentuan';

  @override
  String get termsDesc => 'Baca ketentuan yang mengatur penggunaan Boshra.';

  @override
  String get dataAndPrivacy => 'Data & Privasi';

  @override
  String get dataPrivacyDesc =>
      'Pelajari informasi yang diproses oleh Boshra dan pilihan privasi Anda.';

  @override
  String get permissionManagement => 'Pengelolaan Izin';

  @override
  String get manageLocationPerm => 'Kelola Izin Lokasi';

  @override
  String get manageLocationDesc =>
      'Buka pengaturan perangkat untuk mengubah akses lokasi.';

  @override
  String get manageNotificationsPerm => 'Kelola Izin Notifikasi';

  @override
  String get manageNotificationsDesc =>
      'Buka pengaturan perangkat untuk mengubah akses notifikasi.';

  @override
  String get localData => 'Data Lokal';

  @override
  String get clearLocalDataDesc =>
      'Hapus data Boshra yang tersimpan secara lokal di perangkat ini.';

  @override
  String get clearDownloadsDesc =>
      'Hapus audio Al-Qur\'an yang diunduh dan konten luring lainnya.';

  @override
  String get privacyNote => 'Catatan Privasi';

  @override
  String get privacyNoteDesc =>
      'Boshra menggunakan lokasi hanya untuk fitur yang membutuhkannya, seperti Jadwal Shalat dan arah Kiblat.';

  @override
  String get boshraTagline =>
      'Teman harianmu untuk Al-Qur\'an, shalat, dan zikir.';

  @override
  String get boshraAboutDesc =>
      'Boshra adalah pendamping Islami yang dirancang untuk membuat ibadah sehari-hari lebih mudah, tenang, dan terjangkau.';

  @override
  String get whatYouCanDo => 'Apa yang bisa Anda lakukan dengan Boshra';

  @override
  String get quranDesc =>
      'Baca Al-Qur\'an dengan pengalaman membaca yang bersih dan nyaman.';

  @override
  String get quranRecitation => 'Tilawah Al-Qur\'an';

  @override
  String get quranRecitationDesc =>
      'Dengarkan tilawah Al-Qur\'an dari qari pilihan Anda.';

  @override
  String get azkarDesc =>
      'Jaga zikir harian Anda dengan kumpulan zikir yang rapi dan mudah digunakan.';

  @override
  String get prayerTimesDesc =>
      'Dapatkan jadwal shalat yang akurat sesuai lokasi Anda.';

  @override
  String get qiblaDesc =>
      'Temukan arah Ka\'bah menggunakan lokasi dan kompas perangkat Anda.';

  @override
  String get reminders => 'Pengingat';

  @override
  String get remindersDesc =>
      'Terima pengingat tepat waktu agar tetap terhubung dengan ibadah sepanjang hari.';

  @override
  String get appInfo => 'Informasi Aplikasi';

  @override
  String get version => 'Versi';

  @override
  String get buildNumber => 'Build';

  @override
  String get moreOptions => 'Lainnya';

  @override
  String get rateBoshra => 'Beri Rating Boshra';

  @override
  String get rateBoshraDesc => 'Dukung Boshra dengan meninggalkan ulasan.';

  @override
  String get shareBoshra => 'Bagikan Boshra';

  @override
  String get shareBoshraDesc => 'Bagikan Boshra kepada keluarga dan teman.';

  @override
  String get contactUs => 'Hubungi Kami';

  @override
  String get contactUsDesc => 'Hubungi Mahmoud Ashraf.';

  @override
  String get openSourceLicenses => 'Lisensi Sumber Terbuka';

  @override
  String get openSourceDesc =>
      'Lihat lisensi perangkat lunak sumber terbuka pihak ketiga yang digunakan Boshra.';

  @override
  String get madeWithCare =>
      'Dibuat dengan penuh perhatian bagi siapa saja yang ingin lebih dekat dengan Al-Qur\'an dan zikir.';

  @override
  String get locationText => 'Lokasi';

  @override
  String get privacyPolicyText => 'Kebijakan Privasi';

  @override
  String get clearLocalDataText => 'Hapus Data Lokal';

  @override
  String get prayerTimesText => 'Jadwal Shalat';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeLightDesc => 'Tampilan krem hangat yang bersih';

  @override
  String get themeDark => 'Gelap';

  @override
  String get themeDarkDesc => 'Tampilan zaitun gelap yang tenang';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeSystemDesc => 'Ikuti pengaturan perangkat';

  @override
  String get soundType => 'Jenis Notifikasi';

  @override
  String get soundSilent => 'Senyap (Tanpa suara)';

  @override
  String get soundShort => 'Nada Singkat';

  @override
  String get soundAdhan => 'Azan Penuh';

  @override
  String get prePrayerAlertDesc => 'Ingatkan sebelum Azan selama';

  @override
  String prayerNotifTitle(String prayerName) {
    return 'Waktunya shalat $prayerName';
  }

  @override
  String get prayerNotifBody => 'Mari menunaikan shalat';

  @override
  String prePrayerNotifTitle(String prayerName) {
    return 'Waktu shalat $prayerName sudah dekat';
  }

  @override
  String prePrayerNotifBody(int minutes) {
    return '$minutes menit lagi menuju Azan';
  }

  @override
  String get notifDisabledTitle => 'Notifikasi dimatikan';

  @override
  String get notifDisabledDesc =>
      'Aktifkan notifikasi agar Azan dan pengingat tiba tepat waktu.';

  @override
  String get exactAlarmTitle => 'Alarm tepat waktu dimatikan';

  @override
  String get exactAlarmDesc =>
      'Izinkan “Alarm & pengingat” agar Azan berkumandang tepat pada waktunya.';

  @override
  String get openSettings => 'Buka Pengaturan';

  @override
  String get retry => 'Coba Lagi';

  @override
  String get errorGeneric => 'Terjadi kesalahan. Silakan coba lagi.';

  @override
  String get errorNoInternet =>
      'Tidak ada koneksi internet. Periksa koneksi Anda lalu coba lagi.';

  @override
  String get errorLoadFailed => 'Gagal memuat konten.';

  @override
  String get downloadingProgress => 'Mengunduh…';

  @override
  String get downloadSuccess => 'Berhasil diunduh';

  @override
  String get downloadFailed => 'Unduhan gagal. Silakan coba lagi.';

  @override
  String get shareFailed => 'Gagal membuat gambar. Silakan coba lagi.';

  @override
  String get audioLoadFailed => 'Gagal memutar audio. Periksa koneksi Anda.';

  @override
  String get radioLoadFailed => 'Gagal memuat stasiun radio';

  @override
  String get continueReadingBtn => 'Lanjut Membaca';

  @override
  String get permSetupTitle => 'Jangan lewatkan waktu shalat';

  @override
  String get permSetupSubtitle =>
      'Berikan beberapa izin sekali saja agar Azan dan pengingat selalu tiba tepat waktu — bahkan saat aplikasi ditutup.';

  @override
  String get permNotifTitle => 'Notifikasi';

  @override
  String get permNotifDesc =>
      'Untuk menampilkan Azan, pengingat shalat, zikir, dan pesan Al-Qur\'an.';

  @override
  String get permExactTitle => 'Alarm & pengingat';

  @override
  String get permExactDesc =>
      'Memungkinkan Android mengumandangkan Azan tepat pada menitnya.';

  @override
  String get permBatteryTitle => 'Baterai tanpa batasan';

  @override
  String get permBatteryDesc =>
      'Mencegah sistem menonaktifkan aplikasi di latar belakang dan melewatkan notifikasi.';

  @override
  String get permAutostartTitle => 'Mulai otomatis & latar belakang';

  @override
  String permAutostartDesc(String brand) {
    return 'Merek ponsel Anda ($brand) mungkin memblokir aplikasi latar belakang. Izinkan Boshra untuk mulai otomatis dan berjalan di latar belakang.';
  }

  @override
  String get permChannelsTitle => 'Kategori notifikasi & suara';

  @override
  String get permChannelsDesc =>
      'Beberapa kategori notifikasi dimatikan. Aktifkan agar suara Azan terdengar.';

  @override
  String get permAllowAll => 'Izinkan semua';

  @override
  String get permAllow => 'Izinkan';

  @override
  String get permGranted => 'Diizinkan';

  @override
  String get permContinue => 'Lanjutkan';

  @override
  String get permLater => 'Nanti';

  @override
  String get permAllSet => 'Semua siap! Notifikasi akan tiba secara andal.';

  @override
  String get permMissingNote =>
      'Beberapa izin masih nonaktif. Notifikasi mungkin terlambat atau tidak muncul.';

  @override
  String get permFix => 'Perbaiki sekarang';

  @override
  String get adhanStopAction => 'Hentikan Azan';

  @override
  String get adhanBannerTitle => 'Spanduk Azan';

  @override
  String get adhanBannerDesc =>
      'Muncul di bagian atas layar dan layar kunci saat waktu Azan, dilengkapi tombol untuk menghentikannya.';

  @override
  String get adhanBannerPreview => 'Pratinjau spanduk';

  @override
  String get adhanBannerVerse =>
      'Sungguh, shalat itu adalah kewajiban yang ditentukan waktunya atas orang-orang yang beriman.';

  @override
  String get notifSettingsTitle => 'Notifikasi & Azan';

  @override
  String get modeSilent => 'Senyap';

  @override
  String get modeShort => 'Peringatan singkat';

  @override
  String get modeAdhan => 'Azan Penuh';

  @override
  String get modeSilentDesc => 'Notifikasi tanpa suara';

  @override
  String get modeShortDesc => 'Suara notifikasi biasa';

  @override
  String get modeAdhanDesc => 'Azan penuh dengan tombol Hentikan';

  @override
  String minutesShort(int minutes) {
    return '$minutes mnt';
  }

  @override
  String get remindersSection => 'Pengingat harian';

  @override
  String afterFajrDesc(int minutes) {
    return '$minutes mnt setelah Subuh';
  }

  @override
  String afterAsrDesc(int minutes) {
    return '$minutes mnt setelah Asar (sebelum magrib)';
  }

  @override
  String get ayahReminderTitle => 'Ayat hari ini';

  @override
  String get ayahReminderDesc =>
      'Ayat baru setiap hari pada waktu pilihan Anda';

  @override
  String get reminderTime => 'Waktu';

  @override
  String get muadhinTitle => 'Muazin';

  @override
  String get atAdhanTime => 'Saat waktu Azan';

  @override
  String get advancedSection => 'Akurasi & perhitungan';

  @override
  String get calcMethodTitle => 'Metode perhitungan';

  @override
  String get calcMethodAuto => 'Otomatis (sesuai lokasi Anda)';

  @override
  String get asrSchoolTitle => 'Perhitungan Asar';

  @override
  String get asrStandard => 'Standar (Syafi\'i, Maliki, Hanbali)';

  @override
  String get asrHanafi => 'Hanafi';

  @override
  String get adjustTimesTitle => 'Penyesuaian waktu (menit)';

  @override
  String get testAdhanButton => 'Uji Azan sekarang';

  @override
  String get locationFallbackWarning =>
      'Lokasi Anda tidak tersedia, sehingga waktu dihitung untuk Makkah. Aktifkan lokasi agar jadwal akurat.';

  @override
  String get sadaqaJariyaTitle => 'Sedekah Jariyah';

  @override
  String get sadaqaHadith =>
      '“Barangsiapa menunjukkan kepada kebaikan, maka baginya pahala seperti orang yang melakukannya.”';

  @override
  String get narratedByMuslim => 'HR. Muslim';

  @override
  String get yourInviteCode => 'Kode undangan Anda';

  @override
  String get codeCopied => 'Kode disalin';

  @override
  String get shareAppButton => 'Bagikan aplikasi';

  @override
  String get shareViaWhatsApp => 'Bagikan lewat WhatsApp';

  @override
  String get startFirstShare => 'Buat bagikan pertamamu 🌱';

  @override
  String sharedTimesCount(Object count) {
    return 'Anda telah membagikan aplikasi $count kali — semoga Allah menerimanya';
  }

  @override
  String get haveFriendCode => 'Punya kode undangan dari teman?';

  @override
  String recordedInviteFrom(Object code) {
    return 'Undangan $code tercatat — semoga Allah membalas kebaikan mereka';
  }

  @override
  String get invalidInviteCode => 'Kode tidak valid (contoh: BSH-AB3K9)';

  @override
  String get ownInviteCodeError => 'Itu adalah kode Anda sendiri 🙂';

  @override
  String inviteShareMessage(Object code, Object link) {
    return 'Saya memakai \"Boshra\" untuk Azan, Al-Qur\'an, dan Zikir — sangat saya rekomendasikan 🌙\nBagikan sebagai sedekah jariyah — “Barangsiapa menunjukkan kepada kebaikan, maka baginya pahala seperti orang yang melakukannya.”\n\n$link\nKode undangan: $code';
  }

  @override
  String get diagTitle => 'Apakah Azan akan berbunyi?';

  @override
  String get diagAllGood =>
      'Semua baik — insyaAllah Azan akan berkumandang tepat waktu';

  @override
  String diagCanImprove(Object count) {
    return 'Azan seharusnya berbunyi, namun $count hal dapat ditingkatkan';
  }

  @override
  String diagProblemsFound(Object count) {
    return '$count masalah dapat menghambat Azan — perbaiki dengan tombol di bawah';
  }

  @override
  String get diagFix => 'Perbaiki';

  @override
  String get diagTestAdhanNow => 'Uji Azan sekarang';

  @override
  String get diagReschedule => 'Jadwalkan ulang';

  @override
  String get diagRecentEvents => 'Aktivitas terbaru';

  @override
  String get diagNoEvents => 'Belum ada aktivitas';

  @override
  String get diagCopyReport => 'Salin laporan untuk dukungan';

  @override
  String get diagReportCopied => 'Laporan dukungan disalin';

  @override
  String get diagNotifications => 'Notifikasi';

  @override
  String get diagNotifEnabled => 'Aktif';

  @override
  String get diagNotifBlocked => 'Diblokir — Azan tidak dapat muncul';

  @override
  String get diagEnable => 'Aktifkan';

  @override
  String get diagChannels => 'Saluran notifikasi';

  @override
  String get diagChannelsAllEnabled => 'Semua aktif';

  @override
  String get diagChannelMuted =>
      'Ada saluran yang dibisukan di pengaturan sistem';

  @override
  String get diagOpenSettings => 'Buka pengaturan';

  @override
  String get diagExactAlarms => 'Alarm tepat waktu';

  @override
  String get diagExactAlarmsAllowed => 'Diizinkan — Azan berbunyi tepat detik';

  @override
  String get diagExactAlarmsNotAllowed =>
      'Tidak diizinkan — Azan bisa terlambat';

  @override
  String get diagAllow => 'Izinkan';

  @override
  String get diagBattery => 'Optimasi baterai';

  @override
  String get diagBatteryExempt => 'Aplikasi dikecualikan';

  @override
  String get diagBatteryMayKill =>
      'Sistem dapat menghentikan aplikasi di latar belakang';

  @override
  String get diagExempt => 'Kecualikan';

  @override
  String get diagPrayerMode => 'Mode shalat';

  @override
  String get diagPrayerModeFullSilence =>
      'Senyap penuh siap (akses Jangan Ganggu diberikan)';

  @override
  String get diagPrayerModeVibrateOnly =>
      'Tanpa akses “Jangan Ganggu”, kami hanya dapat mengalihkan ke mode getar';

  @override
  String get diagGrantPermission => 'Beri akses';

  @override
  String get diagAutostart => 'Mulai otomatis';

  @override
  String diagAutostartConfigured(Object brand) {
    return 'Sudah diatur ($brand)';
  }

  @override
  String diagAutostartNeeds(Object brand) {
    return '$brand menutup aplikasi latar belakang — aktifkan mulai otomatis';
  }

  @override
  String get diagOpen => 'Buka';

  @override
  String get diagLocation => 'Lokasi';

  @override
  String diagLocationManual(Object city) {
    return 'Kota manual: $city';
  }

  @override
  String get diagLocationApprox => 'Perkiraan';

  @override
  String get diagLocationUnknown => 'Tidak diketahui — memakai kota default';

  @override
  String get diagLocationGpsOff => 'Layanan lokasi (GPS) mati';

  @override
  String get diagLocationDenied => 'Izin lokasi ditolak';

  @override
  String get diagLocationPermanentlyDenied =>
      'Izin ditolak permanen — buka pengaturan';

  @override
  String get diagLocationNoFix =>
      'Perangkat gagal mendapatkan lokasi (sinyal lemah / akurasi lokasi mati)';

  @override
  String get diagLocationMock => 'Lokasi palsu aktif di perangkat — diabaikan';

  @override
  String get diagLocationTzMismatch =>
      'Lokasi bertentangan dengan zona waktu perangkat (lokasi palsu?)';

  @override
  String get diagFixLocation => 'Perbaiki lokasi';

  @override
  String get diagSetLocation => 'Atur';

  @override
  String get diagLastScheduling => 'Penjadwalan terakhir';

  @override
  String get diagNeverScheduled => 'Belum pernah dijadwalkan';

  @override
  String get diagScheduleNow => 'Jadwalkan sekarang';

  @override
  String diagScheduleAlertsCount(Object count) {
    return '$count pengingat';
  }

  @override
  String get diagScheduleIncomplete => 'belum lengkap (perhitungan luring)';

  @override
  String get diagScheduleError => 'kesalahan';

  @override
  String get diagNextAdhan => 'Azan berikutnya';

  @override
  String get diagAllPrayersSilent =>
      'Semua shalat disetel singkat/senyap (tanpa Azan penuh)';

  @override
  String diagArmedAdhansCount(Object count) {
    return '$count Azan terjadwal di sistem';
  }

  @override
  String get diagNoAdhanArmed =>
      'Tidak ada Azan terjadwal di sistem alarm! Ketuk jadwalkan';

  @override
  String get diagOfflineMode => 'Mode luring';

  @override
  String diagOfflineMonthsCached(Object count) {
    return '$count bulan tersimpan — bisa tanpa internet';
  }

  @override
  String diagOfflineMonthsOnly(Object count) {
    return 'Hanya $count bulan tersimpan (otomatis dilengkapi saat daring)';
  }

  @override
  String get diagInternet => 'Internet';

  @override
  String get diagInternetConnected => 'Terhubung ke server jadwal shalat';

  @override
  String get diagInternetUnavailable =>
      'Tidak tersedia saat ini — jadwal tersimpan sudah mencukupi';

  @override
  String get diagTestAdhanTitle => 'Uji Azan';

  @override
  String get diagTestAdhanBody =>
      'Jika Anda mendengar ini, semuanya berjalan baik';

  @override
  String get diagStop => 'Hentikan';

  @override
  String get diagAgoJustNow => 'baru saja';

  @override
  String diagAgoMinutes(Object m) {
    return '$m mnt lalu';
  }

  @override
  String diagAgoHours(Object h) {
    return '$h jam lalu';
  }

  @override
  String diagAgoDays(Object d) {
    return '$d hari lalu';
  }

  @override
  String get zakatCalculatorTitle => 'Kalkulator Zakat';

  @override
  String get zakatCurrency => 'Mata Uang';

  @override
  String get zakatTodayPricesGram => 'Harga hari ini (per gram)';

  @override
  String get zakatRefresh => 'Muat ulang';

  @override
  String get zakatEditManually => 'Ubah manual';

  @override
  String get zakatCouldNotLoadPrices =>
      'Tidak dapat memuat harga (luring). Ketuk ✏️ untuk memasukkan harga per gram.';

  @override
  String get zakatGold24 => 'Emas 24k';

  @override
  String get zakatGold21 => 'Emas 21k';

  @override
  String get zakatGold18 => 'Emas 18k';

  @override
  String get zakatSilver => 'Perak';

  @override
  String get zakatGram => 'g';

  @override
  String get zakatUsingManualPrices => '✏️ Menggunakan harga manual Anda';

  @override
  String zakatWorldPriceStamp(Object date) {
    return 'Harga dunia × kurs — diperbarui $date';
  }

  @override
  String get zakatPriceOld => ' (lama)';

  @override
  String get zakatNisab => 'Nisab';

  @override
  String get zakatGoldNisab => 'Emas (85 g)';

  @override
  String get zakatSilverNisab => 'Perak (595 g)';

  @override
  String get zakatNisabExplanation =>
      'Gunakan nisab sesuai pendapat ulama yang Anda ikuti. Nisab perak lebih rendah nilainya sehingga mencakup lebih banyak orang.';

  @override
  String get zakatYourWealth => 'Harta Anda';

  @override
  String get zakatCashSavings => 'Uang tunai, tabungan & rekening bank';

  @override
  String get zakatSharesInvestments => 'Saham & investasi';

  @override
  String get zakatTradeGoods => 'Barang dagangan (nilai pasar)';

  @override
  String get zakatMoneyOwedToYou => 'Piutang (yang dapat diharapkan kembali)';

  @override
  String get zakatDebtsDue => 'Utang jatuh tempo saat ini (pengurang)';

  @override
  String get zakatJewelleryNote =>
      'Ulama berbeda pendapat soal zakat perhiasan yang dipakai; di sini tetap dihitung — kosongkan kolom emas jika mengikuti pendapat sebaliknya.';

  @override
  String get zakatTotalZakatableWealth => 'Total harta wajib zakat';

  @override
  String get zakatEnterPriceForNisab =>
      'Masukkan harga emas/perak untuk menghitung nisab';

  @override
  String zakatNisabValue(Object amount, Object cur) {
    return 'Nisab: $amount $cur';
  }

  @override
  String get zakatDue25 => 'Zakat wajib dibayar (2,5%)';

  @override
  String get zakatHawlCondition =>
      'Dengan syarat telah mencapai haul (satu tahun hijriah penuh).';

  @override
  String zakatNotEligibleShort(Object amount, Object cur) {
    return 'Di bawah nisab (kurang $amount $cur) — belum wajib zakat saat ini.';
  }

  @override
  String get zakatCopyResult => 'Salin hasil';

  @override
  String get zakatResultCopied => 'Hasil disalin';

  @override
  String get zakatYearlyReminder => 'Pengingat zakat tahunan';

  @override
  String get zakatReminderExplanation =>
      'Pilih tanggal harta Anda mencapai nisab. Kami ingatkan sepekan sebelum haul genap dan pada harinya, setiap tahun (≈354 hari).';

  @override
  String get zakatSetDate => 'Atur tanggal';

  @override
  String zakatNextDue(Object date) {
    return 'Jatuh tempo berikutnya: $date';
  }

  @override
  String get zakatScholarsDisclaimer =>
      'Catatan: hanya panduan umum. Untuk kasus khusus (saham, perusahaan, utang, properti niaga…) silakan bertanya kepada ulama.';

  @override
  String zakatManualPricesTitle(Object cur) {
    return 'Harga lokal manual ($cur)';
  }

  @override
  String get zakatManualPricesDesc =>
      'Harga toko emas lokal dapat berbeda dari harga dunia. Masukkan harga per gram Anda sendiri, atau kosongkan untuk memakai harga otomatis.';

  @override
  String get zakatGold24PerGram => 'Emas 24k per gram';

  @override
  String get zakatSilverPerGram => 'Perak per gram';

  @override
  String get zakatPickHawlHelp => 'Tanggal harta Anda mencapai nisab';

  @override
  String zakatSummaryShare(
    Object cur,
    Object due,
    Object nisabType,
    Object nisabVal,
    Object total,
  ) {
    return 'Zakat — Boshra\nHarta wajib zakat: $total $cur\nNisab ($nisabType): $nisabVal $cur\nZakat wajib (2,5%): $due $cur';
  }

  @override
  String get trackerTitle => 'Pelacak Shalat';

  @override
  String get trackerTimeNotStarted => 'Waktunya belum masuk 🌙';

  @override
  String get trackerLearningHabits => '🧠 Mempelajari kebiasaan Anda';

  @override
  String get trackerLearningDesc =>
      'Catat shalat Anda minimal 5 hari, lalu kami akan menyarankan perbaikan yang dipersonalisasi (dianalisis hanya di perangkat Anda).';

  @override
  String trackerFajrSlips(Object days, Object missed) {
    return '🌅 Subuh terlewat: $missed dari $days hari terakhir';
  }

  @override
  String trackerSleepReminderActive(Object time) {
    return 'Pengingat tidur lebih awal aktif pukul $time setiap malam 🌿';
  }

  @override
  String get trackerSleepReminderSuggest =>
      'Melewatkan Subuh biasanya karena tidur terlalu larut. Ingin pengingat malam untuk tidur lebih awal?';

  @override
  String trackerTurnOnTime(Object time) {
    return 'Aktifkan ($time)';
  }

  @override
  String get trackerNotNow => 'Nanti saja';

  @override
  String get trackerChangeTime => 'Ubah waktu';

  @override
  String get trackerTurnOff => 'Matikan';

  @override
  String get trackerPickAnotherTime => 'Pilih waktu lain';

  @override
  String trackerPrayerNearEnd(Object prayer) {
    return '⏰ $prayer biasanya di akhir waktu';
  }

  @override
  String trackerPrayerNearEndDesc(Object prayer) {
    return 'Pengingat lembut untuk $prayer kini datang lebih awal (pertengahan waktu, bukan menjelang habis).';
  }

  @override
  String get trackerGreatConsistency => '✨ Konsistensi luar biasa';

  @override
  String trackerWeakestPrayer(Object prayer) {
    return '🌿 Shalat terlemah Anda: $prayer';
  }

  @override
  String get trackerNoPrayerSlipping =>
      'Tidak ada shalat yang berulang kali terlewat. Pertahankan!';

  @override
  String trackerPrayerMissedCount(Object days, Object missed) {
    return 'Terlewat $missed kali dalam $days hari terakhir. Pengingat lembut dapat membantu.';
  }

  @override
  String get trackerTurnOffNudge => 'Matikan pengingat lembut';

  @override
  String get trackerTurnOnNudge => 'Aktifkan pengingat lembut';

  @override
  String get trackerStopLearning => 'Berhenti mempelajari kebiasaan saya';

  @override
  String get trackerStartLearning => 'Pelajari kebiasaan saya';

  @override
  String get trackerStartStreakToday => 'Mulai rentetan hari ini';

  @override
  String trackerStreakDays(Object count) {
    return 'Rentetan $count hari, lima waktu penuh';
  }

  @override
  String trackerBestStreakStats(Object best, Object pct) {
    return 'Rentetan terbaik: $best — pekan ini: $pct%';
  }

  @override
  String get trackerToday => 'Hari ini';

  @override
  String get trackerYesterday => 'Kemarin';

  @override
  String get trackerYourGarden => 'Taman Anda 🌳';

  @override
  String get trackerGardenDesc =>
      'Setiap shalat memiliki pohon yang tumbuh setiap hari Anda menjaganya';

  @override
  String get trackerDayUnit => 'hr';

  @override
  String get trackerTodayPrayers => 'Shalat hari ini';

  @override
  String trackerPrayersOnDate(Object date) {
    return 'Shalat $date';
  }

  @override
  String get trackerPrayedMark => 'Sudah shalat ✓';

  @override
  String get trackerNotMarked => 'Belum ditandai';

  @override
  String get trackerThisWeek => 'Pekan ini';

  @override
  String trackerTotalPrayedCount(Object count) {
    return 'Total tercatat: $count shalat';
  }

  @override
  String get gardenTitle => 'Tamanku';

  @override
  String get gardenHomeCardTitle => 'Taman shalat Anda 🌳';

  @override
  String get gardenEnterFull => 'Masuk ke taman penuh 🌿';

  @override
  String get gardenTooEarlySeed =>
      'Masih terlalu dini… benih sedang menunggu 🌱';

  @override
  String get gardenChooseMonth => 'Pilih bulan';

  @override
  String get gardenOf => 'Taman';

  @override
  String get gardenHijriSuffix => 'H';

  @override
  String gardenPerfectDaysCount(Object count) {
    return '$count hari sempurna';
  }

  @override
  String gardenBestStreakCount(Object count) {
    return 'Rentetan terbaik $count';
  }

  @override
  String get gardenBlessedForest => 'Hutan penuh berkah';

  @override
  String gardenWeekNumber(Object num) {
    return 'Pekan $num';
  }

  @override
  String get gardenMsgFlourishing => 'MasyaAllah! Taman yang subur 🌳🌳🌳';

  @override
  String get gardenMsgKeepGoing =>
      'Taman yang indah — teruskan hingga menjadi hutan 🌿';

  @override
  String get gardenMsgWaterToday =>
      'Setiap shalat menyirami pohon. Mulai hari ini 💧';

  @override
  String get gardenMsgWaitingFirst =>
      'Taman menanti… shalat pertamamu menanam pohon pertama 🌱';

  @override
  String plantStatusPrayedAt(Object time) {
    return 'Sudah shalat ✓ pukul $time';
  }

  @override
  String get plantStatusPrayed => 'Sudah shalat ✓';

  @override
  String get plantStatusPending => 'Waktunya telah masuk — belum dicatat 💧';

  @override
  String get plantStatusMissed => 'Belum dicatat — pohon membutuhkan air';

  @override
  String get plantStatusUpcoming => 'Waktunya belum masuk 🌱';

  @override
  String plantStreakFruit(Object prayer, Object streak) {
    return 'Pohon berbuah! $streak hari berturut-turut untuk $prayer 🍎';
  }

  @override
  String plantStreakWeekPlus(Object prayer, Object streak) {
    return '$streak hari berturut-turut untuk $prayer 🔥';
  }

  @override
  String plantStreakDayNum(Object prayer, Object streak) {
    return 'Hari ke-$streak rentetan untuk $prayer';
  }

  @override
  String get plantWaterConsistency =>
      'Setiap shalat menumbuhkan pohon — istikamah adalah airnya 💧';

  @override
  String get plantUndo => 'Batalkan';

  @override
  String get plantWaterAction => 'Saya sudah shalat — sirami pohon 💧';

  @override
  String get plantStageSeed => 'Benih';

  @override
  String get plantStageSprout => 'Tunas';

  @override
  String get plantStageSapling => 'Bibit';

  @override
  String get plantStageYoungTree => 'Pohon muda';

  @override
  String get plantStageTree => 'Pohon';

  @override
  String get plantStageFruitTree => 'Pohon berbuah';

  @override
  String get treeCherryBlossom => 'Sakura';

  @override
  String get treeDatePalm => 'Kurma';

  @override
  String get treeOrangeTree => 'Jeruk';

  @override
  String get treePomegranate => 'Delima';

  @override
  String get treeCypress => 'Cemara';

  @override
  String get weeklySummaryTitle => 'Ringkasan mingguan';

  @override
  String get weeklyShareAsImage => 'Bagikan sebagai gambar';

  @override
  String get weeklyNoPrayersLogged =>
      'Belum ada shalat tercatat pekan ini. Mulai dari taman di Beranda 🌱';

  @override
  String get weeklyShareYourTree => 'Bagikan pohon mingguanmu';

  @override
  String get weeklyNotificationHint =>
      'Setiap Jumat petang Anda menerima notifikasi berisi ringkasan mingguan.';

  @override
  String get weeklyImageError => 'Gagal membuat gambar, coba lagi';

  @override
  String get weeklyCardTitle => 'Ringkasan mingguanku';

  @override
  String get weeklyCardTreeSubtitle => 'Pohon shalatku pekan ini 🌳';

  @override
  String weeklyCardPercentLogged(Object pct) {
    return '$pct% shalatku tercatat';
  }

  @override
  String weeklyCardStrongest(Object prayer) {
    return 'Terkuat: $prayer';
  }

  @override
  String weeklyCardWeakest(Object prayer) {
    return 'Terlemah: $prayer';
  }

  @override
  String weeklyCardStreak(Object count) {
    return '🔥 Rentetan $count hari, lima waktu penuh';
  }

  @override
  String get weeklyCardAppBranding => 'Boshra — Azan, Zikir & Al-Qur\'an';

  @override
  String weeklySentencePrayed(Object max, Object total) {
    return 'Anda shalat $total dari $max';
  }

  @override
  String weeklySentenceStrongest(Object prayer) {
    return 'terkuat: $prayer';
  }

  @override
  String weeklySentenceWeakest(Object prayer) {
    return 'terlemah: $prayer';
  }

  @override
  String get amLabel => 'AM';

  @override
  String get pmLabel => 'PM';

  @override
  String get exactAlarmPermissionTitle => 'Alarm Tepat Waktu';

  @override
  String get exactAlarmPermissionDesc =>
      'Memastikan Azan berbunyi tepat pada detiknya bahkan saat perangkat diam atau layar terkunci';

  @override
  String get storagePermissionTitle => 'Penyimpanan Perangkat';

  @override
  String get storagePermissionDesc =>
      'Untuk menyimpan tilawah Al-Qur\'an yang diunduh secara lokal agar dapat diputar luring';

  @override
  String get notificationsPermissionFullDesc =>
      'Untuk menyampaikan pengingat Azan tepat waktu, pengingat pra-shalat, dan pengingat zikir harian';

  @override
  String get noCommercialTrackingDesc =>
      'Boshra 100% bebas iklan tanpa pelacak komersial, analitik profit, atau monetisasi data; disediakan murni sebagai sedekah jariyah.';

  @override
  String get quranRecitationsFeatureDesc =>
      'Tilawah merdu dari para qari ternama dengan Tafsir, pengulangan ayat, dan unduhan luring';

  @override
  String get islamicRadiosFeatureTitle => 'Radio Islami';

  @override
  String get islamicRadiosFeatureDesc =>
      'Siaran langsung 165+ stasiun radio Al-Qur\'an dan Islami tersedia 24/7';

  @override
  String get prayerTimesFeatureDesc =>
      'Jadwal shalat akurat dengan 9 suara muazin ternama, pengingat pra-shalat, dan spanduk yang mudah ditutup';

  @override
  String get smartTasbeehFeatureTitle => 'Tasbih Pintar';

  @override
  String get smartTasbeehFeatureDesc =>
      'Penghitung tasbih digital interaktif dengan getaran haptik, prasetel, dan riwayat catatan';

  @override
  String get visitWebsite => 'Kunjungi Situs Web Kami';

  @override
  String get visitWebsiteDesc => 'Jelajahi fitur, unduh tilawah, dan lainnya';

  @override
  String get viewMoreOnWebsite => 'Lihat selengkapnya di situs web kami';

  @override
  String get pressBackAgainToExit => 'Tekan kembali lagi untuk keluar';

  @override
  String get quickZakat => 'Zakat';

  @override
  String get quickMemorise => 'Hafalan';

  @override
  String get quickGratitude => 'Syukur';

  @override
  String get quickTheMoon => 'Bulan';

  @override
  String get discoverTitle => 'Jelajahi';

  @override
  String get prophetsCampaignsTitle => 'Peperangan Nabi ﷺ';

  @override
  String get todaysFunTitle => 'Tantangan Hari Ini';

  @override
  String get guessCompanionTitle => 'Tebak Sahabat';

  @override
  String get todaysQuestionReady => 'Pertanyaan hari ini';

  @override
  String missedQuestionsCount(String count) {
    return '$count terlewat';
  }

  @override
  String get doneCheck => 'Selesai ✓';

  @override
  String get nameOfTheDayTitle => 'Asma Hari Ini';

  @override
  String get fridayChestTitle => 'Peti Jumat';

  @override
  String get readyToOpen => 'Siap dibuka!';

  @override
  String get closedStatus => 'Tertutup';

  @override
  String get myQuranMarksTitle => 'Tanda Al-Qur\'anku';

  @override
  String get viewAll => 'Lihat semua';

  @override
  String get prayerModeIqamaTitle => 'Mode shalat & Iqamah';

  @override
  String get prayerModeIqamaSub =>
      'Senyap otomatis setelah Azan + pengingat X menit setelah Azan';

  @override
  String get vibrationLightAlertsTitle => 'Pengingat Getar & Cahaya';

  @override
  String get vibrationLightAlertsSub =>
      'Opsional — bagi yang memilih tidak bergantung pada suara';

  @override
  String get willAdhanRingTitle => 'Apakah Azan akan berbunyi?';

  @override
  String get willAdhanRingSub =>
      'Pemeriksaan hijau/merah untuk semua hal yang bisa membisukan Azan, dengan perbaikan satu ketukan';

  @override
  String get smartTasbihTitle => 'Tasbih Pintar';

  @override
  String get smartTasbihSub =>
      'Butir tasbih realistis dengan haptik • zikir bakda shalat • target harian & statistik';

  @override
  String get zakatCalcTitle => 'Kalkulator Zakat';

  @override
  String get zakatCalcSub =>
      'Dengan harga emas & perak langsung sesuai mata uang Anda + pengingat tahunan';

  @override
  String get prayerTrackerTitle => 'Pelacak Shalat';

  @override
  String get prayerTrackerSub => 'Catat shalat Anda dan tumbuhkan pohon Anda';

  @override
  String get myGardenTitle => 'Tamanku';

  @override
  String get myGardenSub =>
      'Taman Hijriah bulanan — satu pohon untuk setiap shalat, setiap hari';

  @override
  String get weeklySummarySub =>
      'Shalat Anda pekan ini + pohon untuk dibagikan';

  @override
  String get shukranLillahTitle => 'Syukran Lillah';

  @override
  String get shukranLillahSub =>
      'Pertanyaan tiap malam: nikmat apa yang Anda rasakan hari ini?';

  @override
  String get letterToMyselfTitle => 'Surat untuk Diriku';

  @override
  String get letterToMyselfSub =>
      'Tersegel hingga tanggal Hijriah pilihan Anda';

  @override
  String get hijriDayStoryTitle => 'Kisah Hari Hijriah';

  @override
  String get hijriDayStorySub =>
      'Peristiwa sejarah atau faedah untuk setiap hari';

  @override
  String get campaignsBetaTitle => 'Peperangan Nabi ﷺ';

  @override
  String get campaignsBetaSub => 'Adegan peta animasi — dimulai dari Badar';

  @override
  String get hijrahRoadBetaTitle => 'Di Jalan Hijrah (beta)';

  @override
  String get hijrahRoadBetaSub =>
      'Simulasi imajinatif: berjalan menuju Gua Tsur';

  @override
  String get theMoonTitle => 'Bulan';

  @override
  String get theMoonSub => 'Fase bulan dan malam rukyatul hilal';

  @override
  String get qiblaShadowTitle => 'Bayangan Kiblat';

  @override
  String get qiblaShadowSub => 'Hari saat Matahari tepat di atas Ka\'bah';

  @override
  String get ongoingCharityTitle => 'Sedekah Jariyah';

  @override
  String get ongoingCharitySub => 'Bagikan aplikasi dengan kode undangan Anda';

  @override
  String get seasonThemeTitle => 'Tema Bulan Ini';

  @override
  String get seasonThemeSub =>
      'Selama Rajab: langit beranda bercahaya bulan, kartu Rajab → Ramadan, dan warna lebih tenang.';

  @override
  String get openRajabJourney => 'Buka perjalanan Rajab';

  @override
  String get replayRajabIntro => 'Putar ulang adegan “hilal Rajab”';

  @override
  String get livingThemeTitle => 'Tema Langit Hidup';

  @override
  String get livingThemeSub =>
      'Fajar, terbit, tengah hari, senja… matahari dan bulan di posisi nyata kota Anda.';

  @override
  String get azkarSearchHint => 'Cari zikir (misal: Safar, Hujan)...';

  @override
  String get azkarNoResults => 'Tidak ada hasil ditemukan';

  @override
  String get azkarEmptyCategory => 'Tidak ada zikir untuk kategori ini.';

  @override
  String get storageAppData => 'Data Aplikasi';

  @override
  String get storageBoshraLimit => 'Batas Penyimpanan Boshra';

  @override
  String get radioLiveBadge => 'Langsung';

  @override
  String get tafsirUnavailableNow =>
      'Maaf, Tafsir sedang tidak tersedia saat ini.';

  @override
  String get privacyStatusActive => 'Aktif';

  @override
  String get privacyStatusOff => 'Mati';

  @override
  String get privacyHeroTitle => 'Privasi Anda Adalah Amanah Suci Kami';

  @override
  String get privacyHeroBody =>
      'Boshra 100% gratis karena Allah, dirancang tanpa iklan, tanpa pelacakan, dan tanpa pengumpulan data pribadi. Semua tetap di perangkat Anda, kecuali Pos Boshra opsional jika Anda mengaktifkannya.';

  @override
  String get privacyBadgeNoAccount => 'Tanpa Akun';

  @override
  String get privacyBadgeLocalDefault => 'Lokal Secara Default';

  @override
  String get privacyBadgeZeroAds => 'Bebas Iklan';

  @override
  String get termsOfficialDoc => 'Ketentuan Penggunaan Resmi';

  @override
  String get termsUpdatedDec2026 => 'Boshra • Diperbarui: Desember 2026';

  @override
  String get termsKeyPrinciples => 'Ringkasan Prinsip Utama:';

  @override
  String get termsPillFree => '100% Wakaf Gratis';

  @override
  String get termsPillNoAds => 'Tanpa Iklan Selamanya';

  @override
  String get termsPillPrivacy => 'Privasi Penuh';

  @override
  String get termsPillVerified => 'Konten Terverifikasi';

  @override
  String get termsPillPost => 'Pos Boshra Opsional';

  @override
  String get termsPillVoice => 'Pencarian Suara Opsional';

  @override
  String get termsPostRulesSub => 'Panduan Penggunaan & Konten Aman';

  @override
  String get termsPostAutoModeration =>
      'Surat disaring otomatis untuk memblokir kata kasar, info pribadi, tautan, dan nama. Penerima dapat melaporkan surat apa pun untuk segera dihapus; pelanggar berulang akan diblokir.';

  @override
  String get tafsirCachedOffline => 'Tersimpan luring';

  @override
  String get tafsirTypeExegesis => 'Tafsir';

  @override
  String get tafsirTypeTranslation => 'Terjemahan Makna';

  @override
  String tafsirSourceLabel(String source) {
    return 'Sumber: $source';
  }

  @override
  String get tafsirLoadError =>
      'Gagal memuat Tafsir. Periksa koneksi internet Anda lalu coba lagi.';

  @override
  String get tafsirRetry => 'Coba Lagi';

  @override
  String get qiblaUnsupportedTitle => 'Sensor Kompas Tidak Tersedia';

  @override
  String get qiblaUnsupportedDesc =>
      'Perangkat Anda tidak memiliki sensor magnetometer. Anda tetap dapat menghadap Kiblat menggunakan sudut arah dari Utara Sejati di bawah ini.';

  @override
  String qiblaBearingFromNorth(String degrees) {
    return '$degrees° dari Utara Sejati';
  }

  @override
  String get qiblaUsingCachedLocation =>
      'Menggunakan lokasi terakhir tersimpan';

  @override
  String get radioSleepTitle => 'Pengatur waktu tidur';

  @override
  String get radioSleepSubtitle =>
      'Radio berhenti otomatis setelah waktu yang Anda pilih';

  @override
  String get radioSleepFade => 'Pudar bertahap';

  @override
  String get radioSleepFadeSub => 'Volume mengecil perlahan sebelum berhenti';

  @override
  String get radioSleepCancel => 'Batalkan pengatur waktu';

  @override
  String get radioSleepAdd15 => '+15 mnt';

  @override
  String radioSleepLeft(String time) {
    return 'Berhenti dalam $time';
  }

  @override
  String radioSleepMinutes(String count) {
    return '$count mnt';
  }

  @override
  String get radioSleepOneHour => '1 jam';

  @override
  String get radioSleepTwoHours => '2 jam';

  @override
  String radioSleepHours(String count) {
    return '$count jam';
  }

  @override
  String get radioAdhanPause => 'Jeda radio saat Azan';

  @override
  String get radioAdhanPauseSub =>
      'Dijeda sementara dan dilanjutkan setelah Azan';

  @override
  String get radioAdhanPaused => 'Dijeda untuk Azan';

  @override
  String get radioLiveStream => 'Siaran langsung';

  @override
  String get radioStationsTitle => 'Stasiun';

  @override
  String get radioSearchHint => 'Cari qari atau stasiun…';

  @override
  String get radioFilterAll => 'Semua';

  @override
  String get radioFilterFavorites => 'Favorit';

  @override
  String get radioFilterRecent => 'Terbaru';

  @override
  String get radioNoResults => 'Tidak ada hasil';

  @override
  String get radioNoFavorites => 'Ketuk ♥ untuk menambahkan stasiun ke favorit';

  @override
  String get radioNoRecent => 'Anda belum mendengarkan stasiun mana pun';

  @override
  String get radioAddFavorite => 'Tambahkan ke favorit';

  @override
  String get radioRemoveFavorite => 'Hapus dari favorit';

  @override
  String get radioRiwayaLabel => 'Riwayat Qira\'at';

  @override
  String get radioReconnecting => 'Menyambungkan kembali…';

  @override
  String get radioPlaybackFailed => 'Gagal memutar stasiun ini saat ini';

  @override
  String get radioContinueListening => 'Lanjutkan mendengarkan';

  @override
  String get radioTapToPlay => 'Ketuk untuk memutar';

  @override
  String get radioKindQuran => 'Al-Qur\'an';

  @override
  String get radioKindTafsir => 'Tafsir';

  @override
  String get radioKindLectures => 'Sirah & kajian';

  @override
  String get radioKindHadith => 'Hadis & fikih';

  @override
  String get radioKindDhikr => 'Zikir & rukyah';

  @override
  String get radioKindTranslation => 'Terjemahan';

  @override
  String get radioKindNasheed => 'Nasyid';

  @override
  String get radioRiwayaWarsh => 'Warsy';

  @override
  String get radioRiwayaQalun => 'Qalun';

  @override
  String get radioRiwayaDuri => 'Ad-Duri';

  @override
  String get radioRiwayaSusi => 'As-Susi';

  @override
  String get radioRiwayaShuba => 'Syu\'bah';

  @override
  String get radioRiwayaBazzi => 'Al-Bazzi';

  @override
  String get radioRiwayaQunbul => 'Qunbul';

  @override
  String get homeRamadanLetterChip => '✉️ Surat Ramadan';

  @override
  String get homeAtYourAgeChip => '🎂 Di usiamu';

  @override
  String get homeDuaJarChip => '🫙 Toples doa';

  @override
  String get homeDailyBlessingsChip => '🌴 Nikmat harian';

  @override
  String get khatmaAcceptedTitle => 'Semoga Allah menerima khatammu 🎉';

  @override
  String get khatmaStartTitle => 'Mulai khatam Al-Qur\'an';

  @override
  String get khatmaStartSub =>
      'Wirid harian sesuai waktumu — kami lacak progresnya.';

  @override
  String get khatmaTodayWirdTitle => 'Wirid Al-Qur\'an hari ini';

  @override
  String khatmaStartsOn(String date) {
    return 'Mulai $date';
  }

  @override
  String get khatmaTodayDone => 'Wirid hari ini selesai ✓';

  @override
  String khatmaPagesLeft(String count) {
    return 'Sisa $count halaman';
  }

  @override
  String get khatmaContinueBtn => 'Baca';

  @override
  String marksViewAllCount(String count) {
    return 'Lihat semua tanda ($count)';
  }

  @override
  String get marksEmptyTitle => 'Simpan ayat favoritmu';

  @override
  String get marksEmptyDesc =>
      'Ketuk ayat mana saja saat membaca untuk menambah penanda, sorotan, atau catatan agar mudah diakses di sini.';

  @override
  String get ayahLabel => 'Ayat';

  @override
  String get unknownLabel => 'Tidak diketahui';

  @override
  String get termsQuestionsPrompt => 'Ada pertanyaan tentang ketentuan ini?';

  @override
  String get emailAction => 'Email';

  @override
  String get sadaqaTitle => 'Sedekah jariyah';

  @override
  String get sadaqaNarratedMuslim => 'HR. Muslim';

  @override
  String get sadaqaYourInviteCode => 'Kode undangan Anda';

  @override
  String get sadaqaCodeCopied => 'Kode disalin';

  @override
  String get sadaqaShareApp => 'Bagikan aplikasi';

  @override
  String get sadaqaShareWhatsApp => 'Bagikan lewat WhatsApp';

  @override
  String get sadaqaFirstSharePrompt => 'Buat bagikan pertamamu 🌱';

  @override
  String sadaqaSharedCount(String count) {
    return 'Anda membagikan $count kali — semoga Allah menerimanya';
  }

  @override
  String get sadaqaFriendCodePrompt => 'Punya kode undangan dari teman?';

  @override
  String get sadaqaInvalidCode => 'Kode tidak valid (contoh: BSH-AB3K9)';

  @override
  String get sadaqaOwnCodeError => 'Itu adalah kode Anda sendiri';

  @override
  String sadaqaRecordedInvite(String code) {
    return 'Undangan $code tercatat — semoga Allah membalas kebaikan mereka';
  }

  @override
  String get gratitudeTitle => 'Syukran lillah';

  @override
  String get gratitudePrompt => 'Nikmat apa yang Anda sadari hari ini? 🤍';

  @override
  String get gratitudeHint => 'misal: secangkir teh hangat, telepon dari ibu…';

  @override
  String get gratitudeSavedLabel => 'Tersimpan ✓ — Alhamdulillah';

  @override
  String get gratitudeNightlyTitle => 'Pertanyaan setiap malam';

  @override
  String get gratitudeNightlySub =>
      'Notifikasi tenang satu jam setelah Isya (dilewati jika Anda sudah menulis hari ini)';

  @override
  String gratitudeMonthCardTitle(String month, String year) {
    return 'Kartu syukur — $month $year H';
  }

  @override
  String get gratitudeMonthEmpty =>
      'Belum ada nikmat ditulis bulan ini. Baris pertama malam ini memulai kartunya 🌱';

  @override
  String gratitudeMonthCount(String count) {
    return '$count nikmat bulan ini — di akhir bulan kartu Anda siap dibagikan.';
  }

  @override
  String get gratitudeShareCard => 'Bagikan kartu bulan ini';

  @override
  String get gratitudeHistoryTitle => 'Nikmat-nikmat Anda';

  @override
  String get gratitudeDeviceOnlyNote =>
      'Semua yang Anda tulis hanya tersimpan di perangkat Anda.';

  @override
  String get gratitudeImageError => 'Gagal membuat gambar';

  @override
  String gratitudeCardHeader(String month, String year) {
    return 'Nikmat $month $year H';
  }

  @override
  String get gratitudeCardSubtitle => 'Alhamdulillah atas segala nikmat-Nya 🤍';

  @override
  String gratitudeCardMore(String count) {
    return 'dan $count lainnya…';
  }

  @override
  String get gratitudeCardFooter => 'Aplikasi Boshra';

  @override
  String get treasureTitle => 'Peti Harta Karun';

  @override
  String treasureMyCollection(String opened, String total) {
    return '🗂️ Koleksiku ($opened/$total)';
  }

  @override
  String get treasureReadyTitle => 'Peti Jumatmu sudah siap!';

  @override
  String get treasureClosedTitle => 'Peti masih tertutup';

  @override
  String get treasureReadySub =>
      'Kejutan di dalamnya: doa langka, fakta, atau kisah singkat';

  @override
  String treasureNextInDays(String days) {
    return 'Peti berikutnya dalam $days hari';
  }

  @override
  String get treasureOpenBtn => 'Buka peti';

  @override
  String get treasureLocked => 'Terkunci';

  @override
  String get treasureKindDua => '🤲 Doa';

  @override
  String get treasureKindFact => '💡 Fakta';

  @override
  String get treasureKindStory => '📖 Kisah';

  @override
  String get treasureRarityRare => 'Langka ⭐⭐⭐';

  @override
  String get treasureRaritySpecial => 'Istimewa ⭐⭐';

  @override
  String get treasureRarityCommon => 'Umum ⭐';

  @override
  String get treasureNewBanner => '🎉 Harta karun baru!';

  @override
  String get namesOfAllahTitle => 'Asmaul Husna';

  @override
  String get namesTestYourself => 'Uji dirimu';

  @override
  String namesMemorizedProgress(String done, String total) {
    return 'Terhafal $done dari $total';
  }

  @override
  String get namesFilterMemorized => 'Terhafal';

  @override
  String get namesFilterRemaining => 'Tersisa';

  @override
  String get namesMemorizedCheck => 'Terhafal ✓';

  @override
  String get namesMarkMemorized => 'Saya sudah hafal';

  @override
  String get namesLearnMore => 'Pelajari lebih lanjut';

  @override
  String namesPracticeScore(String score, String total) {
    return 'Skor Anda: $score / $total';
  }

  @override
  String get namesPracticeQuestion => 'Asma Allah manakah yang berarti:';

  @override
  String get copiedToClipboard => 'Disalin';

  @override
  String get copy => 'Salin';

  @override
  String get save => 'Simpan';

  @override
  String get back => 'Kembali';

  @override
  String get adhanChooseMuadhin => 'Pilih Muazin';

  @override
  String get adhanMuadhinDesc =>
      'Muazin terpilih akan berkumandang saat waktu shalat tiba.';

  @override
  String get defaultLabel => 'Default';

  @override
  String get placeSearchHint => 'Cari kota, kelurahan, atau alamat…';

  @override
  String get placeLocateFailed =>
      'Gagal menemukan tempat tersebut, coba yang lain';

  @override
  String placeNoResults(String query) {
    return 'Tidak ada hasil untuk \"$query\"';
  }

  @override
  String get mapCurrentLocFailed => 'Gagal mendapatkan lokasi Anda saat ini';

  @override
  String get mapPrayerLocationLabel => 'Lokasi jadwal shalat';

  @override
  String get mapFindingName => 'Mencari nama tempat…';

  @override
  String get mapPointOnMap => 'Titik di peta';

  @override
  String get mapConfirmLocation => 'Konfirmasi lokasi ini';

  @override
  String get locHelpServiceOff => 'Layanan lokasi (GPS) mati';

  @override
  String get locHelpPermissionDenied => 'Izin lokasi belum diberikan';

  @override
  String get locHelpMockLocation => 'Ponsel menggunakan lokasi palsu';

  @override
  String get locHelpTzMismatch =>
      'Lokasi bertentangan dengan zona waktu perangkat';

  @override
  String get locHelpInaccurate => 'Ponsel gagal mendapatkan titik akurat';

  @override
  String get locHelpIntro =>
      'Coba langkah berikut secara berurutan (mengatasi ~95% kasus):';

  @override
  String get locHelpStepCommon =>
      'Pastikan Lokasi AKTIF dari pengaturan cepat.';

  @override
  String get locHelpStepGoogleAccuracy =>
      'Pengaturan → Lokasi → aktifkan Akurasi Lokasi Google.';

  @override
  String get locHelpStepAppPerm =>
      'Pengaturan → Aplikasi → Boshra → Izin → Lokasi: Saat digunakan + Lokasi tepat.';

  @override
  String get locHelpStepBattery =>
      'Pengaturan → Baterai → Boshra → izinkan aktivitas latar belakang tanpa batasan.';

  @override
  String get locHelpStepSamsungAccuracy =>
      'Pengaturan → Lokasi → Layanan lokasi → Tingkatkan akurasi: aktifkan pemindaian Wi-Fi dan Bluetooth.';

  @override
  String get locHelpStepPowerSaving =>
      'Matikan Penghemat Daya sementara, lalu ketuk Coba Lagi dan tunggu ~20 detik dekat jendela.';

  @override
  String get locHelpStepMockOff =>
      'Jika aplikasi Lokasi Palsu aktif di Opsi Pengembang, matikan.';

  @override
  String get locHelpStepHuawei =>
      'Aktifkan: Pengaturan → Lokasi → Lanjutan → Tingkatkan akurasi lokasi.';

  @override
  String get locHelpOpenAccuracy => 'Buka pengaturan akurasi lokasi';

  @override
  String get locHelpOpenAppSettings => 'Pengaturan aplikasi (izin)';

  @override
  String get locHelpChooseCity => 'Pilih kota manual (100% andal)';

  @override
  String get ayahSajdaNote =>
      'Ayat ini adalah ayat sajdah (disunahkan sujud tilawah).';

  @override
  String get ayahPlayFromHere => 'Putar dari sini (ikuti bacaan)';

  @override
  String get ayahMarkHighlightNote => 'Penanda · sorotan · catatan';

  @override
  String get surahInfoFetchFailed =>
      'Maaf, gagal mengambil informasi untuk surah ini.';

  @override
  String get surahInfoServerError =>
      'Terjadi kesalahan saat menghubungi server.';

  @override
  String get storageOf3Gb => 'dari 3 GB';

  @override
  String get prayerLocUpdatedPrecisely => 'Lokasi diperbarui dengan akurat ✓';

  @override
  String get prayerLocManual => 'Dipilih secara manual';

  @override
  String get prayerLocDefault => 'Lokasi default (tidak akurat)';

  @override
  String get prayerLocNetwork =>
      'Perkiraan (jaringan) — mohon konfirmasi kota Anda';

  @override
  String get prayerLocCached => 'Lokasi terakhir tersimpan';

  @override
  String get prayerLocAutoGps => 'Otomatis (GPS)';

  @override
  String get prayerAlertTypeTitle => 'Jenis pengingat per shalat';

  @override
  String get prayerAlertTypeSub =>
      'Azan penuh / pengingat singkat / senyap — dengan pratinjau langsung';

  @override
  String get openAction => 'Buka';

  @override
  String get checkNowAction => 'Periksa sekarang';

  @override
  String get willAdhanWorkSub =>
      'Periksa izin, baterai, lokasi, dan jadwal terakhir';

  @override
  String get chooseYourCityAction => 'Pilih kota Anda';

  @override
  String get updateMyLocationAction => 'Perbarui lokasiku';

  @override
  String get showOnMapAction => 'Tampilkan di peta';

  @override
  String get changeCityAction => 'Ganti kota';

  @override
  String get wrongLocationAction => 'Lokasi salah?';

  @override
  String get fridayRemindersTitle => 'Pengingat Jumat';

  @override
  String get fridayRemindersSub =>
      '5 pengingat: shalawat kepada Nabi ﷺ dan Surah Al-Kahfi (Kamis malam → Asar)';

  @override
  String get fridayRemindersTimes =>
      'Kamis bakda Isya · sebelum Subuh · terbit · bakda Zuhur · bakda Asar';

  @override
  String get aboutTitle => 'Tentang Boshra';

  @override
  String get aboutTagline =>
      'Pendamping Islami Harianmu • 100% Gratis & Bebas Iklan';

  @override
  String get aboutMissionTitle => 'Misi Kami';

  @override
  String get aboutMissionBody =>
      'Boshra dirancang untuk menjadi ruang spiritual yang tenang; memadukan jadwal shalat dan Azan yang akurat, membaca serta merenungi Al-Qur\'an, pelacakan kebiasaan shalat melalui taman shalat dan burung Boshra, beserta wawasan Islami lewat kuis Sahabat dan 99 Asmaul Husna — semuanya dalam lingkungan bebas iklan dan bebas gangguan.';

  @override
  String get aboutCoreFeatures => 'Fitur Utama';

  @override
  String get aboutFeatQuranTitle => 'Al-Qur\'an Al-Karim & Tafsir';

  @override
  String get aboutFeatQuranSub =>
      'Rasm Utsmani, Tafsir ringkas, indeks Surah, dan rencana Khatam pribadi.';

  @override
  String get aboutFeatAudioTitle => 'Audio Al-Qur\'an & Unduhan Luring';

  @override
  String get aboutFeatAudioSub =>
      'Tilawah merdu dari para qari ternama dengan unduhan surah lengkap untuk luring.';

  @override
  String get aboutFeatPrayerTitle => 'Jadwal Shalat Akurat & Azan';

  @override
  String get aboutFeatPrayerSub =>
      'Perhitungan presisi, 9 suara muazin ikonik, spanduk Azan yang mudah ditutup, dan pengingat pra-shalat.';

  @override
  String get aboutFeatBirdTitle => 'Burung Pendamping Boshra';

  @override
  String get aboutFeatBirdSub =>
      'Pendamping interaktif yang menemani shalatmu, berkunjung ke masjid, dan membawa hadiah nabawi.';

  @override
  String get aboutFeatGardenTitle => 'Taman Shalat & Rentetan';

  @override
  String get aboutFeatGardenSub =>
      'Taman spiritual yang bertumbuh dengan pohon per shalat, semakin subur bersama rentetan harianmu.';

  @override
  String get aboutFeatQuizTitle => 'Kuis Sahabat (365 Hari)';

  @override
  String get aboutFeatQuizSub =>
      'Pertanyaan harian dari Sirah dengan tingkat kesulitan, poin, dan medali kehormatan.';

  @override
  String get aboutFeatNamesTitle => '99 Asmaul Husna';

  @override
  String get aboutFeatNamesSub =>
      'Jelajahi makna, penjelasan, dan renungan spiritual dari 99 Nama Allah yang Indah.';

  @override
  String get aboutFeatChestTitle => 'Peti Jumat & Harta Mingguan';

  @override
  String get aboutFeatChestSub =>
      'Hadiah mingguan hari Jumat, sunnah nabawi, dan pengingat spiritual untuk hari Jumat.';

  @override
  String get aboutFeatTasbihTitle => 'Tasbih Pintar & Zikir';

  @override
  String get aboutFeatTasbihSub =>
      'Zikir pagi/petang, Hisnul Muslim, dengan tasbih digital bergetar haptik.';

  @override
  String get aboutFeatQiblaTitle => 'Kompas Kiblat Presisi';

  @override
  String get aboutFeatQiblaSub =>
      'Kompas waktu nyata yang menunjuk akurat ke arah Ka\'bah yang Mulia.';

  @override
  String get aboutFeatRadioTitle => '165+ Radio Islami Langsung';

  @override
  String get aboutFeatRadioSub =>
      'Siaran 24/7 untuk stasiun Al-Qur\'an internasional, Tafsir, dan kajian Islami.';

  @override
  String get aboutFeatBattlesTitle => 'Simulator Peperangan Interaktif';

  @override
  String get aboutFeatBattlesSub =>
      'Kanvas animasi interaktif dan rangkuman strategis sejarah peperangan awal Islam.';

  @override
  String get aboutFeatThemeTitle => 'Tema Langit Hidup';

  @override
  String get aboutFeatThemeSub =>
      'Estetika dinamis yang menyatu dengan fase matahari dan suasana langit secara nyata.';

  @override
  String get aboutConnectSection => 'Terhubung & Dukungan';

  @override
  String get aboutRateTitle => 'Beri Rating Boshra di Google Play';

  @override
  String get aboutRateSub =>
      'Ulasan bintang 5 Anda membantu lebih banyak Muslim menemukan Boshra';

  @override
  String get aboutShareTitle => 'Bagikan Boshra kepada Orang Tercinta';

  @override
  String get aboutShareSub =>
      'Berbagi pahala dengan menyebarkan aplikasi kepada keluarga dan teman';

  @override
  String get aboutShareMessage =>
      'Boshra: Pendamping Islami harianmu dengan Al-Qur\'an, Azan, Zikir, dan pelacak ibadah — 100% gratis dan bebas iklan:\nhttps://play.google.com/store/apps/details?id=com.app.boshra';

  @override
  String get aboutWhatsappTitle => 'Dukungan WhatsApp';

  @override
  String get aboutWhatsappSub =>
      'Usulkan fitur baru atau kirim masukan secara langsung';

  @override
  String get aboutEmailTitle => 'Email Pengembang';

  @override
  String get aboutLicensesTitle => 'Lisensi Sumber Terbuka';

  @override
  String get aboutLicensesSub =>
      'Pustaka sumber terbuka pihak ketiga yang memungkinkan hadirnya Boshra';

  @override
  String get aboutLegalese =>
      'Boshra adalah wakaf gratis karena Allah • Dipersembahkan untuk Umat';

  @override
  String get aboutDevelopedBy => 'Dikembangkan Oleh';

  @override
  String get aboutDeveloperName => 'Eng. Mahmoud Ashraf';

  @override
  String get aboutDedicationBadge => 'Sedekah Jariyah • Mengenang Almarhumah';

  @override
  String get aboutDedicationPerson =>
      'Mohon doakan rahmat dan ampunan untuk almarhumah:\nBoshra Mohamed';

  @override
  String get aboutDedicationDua =>
      '“Semoga Allah melimpahkan rahmat dan ampunan-Nya yang luas kepada beliau, menerangi peristirahatannya, dan memasukkannya ke Surga Tertinggi (Al-Firdaus) tanpa hisab.”';

  @override
  String get aboutClosingDua =>
      '“Ya Allah, jadikanlah amal ini ikhlas semata-mata mengharap Wajah-Mu yang Mulia, serta sedekah jariyah bagi diriku, kedua orang tuaku, dan setiap orang yang turut mengembangkan serta menyebarkannya.”';

  @override
  String aboutVersionLine(String build, String version) {
    return 'Versi $version (Build $build)';
  }

  @override
  String get aboutFooterLove => 'Dibuat dengan penuh pengabdian untuk Umat 🤍';

  @override
  String get privacyPermsSectionTitle => 'Izin & Alasan Diperlukan';

  @override
  String get privacyPermsSectionSub =>
      'Kami hanya meminta izin yang penting untuk fitur ibadah yang akurat:';

  @override
  String get privacyPermLocationTitle => 'Akses Lokasi (Opsional)';

  @override
  String get privacyPermLocationReason =>
      'Opsional — digunakan untuk menghitung jadwal shalat yang akurat, arah Kiblat (secara lokal), dan masjid terdekat. Saat daring, koordinat hanya dikirim ke layanan eksternal yang diperlukan (AlAdhan, Open-Meteo, serta Google Maps/Places atau OpenStreetMap hanya saat membuka peta atau masjid terdekat). Anda dapat menolak izin dan memilih kota secara manual.';

  @override
  String get privacyPermLocationStatus => 'Opsional • Kota Manual Didukung';

  @override
  String get privacyPermNotifTitle => 'Izin Notifikasi';

  @override
  String get privacyPermNotifReason =>
      'Untuk mengumandangkan Azan saat waktu shalat, pengingat pra-shalat, zikir pagi/petang harian, dan pemberitahuan saat surat dari Pos Boshra tiba (jika diaktifkan).';

  @override
  String get privacyPermNotifStatus => 'Pengingat Azan';

  @override
  String get privacyPermAlarmTitle => 'Izin Alarm Tepat Waktu';

  @override
  String get privacyPermAlarmReason =>
      'Diperlukan di Android untuk memicu Azan tepat pada detiknya, bahkan saat perangkat sedang tidur.';

  @override
  String get privacyPermAlarmStatus => 'Waktu Tepat';

  @override
  String get privacyPermStorageTitle => 'Akses Penyimpanan';

  @override
  String get privacyPermStorageReason =>
      'Untuk menyimpan tilawah Al-Qur\'an yang diunduh agar dapat didengarkan secara luring tanpa internet.';

  @override
  String get privacyPermStorageStatus => 'Audio Luring';

  @override
  String get privacyPermMicTitle => 'Mikrofon & Pencarian Suara';

  @override
  String get privacyPermMicReason =>
      'Digunakan secara opsional hanya saat Anda mengetuk pencarian suara untuk mencari ayat Al-Qur\'an. Suara Anda tidak pernah direkam, disimpan, atau dikirim ke server kami.';

  @override
  String get privacyPermMicStatus => 'Opsional • Hanya Pencarian';

  @override
  String get privacyPermBatteryTitle => 'Pengecualian Penghemat Baterai';

  @override
  String get privacyPermBatteryReason =>
      'Mencegah manajemen daya Android menghentikan atau menunda alarm Azan di latar belakang.';

  @override
  String get privacyPermBatteryStatus => 'Tetap Aktif di Latar Belakang';

  @override
  String get privacyGuaranteesTitle => 'Jaminan Data & Privasi';

  @override
  String get privacyGuaranteesSub =>
      'Prinsip yang tidak pernah kami kompromikan:';

  @override
  String get privacyGuarLocalTitle => 'Data Anda Tetap di Perangkat Anda';

  @override
  String get privacyGuarLocalDesc =>
      'Catatan shalat, progres taman, poin kuis sahabat, rencana khatam, dan hitungan tasbih Anda tersimpan sepenuhnya di perangkat lokal. Satu-satunya pengecualian adalah Pos Boshra opsional, seperti dijelaskan di bawah.';

  @override
  String get privacyGuarNoAdsTitle => '100% Non-Komersial & Bebas Iklan';

  @override
  String get privacyGuarNoAdsDesc =>
      'Tanpa jaringan iklan, tanpa SDK pelacak komersial, dan nol monetisasi. Wakaf murni karena Allah.';

  @override
  String get privacyGuarRadioTitle => 'Siaran Publik & Resmi';

  @override
  String get privacyGuarRadioDesc =>
      'Radio Islami langsung dan audio Al-Qur\'an dialirkan langsung dari sumber siaran Islami publik yang tepercaya.';

  @override
  String get privacyGuarExternalTitle => 'Layanan Eksternal & GPS vs. IP';

  @override
  String get privacyGuarExternalDesc =>
      'Boshra tidak menjalankan server yang menyimpan lokasi Anda. Saat diperlukan, koordinat dikirim langsung ke AlAdhan (jadwal shalat), Open-Meteo (cuaca & zona waktu), dan Google Maps/Places atau OpenStreetMap (hanya saat membuka peta atau masjid terdekat). Jika GPS ditolak, perkiraan kota dapat menggunakan IP saja. Harga logam zakat & kurs mata uang diambil dari API publik hanya saat dibuka.';

  @override
  String get privacyZeroServerTitle =>
      'Tanpa Kontak Server Sebelum Persetujuan';

  @override
  String get privacyZeroServerDesc =>
      'Firebase, masuk anonim, dan token notifikasi push tidak pernah diinisialisasi atau dikirim kecuali Anda secara eksplisit mengaktifkan Pos Boshra.';

  @override
  String get privacyManageTitle => 'Kelola Izin';

  @override
  String get privacyOpenAppPermsTitle => 'Buka Pengaturan Izin Aplikasi';

  @override
  String get privacyOpenAppPermsSub =>
      'Ubah izin lokasi, mikrofon, penyimpanan, dan notifikasi di pengaturan sistem';

  @override
  String get privacySystemNotifTitle => 'Pengaturan Notifikasi Sistem';

  @override
  String get privacySystemNotifSub =>
      'Atur saluran notifikasi, suara Azan, dan spanduk layar kunci';

  @override
  String get privacyReadTermsTitle => 'Baca Syarat & Ketentuan Lengkap';

  @override
  String get privacyReadTermsSub =>
      'Panduan penggunaan resmi dan ketentuan konten keagamaan';

  @override
  String get privacyFooterNote =>
      'Kami menjaga privasi dan keamanan Anda sebagaimana kami menjaga milik kami sendiri. Semoga Allah menerima amal kebaikan kita bersama.';

  @override
  String get tasbihTitle => 'Tasbih pintar';

  @override
  String tasbihGoalReached(String goal) {
    return 'MasyaAllah! Target harian $goal tercapai 🎯';
  }

  @override
  String get tasbihNewBadge => 'Lencana baru';

  @override
  String get tasbihYourGift => 'Hadiah Anda';

  @override
  String get tasbihMayAllahAccept => 'Semoga Allah menerimanya 🤍';

  @override
  String get tasbihSeqComplete =>
      'Rangkaian selesai — semoga Allah menerimanya.\nUntuk menggenapkan 100: “La ilaha illallah wahdahu la syarika lah, lahul-mulku wa lahul-hamdu wa huwa \'ala kulli syai\'in qadir”';

  @override
  String get tasbihNextLabel => 'Berikutnya';

  @override
  String get tasbihRestartTitle => 'Ulangi hitungan dari nol?';

  @override
  String get tasbihRestartBody =>
      'Total keseluruhan Anda tetap tersimpan di statistik.';

  @override
  String get tasbihRestartAction => 'Ulangi';

  @override
  String get tasbihSeqFixedToast =>
      'Ukuran putaran tetap selama rangkaian bakda shalat';

  @override
  String get tasbihEyesFreeToast => 'Mode tanpa melihat — ketuk di mana saja';

  @override
  String get tasbihEyesFreeTip => 'Mode tanpa melihat';

  @override
  String get tasbihStatsTip => 'Statistik';

  @override
  String get tasbihSugFriday => 'Hari Jumat — perbanyak shalawat kepada Nabi ﷺ';

  @override
  String get tasbihSugMorning => 'Zikir pagi: Subhanallah wa bihamdih ×100';

  @override
  String get tasbihSugEvening => 'Zikir petang: Subhanallah wa bihamdih ×100';

  @override
  String get tasbihSugNight => 'Tutup harimu dengan istigfar';

  @override
  String get tasbihSugTahlil => 'Zikir terbaik: La ilaha illallah';

  @override
  String get tasbihEndSetTip => 'Akhiri rangkaian';

  @override
  String tasbihGoalRaised(String goal) {
    return 'Target harian dinaikkan menjadi $goal 💪';
  }

  @override
  String tasbihRoundsDoneCount(String count) {
    return '$count putaran selesai';
  }

  @override
  String get tasbihUndoTip => 'Urungkan satu butir';

  @override
  String tasbihRoundPill(String count) {
    return 'Putaran: $count';
  }

  @override
  String get tasbihOpenCount => 'Hitungan bebas';

  @override
  String get tasbihResetTip => 'Ulangi';

  @override
  String get tasbihGestureHint =>
      'Ketuk di mana saja · atau usap ke atas seperti menarik butir tasbih';

  @override
  String get tasbihExitTip => 'Keluar';

  @override
  String get tasbihTodayWord => 'hari ini';

  @override
  String get tasbihMyOwnDhikr => 'Zikirku sendiri';

  @override
  String get tasbihTypeDhikrHint => 'Tulis zikir atau doa Anda';

  @override
  String get addAction => 'Tambah';

  @override
  String get tasbihCustomCountTitle => 'Hitungan kustom';

  @override
  String get tasbihCustomCountHint => 'misal: 700';

  @override
  String get doneAction => 'Selesai';

  @override
  String get tasbihChooseDhikr => 'Pilih zikir Anda';

  @override
  String get tasbihAfterPrayerSet => 'Rangkaian bakda shalat';

  @override
  String tasbihTodayAndAllTime(String today, String total) {
    return 'Hari ini $today · Total $total';
  }

  @override
  String get tasbihDeleteDhikrTitle => 'Hapus zikir ini?';

  @override
  String get tasbihRoundSizeTitle => 'Jumlah per putaran';

  @override
  String get tasbihOpenInfinity => 'Bebas ∞';

  @override
  String get tasbihCustomLabel => 'Kustom';

  @override
  String get tasbihSettingsTitle => 'Pengaturan tasbih';

  @override
  String get tasbihHapticsLabel => 'Getaran di setiap butir';

  @override
  String get tasbihHapticOff => 'Mati';

  @override
  String get tasbihHapticSoft => 'Lembut';

  @override
  String get tasbihHapticStrong => 'Kuat';

  @override
  String get tasbihClickSound => 'Suara klik lembut';

  @override
  String get tasbihDailyGoalLabel => 'Target harian';

  @override
  String get tasbihBeadMaterialLabel =>
      'Bahan butir — terbuka lewat target & lencana';

  @override
  String get tasbihNewTag => 'Baru';

  @override
  String get tasbihBadgeEarned => 'Selamat — lencana diraih ✓';

  @override
  String get tasbihBadgeGiftsTitle => 'Hadiah lencana ini';

  @override
  String get tasbihUseItAction => 'Gunakan';

  @override
  String get tasbihStatsTitle => 'Statistik tasbih';

  @override
  String get tasbihLast7Days => '7 hari terakhir';

  @override
  String get tasbihLast12Weeks => '12 pekan terakhir';

  @override
  String get tasbihByDhikr => 'Berdasarkan zikir';

  @override
  String get tasbihYourBadges => 'Lencana Anda';

  @override
  String get tasbihAllTimeTitle => 'Total tasbih sepanjang waktu';

  @override
  String get tasbihTitlePrefix => 'Gelar';

  @override
  String get tasbihAllMilestonesPassed =>
      'Anda telah melewati semua pencapaian — barakallahu fiikum 🤍';

  @override
  String tasbihToReachNext(String left, String target) {
    return '$left lagi untuk mencapai $target';
  }

  @override
  String get tasbihThisWeek => 'Pekan ini';

  @override
  String get tasbihDayStreak => 'Rentetan hari';

  @override
  String get tasbihBestStreak => 'Rentetan terbaik';

  @override
  String get tasbihRoundsLabel => 'Putaran selesai';

  @override
  String get tasbihBestDay => 'Hari terbaik';

  @override
  String get tasbihGoalsReached => 'Target tercapai';

  @override
  String get tasbihSalawatLabel => 'Shalawat';

  @override
  String get tasbihBadgesLabel => 'Lencana';

  @override
  String get tasbihLessLabel => 'Sedikit';

  @override
  String get tasbihMoreLabel => 'Banyak';

  @override
  String get tasbihEmptyStats =>
      'Hitung tasbih pertamamu dan setiap zikir akan muncul di sini 🌱';

  @override
  String get tasbihOtherAdhkar => 'Zikir lainnya';

  @override
  String get tasbihNextReward => 'Hadiah berikutnya';

  @override
  String get tasbihLeftWord => 'Tersisa';

  @override
  String get tasbihShareCardTitle => 'Tasbihku di Boshra';

  @override
  String get tasbihShareTodaySub => 'tasbih hari ini';

  @override
  String get deleteAction => 'Hapus';

  @override
  String get settingsLabel => 'Pengaturan';

  @override
  String get todayLabel => 'Hari ini';

  @override
  String get shareAchievementTip => 'Bagikan';

  @override
  String get loadingEllipsis => 'Memuat…';

  @override
  String get stopAction => 'Hentikan';

  @override
  String get readerFollowAlongTip => 'Ikuti bacaan';

  @override
  String get readerRepeatTip => 'Ulangi';

  @override
  String get readerRepeatEachAyah => 'Ulangi tiap ayat';

  @override
  String get readerRepeatEachSub =>
      'Sangat cocok untuk menghafal dan murajaah.';

  @override
  String get readerRepeatOff => 'Mati';

  @override
  String get readerRepeatEndless => 'Tanpa henti ∞';

  @override
  String get readerLoopSurah => 'Ulangi surah';

  @override
  String get readerAutoNextSurah => 'Lanjut ke surah berikutnya';

  @override
  String get readerSleepChip => 'Tidur';

  @override
  String get readerEndOfSurah => 'Akhir surah';

  @override
  String get readerAtEndOfSurah => 'Di akhir surah';

  @override
  String get readerBgLabel => 'Latar belakang';

  @override
  String get readerThemeAuto => 'Otomatis';

  @override
  String get readerThemePaper => 'Kertas hangat';

  @override
  String get readerThemeWarmNight => 'Malam hangat';

  @override
  String get readerThemeBlack => 'Hitam';

  @override
  String get readerThemeSky => 'Ikuti langit';

  @override
  String get readerThemeSkyHint =>
      'Beralih ke halaman malam hangat setelah Magrib hingga Subuh, sesuai lokasi Anda.';

  @override
  String get readerFontLabel => 'Huruf';

  @override
  String get readerFontSizeLabel => 'Ukuran huruf';

  @override
  String get readerLineSpacingLabel => 'Jarak baris';

  @override
  String get readerTajweedTitle => 'Warna tajwid';

  @override
  String get readerTajweedSub =>
      'Warna berasal dari teks tajwid yang terverifikasi.';

  @override
  String get readerTajweedMissingTitle => 'Data tajwid belum terpasang';

  @override
  String get readerTajweedMissingBody =>
      'Data warna tajwid belum tersedia; hukum tajwid tidak pernah ditebak otomatis demi menjaga akurasi.';

  @override
  String get readerAutoScrollTitle => 'Gulir otomatis';

  @override
  String get readerFocusModeTitle => 'Mode fokus';

  @override
  String get readerFocusModeSub =>
      'Menyembunyikan bilah atas dan bawah. Ketuk tombol mata untuk kembali.';

  @override
  String get okAction => 'Oke';

  @override
  String get marksScreenTitle => 'Tandaku';

  @override
  String get marksNewCollection => 'Koleksi baru';

  @override
  String get marksCollectionNameHint => 'Nama';

  @override
  String get marksCollectionLabel => 'Koleksi';

  @override
  String get marksHighlightColorLabel => 'Warna sorotan';

  @override
  String get marksNoteOptionalLabel => 'Catatan (opsional)';

  @override
  String get marksDeleteCollectionTitle => 'Hapus koleksi?';

  @override
  String get marksDeleteCollectionBody =>
      'Tanda di dalamnya akan dipindahkan ke “Penanda”.';

  @override
  String get marksEmptyScreenHint =>
      'Belum ada tanda.\nKetuk ayat mana saja saat membaca, lalu pilih “Penanda · sorotan · catatan”.';

  @override
  String get editAction => 'Ubah';

  @override
  String get marksListenAndFollow => 'Dengar & ikuti';

  @override
  String get moodAyahTitle => 'Ayat untuk suasana hatimu';

  @override
  String get moodHowDoYouFeel => 'Bagaimana perasaanmu saat ini?';

  @override
  String get moodChooseSub =>
      'Pilih, dan kami akan menampilkan ayat yang menenangkanmu.';

  @override
  String get moodWriteGratitude => 'Tulis syukur hari ini';

  @override
  String get moodShuffle => 'Acak';

  @override
  String get moodAudioError => 'Gagal memutar audio';

  @override
  String get readingStatsTitle => 'Statistikku';

  @override
  String get readingStatsTodayTime => 'Hari ini';

  @override
  String get readingStatsAyahsRead => 'Ayat dibaca/didengar';

  @override
  String get readingStatsCalendar => 'Kalender membaca';

  @override
  String readingStatsYourYear(String year) {
    return 'Tahun $year Anda bersama Al-Qur\'an';
  }

  @override
  String get readingStatsShareSummary => 'Bagikan ringkasanmu';

  @override
  String get readingStatsShareFailed => 'Gagal membagikan';

  @override
  String readingStatsMyYear(String year) {
    return 'Tahun $year saya bersama Al-Qur\'an';
  }

  @override
  String get readingStatsWithQuran => 'bersama Al-Qur\'an';

  @override
  String get readingStatsAyahsWord => 'ayat';

  @override
  String get readingStatsActiveDays => 'hari aktif';

  @override
  String get readingStatsMostVisited => 'Surah paling sering dibuka';

  @override
  String readingStatsCompletedKhatmas(String count) {
    return 'Khatam selesai: $count';
  }

  @override
  String get khatmaPlanTitle => 'Rencana khatam';

  @override
  String get khatmaSetupHeadline => 'Mulai khatam sesuai ritmemu';

  @override
  String get khatmaSetupSub =>
      'Kami membagi Mushaf (604 halaman) ke hari-hari dan melacak progres saat Anda membaca.';

  @override
  String get khatmaPreset30Days => 'Khatam 30 hari';

  @override
  String get khatmaPresetRamadan => 'Khatam Ramadan';

  @override
  String get khatmaPreset3Months => 'Khatam 3 bulan';

  @override
  String get khatmaPresetCustom => 'Durasi kustom';

  @override
  String khatmaDaysCount(String days) {
    return '$days hari';
  }

  @override
  String khatmaDailyWirdApprox(String pages) {
    return 'Wirid harian Anda ≈ $pages halaman';
  }

  @override
  String get khatmaStartDate => 'Tanggal mulai';

  @override
  String get khatmaStartFromLast => 'Mulai dari tempat terakhir berhenti';

  @override
  String get khatmaStartFromLastSub => 'Jika tidak, kita mulai dari awal.';

  @override
  String get khatmaRemindAfterFajr => 'Ingatkan setelah Subuh';

  @override
  String get khatmaAfterFajrBy => 'Setelah Subuh selama';

  @override
  String get khatmaStartBtn => 'Mulai khatam';

  @override
  String khatmaAheadBy(String pages) {
    return 'Lebih cepat $pages halaman dari rencana';
  }

  @override
  String khatmaBehindBy(String pages) {
    return 'Tertinggal $pages halaman';
  }

  @override
  String khatmaDayOfTotal(String day, String total) {
    return 'Hari $day dari $total';
  }

  @override
  String khatmaPagesProgress(String read, String target) {
    return '$read / $target halaman';
  }

  @override
  String get khatmaTodayWirdShort => 'Wirid hari ini';

  @override
  String khatmaCatchUpNotice(String behind, String perDay, String remaining) {
    return 'Anda tertinggal $behind halaman. Baca $remaining hari ini untuk mengejar, atau bagi ke sisa hari ($perDay halaman per hari).';
  }

  @override
  String get khatmaRespawnPlan => 'Atur ulang pembagian rencana';

  @override
  String get khatmaOverdueNotice =>
      'Masa rencana berakhir dengan halaman tersisa. Lanjutkan dengan rencana baru 7 hari?';

  @override
  String get yesAction => 'Ya';

  @override
  String get khatmasWord => 'Khatam';

  @override
  String get khatmaLast10NightsTitle =>
      'Pengingat sepuluh malam terakhir Ramadan';

  @override
  String get khatmaLast10NightsSub =>
      'Notifikasi setiap malam setelah Isya, menandai malam-malam ganjil.';

  @override
  String get khatmaFinishedBtn => 'Saya sudah selesai';

  @override
  String get khatmaDeletePlan => 'Hapus rencana';

  @override
  String get khatmaDeletePlanBody =>
      'Progres Anda dalam rencana ini akan dihapus.';

  @override
  String get khatmaDuaText =>
      'Ya Allah, rahmatilah aku dengan Al-Qur\'an, dan jadikanlah ia imam, cahaya, petunjuk, dan rahmat bagiku.';

  @override
  String get khatmaStartNewBtn => 'Mulai khatam baru';

  @override
  String get quranSajdaToast =>
      '۩ Tempat sujud tilawah — disunahkan bersujud saat mendengarnya.';

  @override
  String get quranCloseSurahTip => 'Tutup Surah';

  @override
  String get quranSearchTip => 'Cari di Al-Qur\'an';

  @override
  String get quranSurahsListTip => 'Daftar surah';

  @override
  String get quranShowBarsTip => 'Tampilkan bilah';

  @override
  String get quranSearchBarPlaceholder =>
      'Cari kata, ayat, topik, atau lewat suara…';

  @override
  String get quranCardKhatmaSub => 'Wirid harian sesuai waktumu';

  @override
  String get quranCardMarksSub => 'Penanda, sorotan, catatan';

  @override
  String get quranCardMoodSub => 'Ayat yang sesuai perasaanmu';

  @override
  String get quranCardStatsSub => 'Tahunmu bersama Al-Qur\'an';

  @override
  String get recitationBgEnabled =>
      'Pemutaran latar belakang aktif, Anda dapat mengunci layar sekarang';

  @override
  String get recitationCurrentAyah => 'Ayat Saat Ini';

  @override
  String get recitationSelectReciter => 'Pilih Qari';

  @override
  String get searchRecitationFailed => 'Gagal memutar tilawah';

  @override
  String get searchPickSecondCompare =>
      'Pilih ayat kedua lalu ketuk “Bandingkan”';

  @override
  String get searchFilterResults => 'Filter hasil';

  @override
  String get searchSurahLabel => 'Surah';

  @override
  String get searchAllSurahs => 'Semua surah';

  @override
  String get searchJuzLabel => 'Juz';

  @override
  String get searchAllJuz => 'Semua juz';

  @override
  String get searchMakki => 'Makkiyah';

  @override
  String get searchMadani => 'Madaniyah';

  @override
  String get clearAction => 'Hapus';

  @override
  String get applyAction => 'Terapkan';

  @override
  String get searchBoxHint => 'Cari: kata, ayat, surah, topik…';

  @override
  String get searchVoiceTip => 'Pencarian suara';

  @override
  String get searchFilterTip => 'Filter';

  @override
  String get searchPreparingIndex => 'Menyiapkan indeks Al-Qur\'an…';

  @override
  String get searchModeAnywhere => 'Di mana saja';

  @override
  String get searchModeStartsWith => 'Dimulai dengan';

  @override
  String get searchModeEndsWith => 'Diakhiri dengan';

  @override
  String get searchScopeWholeQuran => 'Seluruh Al-Qur\'an';

  @override
  String get searchScopeSharedByMe => 'Dibagikan olehku';

  @override
  String searchCompareBanner(String ayah, String surah) {
    return 'Membandingkan dengan $surah $ayah — pilih ayat lain';
  }

  @override
  String get searchNoMarksYet => 'Belum ada tanda';

  @override
  String get searchNoSharedYet => 'Anda belum membagikan ayat apa pun';

  @override
  String get searchScopeEmptySub =>
      'Ayat-ayat itu akan muncul di sini dan dapat Anda cari di dalamnya.';

  @override
  String searchVoiceClosest(String query) {
    return 'Ayat terdekat dengan yang Anda ucapkan: “$query”';
  }

  @override
  String searchDidYouMean(String suggestion) {
    return 'Maksud Anda: $suggestion?';
  }

  @override
  String searchForMoodPrefix(String mood) {
    return 'Saat Anda merasa: $mood';
  }

  @override
  String get searchDirectResult => 'Hasil langsung';

  @override
  String get searchFromMarksNotes => 'Dari tanda & catatan Anda';

  @override
  String searchPartialResults(String count) {
    return 'Tidak ada ayat yang memuat semua kata — $count terdekat';
  }

  @override
  String searchResultsCount(String count) {
    return '$count hasil';
  }

  @override
  String get searchNoResultsSub =>
      'Coba kata lebih pendek, tanpa harakat, atau longgarkan mode / filter.';

  @override
  String searchShowMore(String count) {
    return 'Tampilkan lagi ($count)';
  }

  @override
  String get searchSurahWordsTip => 'Kata dalam surah';

  @override
  String searchCuratedAyahsCount(String count) {
    return '$count ayat pilihan';
  }

  @override
  String get searchRecentTitle => 'Pencarian terbaru';

  @override
  String get searchTryTyping => 'Coba ketik…';

  @override
  String get searchByMoodTitle => 'Sesuai perasaanmu';

  @override
  String get searchTopicsTitle => 'Topik';

  @override
  String get searchVoiceTileTitle => 'Ingat sebagian ayat? Bacakan saja';

  @override
  String get searchVoiceTileSub => 'Kami sarankan ayat yang paling mendekati';

  @override
  String get micConsentTitle => 'Pencarian Suara di Al-Qur\'an';

  @override
  String get micConsentSub =>
      'Bacakan sebagian ayat yang Anda ingat dan temukan seketika';

  @override
  String get micPillNoRecord => 'Tanpa Rekaman';

  @override
  String get micPillInstant => 'Instan';

  @override
  String get micPillOptional => 'Opsional';

  @override
  String get micRow1Title => 'Suara ke Teks Khusus Pencarian';

  @override
  String get micRow1Sub =>
      'Mikrofon hanya aktif saat Anda mengetuk pencarian suara.';

  @override
  String get micRow2Title => 'Privasi Anda Tetap Terjaga';

  @override
  String get micRow2Sub =>
      'Suara Anda tidak pernah direkam, disimpan, atau dikirim ke server Boshra.';

  @override
  String get micRow3Title => 'Selalu Dalam Kendali Anda';

  @override
  String get micRow3Sub =>
      'Anda dapat mencabut akses mikrofon kapan saja dari pengaturan perangkat.';

  @override
  String get micPermDeniedBanner =>
      'Akses mikrofon sebelumnya ditolak. Aktifkan dari pengaturan aplikasi.';

  @override
  String get micDeniedOnceNote =>
      'Izin tidak diberikan. Anda dapat mencoba lagi atau menggunakan pencarian teks.';

  @override
  String get micAllowBtn => 'Izinkan Pencarian Suara';

  @override
  String get micOpenSettingsBtn => 'Buka Pengaturan Aplikasi';

  @override
  String get notNowAction => 'Nanti Saja';

  @override
  String get voiceUnavailableErr =>
      'Pengenalan suara tidak tersedia atau izin mikrofon ditolak.';

  @override
  String get voiceRecitePrompt => 'Bacakan ayat yang Anda ingat';

  @override
  String get voiceListening => 'Mendengarkan…';

  @override
  String get searchContextTip => 'Konteks';

  @override
  String get searchSimilarAyahsTip => 'Ayat serupa';

  @override
  String get searchCompareAction => 'Bandingkan';

  @override
  String searchWordStatsSummary(
    String ayahs,
    String occurrences,
    String surahs,
  ) {
    return 'Muncul $occurrences× dalam $ayahs ayat di $surahs surah (semua bentuk)';
  }

  @override
  String searchMakkiMadaniStats(String madani, String makki) {
    return 'Makkiyah: $makki · Madaniyah: $madani';
  }

  @override
  String searchMoreSurahsCount(String count) {
    return '+$count surah lainnya';
  }

  @override
  String get searchCompareTwoTitle => 'Bandingkan dua ayat';

  @override
  String get searchCompareDiffHint => 'Kata yang berbeda disorot warna merah';

  @override
  String get searchSimilarSheetTitle => 'Ayat yang menyerupai ayat ini';

  @override
  String get searchNoSimilarFound => 'Tidak ditemukan kecocokan dekat.';

  @override
  String searchTopWordsTitle(String surah) {
    return 'Kata paling sering muncul di $surah';
  }

  @override
  String get searchTopWordsSub =>
      'Bentuk turunan dikelompokkan · ketuk kata untuk mencari dalam surah';

  @override
  String get hifzSystemBtn => 'Sistem hafalan';

  @override
  String get hifzSettingsTitle => 'Pengaturan hafalan';

  @override
  String get hifzDailyTargets => 'Target harian';

  @override
  String get hifzTimeLabel => 'Waktu';

  @override
  String hifzDailyNewLabel(String count) {
    return 'Hafalan baru (tanpa target): $count ayat / hari';
  }

  @override
  String hifzReviewPerSession(String count) {
    return 'Porsi per sesi murajaah: $count';
  }

  @override
  String hifzMaxInterval(String days) {
    return 'Jeda terjauh antar murajaah: $days hari';
  }

  @override
  String get hifzWhileLearning => 'Saat menghafal';

  @override
  String hifzRepeatListen(String count) {
    return 'Pengulangan tiap ayat: $count kali';
  }

  @override
  String get hifzHintInReviews => 'Petunjuk saat murajaah';

  @override
  String get hifzHintInReviewsSub =>
      'Tampilkan kata-kata awal porsi sebelum membaca.';

  @override
  String get hifzRemindersSection => 'Pengingat & penyemangat';

  @override
  String get hifzDailyNewReminder => 'Pengingat hafalan baru harian';

  @override
  String get hifzReviewReminder => 'Pengingat murajaah';

  @override
  String get hifzStreakProtection =>
      'Perlindungan rentetan (jika belum berlatih)';

  @override
  String get hifzComebackTitle => '“Kami merindukanmu” setelah jeda';

  @override
  String get hifzComebackSub =>
      'Sapaan lembut setelah 2, 4, 7, 14 hari tanpa murajaah.';

  @override
  String get hifzReminderFootnote =>
      'Setiap pengingat membawa hadis atau ayat penyemangat, dan otomatis dibatalkan begitu Anda menyelesaikannya.';

  @override
  String get hifzStatsTitle => 'Statistik & pencapaian';

  @override
  String get hifzAyahsMemorised => 'Ayat terhafal';

  @override
  String get hifzStrengthLabel => 'Kekuatan';

  @override
  String get hifzReviewsDone => 'Murajaah selesai';

  @override
  String get hifzNewThisWeek => 'Ayat baru pekan ini';

  @override
  String get hifzTotalTime => 'Total waktu';

  @override
  String get hifzExamAverage => 'Rata-rata ujian';

  @override
  String get hifzLast30Days => '30 hari terakhir';

  @override
  String get hifzLegendNew => 'Baru';

  @override
  String get hifzLegendReview => 'Murajaah';

  @override
  String get hifzExamsSection => 'Ujian';

  @override
  String get hifzExamOral => 'Lisan';

  @override
  String get hifzExamQuiz => 'Kuis';

  @override
  String get hifzAchievementsSection => 'Pencapaian';

  @override
  String get hifzSearchSurahHint => 'Cari surah…';

  @override
  String get hifzNewAchievementTitle => 'Pencapaian baru!';

  @override
  String get alhamdulillahAction => 'Alhamdulillah';

  @override
  String get hifzToReviewLabel => 'untuk dimurajaah';

  @override
  String hifzTodaySummary(String newAyahs, String reviews) {
    return 'Hari ini: $newAyahs baru · $reviews murajaah';
  }

  @override
  String get hifzBeginJourney => 'Awali perjalananmu dengan porsi pertama 🌱';

  @override
  String get hifzReviewNowPrompt => 'Murajaah sekarang sebelum terlupa';

  @override
  String get hifzReviewsDoneMsg => 'Murajaah selesai — barakallahu fiik 🌟';

  @override
  String get hifzStartReview => 'Mulai murajaah';

  @override
  String get hifzLearnNewBtn => 'Hafal baru';

  @override
  String get hifzYourGoalSection => 'Target Anda';

  @override
  String get hifzSetGoalTitle => 'Tetapkan target hafalan';

  @override
  String get hifzSetGoalSub =>
      'Pilih bagian dan batas waktunya — kami hitung porsi harian dan mengingatkan Anda.';

  @override
  String get hifzToolsSection => 'Alat';

  @override
  String get hifzQuizTitle => 'Kuis';

  @override
  String get hifzQuizSub => 'Uji dirimu';

  @override
  String get hifzOralSub => 'Untuk guru / orang tua';

  @override
  String get hifzMyMapTitle => 'Hafalanku';

  @override
  String get hifzMyMapSub => 'Surah & juz';

  @override
  String get hifzLast14Days => '14 hari terakhir';

  @override
  String get hifzWeakestPortions => 'Porsi terlemah Anda';

  @override
  String get hifzReviewThem => 'Murajaah sekarang';

  @override
  String get hifzGoalComplete => 'Target selesai — alhamdulillah 🎉';

  @override
  String get hifzGoalOverdue =>
      'Melewati tenggat — sesuaikan atau perpanjang target';

  @override
  String hifzGoalAhead(String amount) {
    return 'Sesuai jalur — lebih cepat $amount';
  }

  @override
  String hifzGoalBehind(String amount) {
    return 'Tertinggal $amount — sedikit percepat ritmemu';
  }

  @override
  String hifzStudyDaysLeft(String days) {
    return 'Sisa $days hari belajar';
  }

  @override
  String hifzAtYourPace(String date) {
    return 'dengan ritmemu $date';
  }

  @override
  String get hifzRestDayToday => 'Hari istirahat hari ini 🌿';

  @override
  String hifzTodayGoalProgress(String perDay, String done) {
    return 'Hari ini: $perDay · selesai $done';
  }

  @override
  String get hifzEditGoal => 'Ubah target';

  @override
  String get hifzGoalScreenTitle => 'Target hafalan';

  @override
  String get hifzWhatToMemorise => 'Apa yang ingin Anda hafal?';

  @override
  String get hifzRangeAmma => 'Juz Amma';

  @override
  String get hifzRangeJuz2930 => 'Juz 29 & 30';

  @override
  String get hifzRangeWholeQuran => 'Seluruh Al-Qur\'an';

  @override
  String get hifzRangeJuzRange => 'Rentang juz';

  @override
  String get hifzRangeSurahRange => 'Rentang surah';

  @override
  String get hifzFromJuz => 'Dari juz';

  @override
  String get hifzToJuz => 'Sampai juz';

  @override
  String get hifzStartFromEnd => 'Mulai dari akhir rentang';

  @override
  String get hifzStartFromEndSub =>
      'Jalur umum bagi pemula: dari An-Nas mundur ke An-Naba (surah pendek dulu).';

  @override
  String get hifzTimeframeSection => 'Jangka waktu Anda';

  @override
  String get hifzPickDateMode => 'Saya pilih tanggal';

  @override
  String get hifzPickPaceMode => 'Saya pilih ritme harian';

  @override
  String get hifzFinishByLabel => 'Saya ingin selesai pada';

  @override
  String hifzMyPacePerDay(String amount) {
    return 'Ritmeku: $amount per hari';
  }

  @override
  String get hifzRestDaysLabel => 'Hari istirahat (tanpa hafalan baru)';

  @override
  String get hifzDaySat => 'Sab';

  @override
  String get hifzDaySun => 'Min';

  @override
  String get hifzDayMon => 'Sen';

  @override
  String get hifzDayTue => 'Sel';

  @override
  String get hifzDayWed => 'Rab';

  @override
  String get hifzDayThu => 'Kam';

  @override
  String get hifzDayFri => 'Jum';

  @override
  String get hifzYourPlanSection => 'Rencana Anda';

  @override
  String get hifzAlreadyMemorisedRange =>
      'Anda sudah menghafal seluruh rentang ini 🎉 Pilih rentang lain.';

  @override
  String get hifzPlanTotalLabel => 'Total';

  @override
  String get hifzPlanDoneLabel => 'selesai';

  @override
  String get hifzPlanRemainingLabel => 'Tersisa';

  @override
  String get hifzPlanNewEachDay => 'Baru tiap hari';

  @override
  String get hifzPageUnit => 'halaman';

  @override
  String get hifzPlanFinishLabel => 'Selesai';

  @override
  String hifzStudyDaysCount(String days) {
    return '$days hari belajar';
  }

  @override
  String get hifzDailyTimeLabel => 'Waktu harian';

  @override
  String hifzMinEstimate(String minutes) {
    return '≈ $minutes mnt (perkiraan)';
  }

  @override
  String get hifzHeavyPaceWarn =>
      '⚠ Ritme tersebut cukup berat — kami sarankan di bawah 12 ayat per hari. Pertimbangkan waktu lebih panjang.';

  @override
  String get hifzSetGoalBtn => 'Tetapkan target';

  @override
  String get hifzUpdateGoalBtn => 'Perbarui target';

  @override
  String get hifzGoalSavedSnack =>
      'Target ditetapkan — kami akan mengingatkan Anda setiap hari 💚';

  @override
  String get hifzRemoveGoalBtn => 'Hapus target';

  @override
  String get hifzAlsoSection => 'Lainnya';

  @override
  String get hifzCurrentGoalLabel => 'Target Anda saat ini';

  @override
  String get hifzCompleteTag => 'Selesai 🎉';

  @override
  String hifzAheadByShort(String amount) {
    return 'Lebih cepat $amount';
  }

  @override
  String hifzBehindByShort(String amount) {
    return 'Tertinggal $amount';
  }

  @override
  String get hifzAddWhatIKnow => 'Tambahkan yang sudah saya hafal';

  @override
  String hifzFullJuzSurahs(String juz, String surahs) {
    return '$juz juz penuh  ·  $surahs surah penuh';
  }

  @override
  String get hifzJuzPlural => 'Juz';

  @override
  String get hifzSurahsPlural => 'Surah';

  @override
  String get hifzTapSurahHint => 'Ketuk sebuah surah';

  @override
  String hifzAyahsMemorisedRatio(String done, String total) {
    return '$done / $total ayat terhafal';
  }

  @override
  String get hifzNothingInSurahYet => 'Belum ada hafalan di surah ini.';

  @override
  String hifzAyahsRangeLabel(String from, String to) {
    return 'Ayat $from–$to';
  }

  @override
  String get hifzNextReviewLabel => 'berikutnya';

  @override
  String get hifzNowLabel => 'sekarang';

  @override
  String get hifzReviewAction => 'Murajaah';

  @override
  String get hifzRemovePortionTitle => 'Hapus dari hafalan?';

  @override
  String get hifzRemovePortionBody =>
      'Porsi ini akan dikeluarkan dari sistem murajaah.';

  @override
  String get hifzImportTitle => 'Tambahkan yang sudah Anda hafal';

  @override
  String get hifzImportSub =>
      'Kami membaginya ke beberapa porsi dan menyebar murajaah pertama ke beberapa hari ke depan agar tidak menumpuk.';

  @override
  String hifzJuzNum(String num) {
    return 'Juz $num';
  }

  @override
  String get hifzFromPrefix => 'Dari';

  @override
  String get hifzToPrefix => 'Sampai';

  @override
  String get hifzHowWellKnow => 'Seberapa kuat hafalan Anda?';

  @override
  String get hifzLevelWeak => 'Lemah';

  @override
  String get hifzLevelMedium => 'Sedang';

  @override
  String get hifzLevelStrong => 'Kuat';

  @override
  String get hifzAlreadyAddedRange => 'Rentang ini sudah ditambahkan.';

  @override
  String hifzPortionsAddedSnack(String count) {
    return '$count porsi ditambahkan ke murajaah Anda 💚';
  }

  @override
  String get hifzReviewTitle => 'Murajaah';

  @override
  String get hifzAudioPlayError => 'Gagal memutar audio';

  @override
  String get hifzAudioConnError => 'Gagal memutar audio — periksa koneksi Anda';

  @override
  String get hifzNothingToReview => 'Tidak ada murajaah hari ini 🎉';

  @override
  String get hifzNothingToReviewSub =>
      'Hafalan Anda aman. Hafalkan bagian baru atau ikuti ujian.';

  @override
  String get hifzPracticeAgain => 'Latihan lagi';

  @override
  String get hifzReciteThenShow =>
      'Bacakan seluruh porsi dari hafalan, lalu ketuk “Tampilkan”';

  @override
  String get hifzHintLabel => 'Petunjuk';

  @override
  String get hifzShowBtn => 'Tampilkan';

  @override
  String get hifzRepeatedNext => 'Sudah diulang — lanjut';

  @override
  String get hifzHowWellRecalled => 'Seberapa lancar Anda mengingatnya?';

  @override
  String get hifzGradeForgot => 'Lupa';

  @override
  String get hifzGradeHard => 'Sulit';

  @override
  String get hifzGradeGood => 'Baik';

  @override
  String get hifzGradeEasy => 'Mudah';

  @override
  String get hifzSolidLabel => 'Kokoh';

  @override
  String get hifzSessionTime => 'Waktu sesi';

  @override
  String hifzLeftKeepGoing(String count) {
    return 'Tersisa $count — teruskan';
  }

  @override
  String get hifzLearnTitle => 'Hafal baru';

  @override
  String get hifzLearnIntro =>
      'Kami pandu langkah demi langkah: dengarkan, baca, lalu ingat kembali dengan petunjuk yang makin sedikit.';

  @override
  String get hifzSuggestedToday => 'Saran untuk hari ini';

  @override
  String get hifzGoalShortLabel => 'target';

  @override
  String get hifzDayUnit => 'hari';

  @override
  String get hifzFromAyah => 'Dari ayat';

  @override
  String get hifzToAyah => 'Sampai ayat';

  @override
  String get hifzLongPortionWarn =>
      'Cukup panjang — maksimal 15 ayat lebih mudah dikuasai.';

  @override
  String get hifzOverlapWarn =>
      'Sebagian rentang ini sudah terhafal. Pilih rentang lain.';

  @override
  String get hifzStartMemorising => 'Mulai menghafal';

  @override
  String get hifzStep1Listen => '1) Dengarkan';

  @override
  String hifzStep1Hint(String times) {
    return 'Dengarkan saksama sambil mengikuti teks. Diulang $times kali.';
  }

  @override
  String get hifzStep2Read => '2) Baca dengan suara';

  @override
  String get hifzStep2Hint =>
      'Baca ayat dengan suara keras 3 kali, ketuk “Sudah dibaca” setiap selesai.';

  @override
  String hifzStep3Recall(String level) {
    return '3) Ingat kembali — level $level dari 4';
  }

  @override
  String get hifzStep3FullHidden =>
      'Sepenuhnya tersembunyi. Bacakan dari hafalan, lalu periksa.';

  @override
  String get hifzStep3PartialHidden =>
      'Sebagian kata disembunyikan. Lengkapi ayat dari hafalan, lalu periksa.';

  @override
  String get hifzStep4Chain => '4) Sambungkan ayat-ayat';

  @override
  String hifzStep4Hint(String from, String to) {
    return 'Bacakan ayat $from sampai $to sekaligus dari hafalan, lalu periksa.';
  }

  @override
  String get hifzKnowItTestMe => 'Saya sudah hafal — uji saya';

  @override
  String get hifzPlayBtn => 'Putar';

  @override
  String get hifzIListenedNext => 'Sudah didengar — lanjut';

  @override
  String get hifzSkipAudio => 'Lewati audio';

  @override
  String hifzIReadItCount(String count) {
    return 'Sudah dibaca ($count/3)';
  }

  @override
  String get hifzGreatNext => 'Bagus — lanjut';

  @override
  String get hifzCheckBtn => 'Periksa';

  @override
  String get hifzTryAgainBtn => 'Coba lagi';

  @override
  String get hifzGotItBtn => 'Mengerti';

  @override
  String get hifzOverlapSaveErr =>
      'Gagal menyimpan: bertumpuk dengan bagian yang sudah terhafal.';

  @override
  String get hifzMemorisedDoneTitle => 'MasyaAllah! Anda telah menghafalnya';

  @override
  String get hifzSrsReminderInfo =>
      'Kami akan mengingatkan untuk murajaah besok, lalu setelah 3 hari, sepekan… hingga hafalan kokoh, insyaAllah.';

  @override
  String hifzTodayGoalDoneLine(String todayNew, String pct) {
    return 'Hari ini: $todayNew · progres target $pct';
  }

  @override
  String get hifzLearnNextPortion => 'Hafal porsi berikutnya';

  @override
  String get hifzExamTitle => 'Ujian';

  @override
  String get hifzScopeMine => 'Hafalanku';

  @override
  String get hifzScopeWeakest => 'Terlemahku';

  @override
  String get hifzExamTooLittle =>
      'Materi terlalu sedikit. Tambah hafalan atau pilih surah/juz.';

  @override
  String get hifzExamPrepError => 'Gagal menyiapkan soal untuk rentang ini.';

  @override
  String get hifzExamTestHeading => 'Uji hafalan Anda';

  @override
  String get hifzOralExaminerTab => 'Lisan (penguji)';

  @override
  String get hifzOralDesc =>
      'Untuk guru atau orang tua: murid membaca, penguji menyimak dan menilai hingga 100.';

  @override
  String get hifzQuizDesc =>
      'Soal beragam dengan pilihan yang sengaja mirip, untuk menguji hafalan sesungguhnya.';

  @override
  String get hifzScopeSection => 'Cakupan';

  @override
  String get hifzNumPrompts => 'Jumlah pancingan';

  @override
  String get hifzNumQuestions => 'Jumlah soal';

  @override
  String get hifzOralAyahsPrompt => 'Ayat yang dibaca setelah tiap pancingan';

  @override
  String get hifzQuestionTypes => 'Jenis soal';

  @override
  String get hifzTimedLabel => 'Berwaktu (30 dtk per soal)';

  @override
  String get hifzStartExamBtn => 'Mulai ujian';

  @override
  String get hifzRecentExams => 'Ujian terbaru';

  @override
  String get hifzPlayAgain => 'Main lagi';

  @override
  String get hifzCorrectFeedback => 'Benar! ✓';

  @override
  String get hifzTimeUpFeedback => 'Waktu habis ⏱';

  @override
  String get hifzRightAnswerLabel => 'Jawaban benar:';

  @override
  String get hifzSeeResultBtn => 'Lihat hasil';

  @override
  String get hifzNextBtn => 'Lanjut';

  @override
  String get hifzReadToStudent => 'Bacakan ayat ini kepada murid:';

  @override
  String hifzAskStudentContinue(String from, String to) {
    return 'Minta murid melanjutkan dari ayat $from sampai $to dari hafalan.';
  }

  @override
  String get hifzShowAnswerExaminer => 'Tampilkan jawaban untuk penguji';

  @override
  String get hifzScoreStudent => 'Nilai bacaan murid:';

  @override
  String get hifzOralFlawless => 'Sempurna';

  @override
  String get hifzOralHesitant => 'Ragu-ragu';

  @override
  String get hifzOralMistakes => 'Ada kesalahan';

  @override
  String get hifzOralFailed => 'Belum hafal';

  @override
  String hifzOralScoreOf(String score, String total) {
    return '$score dari $total poin';
  }

  @override
  String hifzQuizScoreOf(String score, String total) {
    return '$score benar dari $total';
  }

  @override
  String get hifzResultExcellent => 'MasyaAllah, hafalan yang kokoh 🌟';

  @override
  String get hifzResultGood => 'Bagus — murajaah bagian lemah agar makin kuat.';

  @override
  String get hifzResultNeedsWork =>
      'Tidak apa-apa — ujian ini menunjukkan bagian yang perlu dilatih. Akan muncul lagi segera.';

  @override
  String get hifzYourAverage => 'Rata-rata Anda';

  @override
  String hifzYourMistakesCount(String count) {
    return 'Kesalahan Anda ($count)';
  }

  @override
  String get hifzMissedAddedNote =>
      'Porsi yang salah otomatis ditambahkan kembali ke murajaah hari ini.';

  @override
  String get hifzSpotsToRevise => 'Bagian untuk diperbaiki';

  @override
  String get hifzNewExamBtn => 'Ujian baru';

  @override
  String hifzReviewNowCount(String count) {
    return 'Murajaah sekarang ($count)';
  }

  @override
  String get sahabaTitle => 'Tebak Sahabat';

  @override
  String get sahabaDiffEasy => 'Mudah';

  @override
  String get sahabaDiffMedium => 'Sedang';

  @override
  String get sahabaDiffHard => 'Sulit';

  @override
  String sahabaTodayDate(String date) {
    return 'Hari ini • $date';
  }

  @override
  String sahabaYesterdayDate(String date) {
    return 'Kemarin • $date';
  }

  @override
  String sahabaTwoDaysAgoDate(String date) {
    return '2 hari lalu • $date';
  }

  @override
  String sahabaDaysAgoDate(String days, String date) {
    return '$days hari lalu • $date';
  }

  @override
  String get sahabaGreetMorning => 'Selamat pagi';

  @override
  String get sahabaGreetAfternoon => 'Selamat siang';

  @override
  String get sahabaGreetEvening => 'Selamat malam';

  @override
  String get sahabaJourneyBeginsTitle => 'Perjalananmu dimulai sekarang';

  @override
  String get sahabaJourneyBeginsBody =>
      'Jawab pertanyaan hari ini untuk meraih medali pertamamu.';

  @override
  String sahabaStreakWaitingTitle(String days) {
    return 'Rentetan $days harimu menanti';
  }

  @override
  String get sahabaStreakWaitingBody =>
      'Jawab sebelum tengah malam untuk menjaganya dan raih bonus +5 poin.';

  @override
  String get sahabaTodayReadyBody =>
      'Pertanyaan hari ini siap. Beberapa menit memberi dampak besar.';

  @override
  String get sahabaChestReadyTitle => 'Petimu sudah siap!';

  @override
  String get sahabaChestReadyBody =>
      'Misi harian selesai. Buka peti di Arena untuk bantuan gratis.';

  @override
  String get sahabaAlmostRankTitle => 'Hampir naik peringkat';

  @override
  String sahabaAlmostRankBody(String pts, String rank) {
    return 'Hanya $pts poin lagi untuk mencapai “$rank”.';
  }

  @override
  String sahabaMissedCountTitle(String count) {
    return 'Ada $count pertanyaan terlewat';
  }

  @override
  String get sahabaMissedCountBody =>
      'Setiap jawaban benar, meski soal lama, membuka medali baru.';

  @override
  String get sahabaOutstandingTitle => 'Luar biasa';

  @override
  String sahabaOutstandingBody(String pct) {
    return 'Akurasimu sejauh ini $pct%. Pertahankan!';
  }

  @override
  String get sahabaWellDoneTodayTitle => 'Bagus sekali hari ini';

  @override
  String get sahabaWellDoneTodayBody =>
      'Setiap pertanyaan mendekatkanmu pada kisah para Sahabat. Sampai jumpa besok, insyaAllah.';

  @override
  String get sahabaSeerahRanks => 'Peringkat Sirah';

  @override
  String get sahabaSeerahRanksSub =>
      'Setiap jawaban benar membawamu lebih dekat ke peringkat berikutnya';

  @override
  String get sahabaYourRankUpper => 'PERINGKATMU';

  @override
  String get sahabaPointsUnit => 'poin';

  @override
  String get sahabaPtsShort => 'poin';

  @override
  String get sahabaHighestRankReached => '👑 Kamu mencapai peringkat tertinggi';

  @override
  String sahabaPtsToRank(String pts, String rank) {
    return '$pts poin menuju $rank';
  }

  @override
  String get sahabaStatAnswered => 'Dijawab';

  @override
  String get sahabaStatAccuracy => 'Akurasi';

  @override
  String get sahabaStatMedals => 'Medali';

  @override
  String get sahabaArenaTitle => 'Arena Tantangan';

  @override
  String get sahabaArenaDefaultSub => '10 Harian • Bertahan • misi & hadiah';

  @override
  String get sahabaArenaChestSub => '🎁 Petimu sudah siap! Buka sekarang';

  @override
  String get sahabaArenaDailyWaiting => '10 Harianmu sedang menanti';

  @override
  String sahabaArenaDailyLeft(String left) {
    return 'Selesaikan 10 Harian • sisa $left';
  }

  @override
  String sahabaArenaSurvivalBest(String best) {
    return 'Rekor bertahanmu: $best';
  }

  @override
  String get sahabaQuestionOfDay => '🎯 Pertanyaan hari ini';

  @override
  String sahabaPlusPts(String pts) {
    return '+$pts poin';
  }

  @override
  String get sahabaWellDone => 'Bagus sekali!';

  @override
  String get sahabaNotThisTime => 'Belum tepat kali ini';

  @override
  String sahabaAnswerPrefix(String answer) {
    return 'Jawaban: $answer';
  }

  @override
  String get sahabaDidYouKnow => 'Tahukah kamu?';

  @override
  String get sahabaNiceTry =>
      'Usaha yang bagus! Setiap hari adalah kesempatan baru 🌿';

  @override
  String sahabaMissedBtnLeft(String count) {
    return 'Pertanyaan terlewat (sisa $count)';
  }

  @override
  String get sahabaFinishedAll => '🎉 Kamu menyelesaikan semua yang tersedia';

  @override
  String get sahabaNewQuestionIn => 'Pertanyaan baru dalam ';

  @override
  String get sahabaAcedToday => 'Kamu menaklukkan tantangan hari ini!';

  @override
  String get sahabaAttemptDone => 'Percobaan hari ini selesai';

  @override
  String get sahabaKeepStreakTomorrow =>
      'Kembali besok untuk menjaga rentetanmu 🔥';

  @override
  String get sahabaTomorrowNewChance => 'Besok ada kesempatan baru, insyaAllah';

  @override
  String get sahabaTomorrowQuestionIn => 'Pertanyaan besok dalam ';

  @override
  String sahabaAnswerMissedBtn(String count) {
    return 'Jawab pertanyaan terlewat ($count)';
  }

  @override
  String get sahabaYourJourney => 'Perjalananmu';

  @override
  String sahabaJourneySub(String days, String ok) {
    return '$days hari terakhir • $ok benar';
  }

  @override
  String sahabaMissedSectionTitle(String count) {
    return '📅 Pertanyaan terlewat ($count)';
  }

  @override
  String get sahabaMissedSectionSub =>
      'Jawab kapan saja untuk setengah poin dan buka medali';

  @override
  String get sahabaStartBtn => 'Mulai';

  @override
  String get sahabaShowMoreBtn => 'Lihat selengkapnya';

  @override
  String get sahabaMedalsTitle => '🏅 Medali & hadiah';

  @override
  String get sahabaAllMedalsCollected =>
      '👑 Kamu mengumpulkan semua medali, masyaAllah!';

  @override
  String get sahabaNextMedalHint =>
      'Satu jawaban benar membuka medali berikutnya';

  @override
  String sahabaLockedMedalSnack(String count) {
    return '🔒 $count jawaban benar lagi untuk membuka medali ini';
  }

  @override
  String get sahabaCorrectExcl => 'Benar!';

  @override
  String get sahabaNewMedal => 'Medali baru';

  @override
  String get sahabaNewRankUnlocked => 'Peringkat baru terbuka!';

  @override
  String get sahabaThanksBtn => 'Terima kasih!';

  @override
  String get sahabaMedalWord => 'Medali';

  @override
  String get sahabaYouBadge => 'Kamu';

  @override
  String get sahabaStartingRank => 'Peringkat awal';

  @override
  String sahabaPointsToGo(String pts) {
    return '$pts poin lagi';
  }

  @override
  String get sahabaGotItBadge => 'Berhasil';

  @override
  String get sahabaMissedBadge => 'Terlewat';

  @override
  String sahabaDiffUpToast(String level) {
    return 'Kesulitan naik: $level';
  }

  @override
  String get sahabaCombo5Toast => 'KOMBO! 5 berturut-turut';

  @override
  String get sahabaOnFire3Toast => 'Membara! 3 berturut-turut';

  @override
  String sahabaInARowToast(String count) {
    return '$count berturut-turut, hebat!';
  }

  @override
  String get sahabaLeaveTitle => 'Tinggalkan tantangan?';

  @override
  String get sahabaLeaveDailyBody =>
      'Pertanyaan saat ini akan dihitung salah. Anda dapat melanjutkan sisanya nanti hari ini. Waktu tetap berjalan.';

  @override
  String get sahabaLeaveSurvivalBody =>
      'Permainan saat ini akan berakhir; skor terbaik Anda sudah tersimpan. Waktu tetap berjalan.';

  @override
  String get sahabaKeepPlaying => 'Lanjut bermain';

  @override
  String get sahabaLeaveBtn => 'Keluar';

  @override
  String get sahabaArenaSubtitle =>
      'Uji pengetahuanmu tentang para Sahabat di bawah tekanan';

  @override
  String sahabaBestLabel(String best) {
    return 'Terbaik $best';
  }

  @override
  String get sahabaSkipWord => 'Lewati';

  @override
  String get sahabaDaily10Title => '10 Harian';

  @override
  String get sahabaDaily10Sub =>
      'Pertanyaan sama untuk semua • satu kesempatan';

  @override
  String sahabaContinueChallenge(String done, String total) {
    return 'Lanjutkan • $done/$total';
  }

  @override
  String get sahabaStartChallengeBtn => 'Mulai tantangan';

  @override
  String get sahabaDaily10Rule =>
      '20 detik per soal. Keluar di tengah soal dianggap salah.';

  @override
  String get sahabaNextChallengeIn => 'Tantangan berikutnya dalam ';

  @override
  String get sahabaCopyChallengeFriends => 'Salin hasil dan tantang teman';

  @override
  String get sahabaSurvivalTitle => 'Bertahan';

  @override
  String get sahabaSurvivalDesc =>
      '3 nyawa dan soal yang makin sulit: mudah, sedang, lalu sulit. Sejauh mana kamu bisa bertahan?';

  @override
  String get sahabaStartSurvivalBtn => 'Mulai bertahan';

  @override
  String get sahabaDailyQuestsTitle => 'Misi harian';

  @override
  String get sahabaDailyQuestsSub => 'Selesaikan semua untuk membuka peti';

  @override
  String get sahabaQuestAnswerToday => 'Jawab pertanyaan hari ini';

  @override
  String get sahabaQuestFinishDaily10 => 'Selesaikan 10 Harian';

  @override
  String get sahabaQuest5InRow => '5 benar berturut-turut';

  @override
  String get sahabaChestStreak => '🔥 Rentetan peti';

  @override
  String sahabaChestWeekHint(String progress) {
    return '$progress/7 • peti besar di hari ke-7';
  }

  @override
  String get sahabaChestOpenedToday => 'Peti dibuka hari ini';

  @override
  String get sahabaOpenChestBtn => 'Buka peti (bantuan gratis)';

  @override
  String get sahabaFinishQuestsChest => 'Selesaikan misi untuk membuka peti';

  @override
  String get sahabaGetReady => 'Bersiaplah…';

  @override
  String sahabaSecondsShort(String sec) {
    return '$sec dtk';
  }

  @override
  String sahabaQuestionNumOf(String num, String total) {
    return 'Soal $num dari $total';
  }

  @override
  String sahabaQuestionNum(String num) {
    return 'Soal $num';
  }

  @override
  String get sahabaTimeIsUpExcl => 'Waktu habis!';

  @override
  String get sahabaWrongAnswer => 'Jawaban salah';

  @override
  String get sahabaResultsBtn => 'Hasil';

  @override
  String get sahabaGradePerfect => 'Sempurna!';

  @override
  String get sahabaGradeExcellent => 'Luar biasa!';

  @override
  String get sahabaGradeGood => 'Bagus';

  @override
  String get sahabaGradeTomorrow => 'Besok pasti lebih baik';

  @override
  String get sahabaGradeNewRecord => 'Rekor baru!';

  @override
  String get sahabaGradeChampion => 'Juara Sirah';

  @override
  String get sahabaGradeWarrior => 'Pejuang tangguh';

  @override
  String get sahabaGradeGoodStart => 'Awal yang bagus';

  @override
  String get sahabaDaily10ResultTitle => 'Hasil 10 Harian';

  @override
  String get sahabaSurvivalOverTitle => 'Permainan bertahan selesai';

  @override
  String get sahabaPersonalBestBadge => 'Rekor pribadi';

  @override
  String get sahabaCombo5TodayBadge => 'Kombo ×5 hari ini';

  @override
  String get sahabaStatCorrect => 'Benar';

  @override
  String get sahabaStatWrong => 'Salah';

  @override
  String get sahabaStatYourBest => 'Terbaikmu';

  @override
  String get sahabaStatTopStage => 'Tahap tertinggi';

  @override
  String get sahabaPlayAgainBtn => 'Main lagi';

  @override
  String get sahabaBackToArena => 'Kembali ke Arena';

  @override
  String get sahabaGrandChest => 'Peti Agung!';

  @override
  String get sahabaChestOpened => 'Peti terbuka!';

  @override
  String sahabaChestStreakDays(String days) {
    return '🔥 Rentetan peti: $days hari';
  }

  @override
  String get sahabaAwesomeBtn => 'Keren!';

  @override
  String get lifeUndoAction => 'Urungkan';

  @override
  String get lifeRamadanTitle => 'Niat Ramadan';

  @override
  String get lifeRamadanCompletedToday =>
      '🌙 MasyaAllah! Kamu menuntaskan niat hari ini';

  @override
  String get lifeIntentionRemoved => 'Niat dihapus';

  @override
  String get lifeSealTitle => 'Segel niatmu 🔒';

  @override
  String get lifeSealBody =>
      'Niat tersegel tetap tersembunyi dan terkunci hingga 1 Ramadan, lalu terbuka agar kamu dapat melacaknya hari demi hari. Kamu tetap bisa menambah niat baru setelah disegel.';

  @override
  String get lifeNotYetBtn => 'Belum';

  @override
  String get lifeSealBtn => 'Segel';

  @override
  String get lifeNextRamadanTitle => 'Ramadan Berikutnya 🌙';

  @override
  String lifeRollOverBody(String pct, String count) {
    return 'Hasilmu ($pct%) akan disimpan ke riwayat. Bawa serta $count niat yang belum selesai?';
  }

  @override
  String get lifeStartFreshBtn => 'Mulai baru';

  @override
  String get lifeCarryOverBtn => 'Bawa serta';

  @override
  String get lifeNewIntention => 'Niat baru';

  @override
  String get lifeEditIntention => 'Ubah niat';

  @override
  String get lifeIntentionHint => 'misal: Khatam Al-Qur\'an dua kali';

  @override
  String get lifeTrackDailyTitle => 'Lacak setiap hari selama Ramadan';

  @override
  String get lifeTrackDailySub => '30 kotak, centang satu setiap hari';

  @override
  String get lifeOneTimeGoalSub => 'Target satu kali';

  @override
  String get lifeQuickIdeas => 'Ide cepat';

  @override
  String get lifeWriteFirstIntention =>
      'Tulis niat pertamamu.\nSetiap niat adalah poin yang dapat dilacak dan diubah.';

  @override
  String get lifeAddOneTap => 'Tambah dengan satu ketukan';

  @override
  String lifeUntilRamadan(String year) {
    return 'Menuju Ramadan $year H';
  }

  @override
  String get lifeDaysWord => 'hari';

  @override
  String get lifePrepareRamadanSub =>
      'Persiapkan dari sekarang; siapa yang merencanakan Ramadan menyambutnya dengan hati dan niat yang jernih.';

  @override
  String lifeSealedWaiting(String count) {
    return '🔒 $count niat tersegel menanti 1 Ramadan';
  }

  @override
  String get lifeSealWrittenBtn => 'Segel niat yang tertulis';

  @override
  String get lifeRamadanKareem => 'Ramadan Karim 🌙';

  @override
  String lifeDayOf30(String day) {
    return 'Hari ke-$day dari 30';
  }

  @override
  String get lifeLastTenBanner =>
      '🌟 Sepuluh hari terakhir: bersungguh-sungguhlah dan cari Lailatulqadar di malam-malam ganjilnya.';

  @override
  String get lifeSmallDeedToday => 'Amal kecil hari ini';

  @override
  String get lifeEidMubarakHeading =>
      '🌙 Selamat Idulfitri. Bagaimana Ramadanmu?';

  @override
  String get lifeAfterMsgGreat =>
      'MasyaAllah! Ramadan yang penuh buah kebaikan. Semoga Allah meneguhkanmu setelahnya.';

  @override
  String get lifeAfterMsgGood =>
      'Langkah yang baik. Yang terlewat dapat dikejar dengan istikamah.';

  @override
  String get lifeAfterMsgGentle =>
      'Jangan bersedih; Allah mencintai amal kecil yang terus-menerus. Mulai lagi di Ramadan berikutnya.';

  @override
  String get lifeWriteNextRamadan => 'Tulis untuk Ramadan berikutnya';

  @override
  String get lifeNoIntentionsThisYear =>
      'Belum ada niat tahun ini. Mulai sekarang untuk Ramadan berikutnya.';

  @override
  String get lifePastRamadans => 'Ramadanmu yang lalu';

  @override
  String lifeIntentionsCount(String count) {
    return '$count niat';
  }

  @override
  String get lifeSealedIntention => 'Niat tersegel';

  @override
  String get lifeDailyFreq => 'Harian';

  @override
  String get lifeOnceFreq => 'Sekali';

  @override
  String get lifeYourAgeTitle => 'Di Usiamu';

  @override
  String lifeGoalAtAge(String age) {
    return 'Targetku di usia $age';
  }

  @override
  String get lifeGoalYearHint => 'Apa yang ingin kamu capai tahun ini?';

  @override
  String get lifeChangeBirthDate => 'Ubah tanggal lahir';

  @override
  String get lifeGridTitle => 'Peta usiamu';

  @override
  String get lifeGridSub =>
      'Setiap lingkaran adalah satu tahun. Tahun bertitik emas menyimpan kisah. Ketuk tahun mana saja.';

  @override
  String get lifeDuaFortyTitle => 'Doa menginjak usia empat puluh';

  @override
  String get lifeHadithLifespan =>
      '“Umur umatku antara enam puluh hingga tujuh puluh tahun, dan sedikit yang melampauinya.” — HR. Tirmidzi';

  @override
  String get lifeAgesApproxNote =>
      'Usia bersifat perkiraan; para sejarawan berbeda pendapat pada sebagian riwayat.';

  @override
  String get lifeAgeIntro =>
      'Temukan apa yang dilakukan para Sahabat dan ulama di usiamu';

  @override
  String get lifePickBirthDate => 'Pilih tanggal lahirmu';

  @override
  String get lifeChirp1 =>
      'Setiap hari adalah kesempatan. Tanyakan: apa yang telah kulakukan dengannya?';

  @override
  String get lifeChirp2 =>
      'Para Sahabat adalah manusia sepertimu; mereka hanya memulainya lebih awal.';

  @override
  String get lifeChirp3 => 'Manfaatkan masa mudamu sebelum datang masa tuamu.';

  @override
  String get lifeHappyBirthday =>
      '🎂 Selamat ulang tahun! Tahun baru, target baru';

  @override
  String get lifeYouAreLabel => 'Usiamu';

  @override
  String get lifeYearsUnit => 'tahun';

  @override
  String get lifeDaysLived => 'hari telah dijalani';

  @override
  String get lifePrayersPassed => 'shalat terlewati';

  @override
  String get lifeRamadansPassed => 'Ramadan';

  @override
  String lifeDaysToBirthday(String days) {
    return '$days hari menuju ulang tahunmu';
  }

  @override
  String lifeRoleModelOfDay(String age) {
    return 'Teladan hari ini · usia $age';
  }

  @override
  String get lifeSavedFilter => 'Tersimpan';

  @override
  String get lifeSavedStoriesTitle => '⭐ Kisah tersimpanmu';

  @override
  String lifeAtAgeHeading(String age) {
    return 'Di usia $age';
  }

  @override
  String get lifeYourAgeTag => ' (kamu)';

  @override
  String get lifeNothingSavedYet =>
      'Belum ada yang disimpan. Ketuk ⭐ pada kisah mana saja.';

  @override
  String get lifeNoStoryAtAge =>
      'Tidak ada kisah tercatat di usia ini, namun berikut yang terdekat:';

  @override
  String lifeAgeTagShort(String age) {
    return 'usia $age';
  }

  @override
  String get lifeWhatLiesAhead => 'Yang menanti di depan';

  @override
  String get lifeGoalThisYear => 'Targetku tahun ini';

  @override
  String get lifeWriteOneGoalHint =>
      'Tulis satu target yang kamu tekadkan di usia ini';

  @override
  String get lifeGoalYearPassed =>
      'Setahun telah berlalu. Sudah tercapai? Ketuk untuk menulis target baru';

  @override
  String get lifeDuaJarTitle => 'Toples Doa';

  @override
  String get lifeJarFullSnack =>
      '🫙 Toplesmu penuh hari ini. Semoga Allah mengabulkan';

  @override
  String get lifeWhoPrayFor => 'Siapa yang ingin kamu doakan?';

  @override
  String get lifeNameOrDescHint => 'Nama atau keterangan';

  @override
  String get lifeAddToJarBtn => 'Masukkan ke toples';

  @override
  String get lifeRemovedFromJar => 'Dihapus dari toples';

  @override
  String get lifeAddSomeoneBtn => 'Tambah seseorang';

  @override
  String get lifeJarEmptyTitle => 'Toplesmu masih kosong';

  @override
  String lifePrayedForCount(String done, String total) {
    return 'Sudah mendoakan $done dari $total';
  }

  @override
  String lifeBestStreakColon(String best) {
    return 'Rentetan terbaik: $best';
  }

  @override
  String get lifePrayedForAllBtn => 'Sudah mendoakan semua 🤲';

  @override
  String get lifeTodayJarComplete => '✨ Toples hari ini selesai';

  @override
  String get lifeSuggestedDuaTap => 'Saran doa · ketuk untuk lainnya';

  @override
  String get lifeJarEmptyBody =>
      'Tambahkan orang-orang tercinta dan kembalilah setiap hari untuk mendoakan mereka. Doa seorang Muslim bagi saudaranya tanpa sepengetahuannya dikabulkan, dan malaikat berkata: “Amin, dan bagimu hal yang sama.”';

  @override
  String lifePrayedTimes(String count) {
    return 'Didoakan $count kali';
  }

  @override
  String get lifeBlessingsTitle => 'Nikmat Harian';

  @override
  String get lifeBlessingsCompleteSnack =>
      '🌴 Alhamdulillah, 3 nikmat hari ini lengkap';

  @override
  String get lifeNoOldBlessings =>
      'Belum ada nikmat lama. Kembali besok untuk mengenangnya.';

  @override
  String get lifeStageSeed => 'Benih syukur';

  @override
  String get lifeStageSprout => 'Tunas syukur';

  @override
  String get lifeStageTree => 'Pohon syukur';

  @override
  String get lifeStagePalm => 'Kurma syukur';

  @override
  String lifeBlessingsCounted(String count) {
    return '$count nikmat tercatat';
  }

  @override
  String lifeTodayBlessingsHeading(String count, String max) {
    return 'Nikmat hari ini ($count/$max)';
  }

  @override
  String get lifeBlessingsVerseNote =>
      '“Dan jika kamu menghitung nikmat Allah, niscaya kamu tidak akan mampu menghitungnya.” (QS. An-Nahl: 18)\nNikmat Allah atas kita tak terhitung; kita berhenti sejenak untuk tiga nikmat tiap hari sekadar mengingatkan hati dan merasakan karunia-Nya.';

  @override
  String get lifeAlhamdulillahForHint => 'Alhamdulillah atas…';

  @override
  String get lifeBlessingsDoneBanner =>
      'Alhamdulillah, kamu mencatat 3 nikmat hari ini — dan nikmat Allah tak pernah putus. Sampai jumpa besok dengan hati bersyukur.';

  @override
  String get lifeRemindOldBlessing => '💌 Ingatkan aku nikmat yang lalu';

  @override
  String get lifePreviousDays => 'Hari-hari sebelumnya';

  @override
  String get ghazawatTitle => 'Peperangan Nabi ﷺ';

  @override
  String get ghazawatExperimentalBadge => 'Eksperimental';

  @override
  String get ghazawatSoonBadge => 'Segera';

  @override
  String get ghazawatIntroBanner =>
      'Eksperimental: adegan animasi yang menggambarkan kembali tiap peperangan di petanya. Simulasi imajinatif — Nabi ﷺ, para Sahabat, dan malaikat tidak pernah digambarkan.';

  @override
  String get ghazwaBadrName => 'Perang Badar';

  @override
  String get ghazwaUhudName => 'Perang Uhud';

  @override
  String get ghazwaKhandaqName => 'Perang Khandaq';

  @override
  String get ghazwaFathName => 'Fathu Makkah';

  @override
  String get ghazwaHunaynName => 'Perang Hunain';

  @override
  String get ghazwaMuslimsSide => 'Kaum Muslimin';

  @override
  String get ghazwaQurayshSide => 'Quraisy';

  @override
  String get ghazwaConfederatesSide => 'Pasukan Ahzab';

  @override
  String get ghazwaIdolsSide => 'Berhala';

  @override
  String get ghazwaMartyrsLabel => 'Syuhada';

  @override
  String get ghazwaSlainLabel => 'Tewas';

  @override
  String get ghazwaCaptivesLabel => 'Tawanan';

  @override
  String get ghazwaSlainKhandama => 'Tewas di Khandamah';

  @override
  String ghazwaSceneNum(String num) {
    return 'ADEGAN $num';
  }

  @override
  String get ghazwaDisclaimer1 =>
      'Simulasi imajinatif — Nabi ﷺ, para Sahabat, dan malaikat tidak pernah digambarkan: pasukan berupa titik, cahaya adalah simbol.';

  @override
  String get ghazwaDisclaimer2 =>
      'Simulasi imajinatif — Nabi ﷺ, para Sahabat, dan malaikat tidak pernah digambarkan: pasukan berupa titik (tiap titik = dua pejuang), cahaya adalah simbol.';

  @override
  String get ghazwaBadrEndTitle => 'Kemenangan pada 17 Ramadan';

  @override
  String get ghazwaBadrEndNote =>
      '‘Ubaidah bin al-Harits termasuk dari empat belas syuhada: beliau wafat akibat luka-lukanya setelah pertempuran.';

  @override
  String get ghazwaUhudEndTitle => 'Pelajaran yang tak pernah terlupakan';

  @override
  String get ghazwaUhudArchersStat => 'pemanah meninggalkan posnya';

  @override
  String get ghazwaUhudEndNote =>
      'Ketaatan pada perintah membawa kemenangan; meninggalkannya — walau demi rampasan perang — membalikkan keadaan. Uhud tetap menjadi pelajaran tentang kesabaran dan keteguhan.';

  @override
  String get ghazwaKhandaqEndTitle => 'Kemenangan melalui sabar & siasat';

  @override
  String get ghazwaKhandaqSiegeStat => 'malam pengepungan';

  @override
  String get ghazwaKhandaqEndNote =>
      'Parit yang mereka gali, kesabaran yang meneguhkan mereka, siasat yang memecah koalisi, dan angin yang mengakhiri pengepungan.';

  @override
  String get ghazwaFathEndTitle => 'Penaklukan Terbesar';

  @override
  String get ghazwaFathIdolsStat => 'berhala dihancurkan';

  @override
  String get ghazwaFathDaysStat => 'hari di Makkah';

  @override
  String get ghazwaFathEndNote =>
      'Mereka memasuki Makkah hampir tanpa pertempuran — dan beliau bersabda kepada penduduknya: “Pergilah — kalian semua bebas.”';

  @override
  String get weeklyShareTooltip => 'Bagikan sebagai gambar';

  @override
  String get weeklyEmptyPrompt =>
      'Belum ada shalat tercatat pekan ini. Mulai dari taman di Beranda 🌱';

  @override
  String get weeklyShareTreeBtn => 'Bagikan pohon mingguanmu';

  @override
  String get weeklyFridayNote =>
      'Setiap Jumat petang Anda menerima notifikasi berisi ringkasan mingguan.';

  @override
  String get ornamentScreenTitle => 'Ornamen bulan ini';

  @override
  String ornamentShareHeader(String month, String year) {
    return 'Ornamen $month $year H';
  }

  @override
  String ornamentLitPrayers(String prayed, String possible) {
    return 'Kamu menyalakan $prayed dari $possible shalat bulan ini';
  }

  @override
  String get ornamentDesc =>
      'Setiap cincin adalah satu shalat, setiap kelopak satu hari. Makin terjaga, makin bercahaya — dan tampilannya berbeda tiap bulan. Bagikan atau simpan sebagai wallpaper ponsel.';

  @override
  String get ornamentShareSaveBtn => 'Bagikan / simpan sebagai gambar';

  @override
  String get hijriEraSuffix => 'H';
}
