import '../../../../core/utils/app_locale_utils.dart';
import 'package:boshra/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:boshra/features/quran/data/quran_i18n.dart';

/// Professional, highly visual and localizable "About Boshra" screen.
class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  static String? _cachedVersion;
  static String? _cachedBuildNumber;

  late String _version = _cachedVersion ?? '1.0.0';
  late String _buildNumber = _cachedBuildNumber ?? '4';

  @override
  void initState() {
    super.initState();
    if (_cachedVersion == null) {
      _loadPackageInfo();
    }
  }

  Future<void> _loadPackageInfo() async {
    try {
      final info = await PackageInfo.fromPlatform();
      _cachedVersion = info.version;
      _cachedBuildNumber = info.buildNumber;
      if (mounted) {
        setState(() {
          _version = info.version;
          _buildNumber = info.buildNumber;
        });
      }
    } catch (_) {}
  }

  Future<void> _launchUrl(String urlString, {LaunchMode mode = LaunchMode.platformDefault}) async {
    final url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: mode);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF141A14) : cs.surface;
    final ar = context.isAr;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          context.qt('عن تطبيق بُشرى', 'About Boshra'),
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 36),
        children: [
          // APP HERO HEADER
          Center(
            child: Column(
              children: [
                SizedBox(
                  width: 96,
                  height: 96,
                  child: Image.asset(
                    'assets/icons/main_logo.png',
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.mosque_rounded,
                      size: 56,
                      color: cs.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  AppLocalizations.of(context)!.appTitle,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: cs.primary,
                    letterSpacing: AppLocaleUtils.isConnectedScript(
                            Localizations.localeOf(context).languageCode)
                        ? null
                        : 1.1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  context.qt(
                    'رفيقك الإسلامي اليومي • خالصٌ لوجه الله تعالى',
                    'Your Daily Islamic Companion • 100% Free & Ad-Free',
                  ),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.5,
                    color: cs.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: cs.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: cs.primary.withValues(alpha: 0.2)),
                  ),
                  child: Text(
                    'v$_version (Build $_buildNumber)',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.bold,
                      color: cs.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // VISION & MISSION CARD
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [cs.primary.withValues(alpha: 0.2), cs.surfaceContainerHighest]
                    : [cs.primary.withValues(alpha: 0.08), cs.primaryContainer.withValues(alpha: 0.25)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: cs.primary.withValues(alpha: 0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.auto_awesome_rounded, color: cs.primary, size: 22),
                    const SizedBox(width: 8),
                    Text(
                      context.qt('رسالة تطبيق بُشرى', 'Our Mission'),
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  context.qt(
                    'صُمّم تطبيق بُشرى ليكون واحتك الإيمانية الهادئة؛ يجمع بين دقة مواقيت الصلاة والأذان، وحلاوة تلاوة القرآن الكريم وتدبره، وبناء عادات الصلاة من خلال حديقة صلواتك ورفيقك طائر بُشرى، مع إثراء معرفتك بالسيرة النبوية ومسابقة الصحابة وأسماء الله الحسنى، في تجربة راقية خالية تماماً من الإعلانات والتشتيت.',
                    'Boshra was crafted to be your peaceful spiritual sanctuary; combining accurate prayer times and Adhan, Quran reading and contemplation, prayer habit tracking through your prayer garden and Bushra bird, alongside Islamic knowledge with the Sahaba quiz and the 99 Names of Allah — all in an ad-free, distraction-free environment.',
                  ),
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.65,
                    color: cs.onSurface,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // CORE FEATURES LIST
          _SectionTitle(
            icon: Icons.stars_rounded,
            title: context.qt('أبرز مميزات بُشرى', 'Core Features'),
          ),
          const SizedBox(height: 12),
          _CardContainer(
            children: [
              _FeatureTile(
                icon: Icons.menu_book_rounded,
                title: context.qt('القرآن الكريم والتفاسير', 'The Holy Quran & Tafsir'),
                subtitle: context.qt(
                  'المصحف الشريف بالرسم العثماني الموثوق، التفسير الميسر، الفهارس، ومتابعة الختمات.',
                  'Uthmanic script, easy Tafsir, Surah index, and personalized Khatma plans.',
                ),
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.headset_rounded,
                title: context.qt('تلاوات كبار القراء وتنزيل الأوفلاين', 'Quran Audio & Offline Downloads'),
                subtitle: context.qt(
                  'استماع خاشع بأصوات كبار المشايخ مع إمكانية تحميل السور كاملة للاستماع دون إنترنت.',
                  'Soulful recitations by renowned reciters with complete offline Surah downloads.',
                ),
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.access_time_filled_rounded,
                title: context.qt('مواقيت الصلاة والأذان بصوت 9 مؤذنين', 'Accurate Prayer Times & Adhan'),
                subtitle: context.qt(
                  'حساب دقيق لمدينتك، أصوات أذان عذبة لكبار المؤذنين، بانر الإيقاف الذكي، وتنبيهات مسبقة.',
                  'Precise calculation, 9 iconic Muadhin voices, dismissible Adhan banner, and pre-prayer alerts.',
                ),
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.flutter_dash_rounded,
                title: context.qt('طائر بُشرى الرفيق التفاعلي', 'Bushra Companion Bird'),
                subtitle: context.qt(
                  'رفيق تفاعلي يشاركك صلواتك، يذهب للمسجد بعد صلاتك، ويعود بهدايا نبوية وأحاديث شريفة.',
                  'An interactive companion that shares your prayers, visits the mosque, and brings prophetic gifts.',
                ),
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.park_rounded,
                title: context.qt('حديقة صلواتك وتتابع الصلوات', 'Prayer Garden & Streaks'),
                subtitle: context.qt(
                  'شجرة خاصة لكل صلاة تنمو وتزهر مع التزامك اليومي، محفزة لك على أداء الفروض في وقتها.',
                  'A growing spiritual garden with species per prayer, flourishing with your daily streak.',
                ),
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.quiz_rounded,
                title: context.qt('مسابقة «اعرف الصحابي» (365 سؤال)', 'Sahaba Quiz (365 Days)'),
                subtitle: context.qt(
                  'سؤال يومي متجدد من السيرة النبوية مع نظام النقاط والأوسمة التكريمية الفاخرة.',
                  'A daily question from the Seerah with difficulty levels, points, and honorary medals.',
                ),
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.light_mode_rounded,
                title: context.qt('أسماء الله الحسنى ومعانيها', '99 Names of Allah'),
                subtitle: context.qt(
                  'شرح معاني أسماء الله الحسنى وتدبرها وفضائل الدعاء بها.',
                  'Explore meanings, explanations, and spiritual reflections of the 99 Divine Names.',
                ),
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.card_giftcard_rounded,
                title: context.qt('صندوق الجمعة والكنوز الأسبوعية', 'Friday Chest & Weekly Treasures'),
                subtitle: context.qt(
                  'كنوز وسنن نبوية متجددة في كل جمعة لتذكيرك بسنن وبركات يوم الجمعة المبارك.',
                  'Weekly Friday gifts, prophetic Sunnahs, and spiritual reminders for Jumu‘ah.',
                ),
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.fingerprint_rounded,
                title: context.qt('المسبحة الذكية وحصن المسلم', 'Smart Tasbih & Azkar'),
                subtitle: context.qt(
                  'أذكار الصباح والمساء، أذكار النوم والصلاة، مع مسبحة إلكترونية تفاعلية باهتزاز لمسي.',
                  'Morning/evening Azkar, Fortress of the Muslim, with haptic-enabled digital tasbih.',
                ),
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.explore_rounded,
                title: context.qt('بوصلة اتجاه القبلة الدقيقة', 'Precise Qibla Compass'),
                subtitle: context.qt(
                  'تحديد اتجاه الكعبة المشرفة بدقة عالية بالاعتماد على مستشعرات جهازك.',
                  'Real-time compass pointing accurately towards the Holy Kaaba.',
                ),
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.radio_rounded,
                title: context.qt('165+ إذاعة إسلامية وقرآنية', '165+ Live Islamic Radios'),
                subtitle: context.qt(
                  'بث مباشر على مدار 24 ساعة لإذاعات القرآن الكريم والتفسير والرقية الشرعية.',
                  '24/7 streaming for international Quran stations, Tafsir, and Islamic relays.',
                ),
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.shield_moon_rounded,
                title: context.qt('غزوتا بدر وأُحد التفاعليتان', 'Badr & Uhud Battle Simulators'),
                subtitle: context.qt(
                  'محاكاة مرئية وتفاصيل تاريخية مشوقة لأعظم معارك صدر الإسلام.',
                  'Interactive animated canvas and strategic historical recap of Badr and Uhud.',
                ),
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.wb_twilight_rounded,
                title: context.qt('المظهر الحي التفاعلي مع السماء', 'Living Sky Theme'),
                subtitle: context.qt(
                  'تدرجات لونية تتناغم تلقائياً مع أوقات الشروق والغروب وحالة سماء مدينتك.',
                  'Dynamic aesthetic that breathes with real-time solar phases and sky ambiance.',
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          // ACTION CARDS (RATE, SHARE, CONTACT, LICENSES)
          _SectionTitle(
            icon: Icons.favorite_outline_rounded,
            title: context.qt('المشاركة والتواصل', 'Connect & Support'),
          ),
          const SizedBox(height: 12),
          _CardContainer(
            children: [
              _ActionTile(
                icon: Icons.star_rate_rounded,
                title: context.qt('تقييم تطبيق بُشرى على جوجل بلاي', 'Rate Boshra on Google Play'),
                subtitle: context.qt('دعمك بالتقييم الطيب يسهم في وصول التطبيق للمزيد من المسلمين', 'Your 5-star review helps more Muslims discover Boshra'),
                onTap: () => _launchUrl('https://play.google.com/store/apps/details?id=com.app.boshra', mode: LaunchMode.externalApplication),
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.share_rounded,
                title: context.qt('مشاركة التطبيق (الدال على الخير كفاعله)', 'Share Boshra with Loved Ones'),
                subtitle: context.qt('شارك الأجر وانشر التطبيق مع عائلتك وأصدقائك', 'Share the reward by spreading the app to family and friends'),
                onTap: () {
                  final text = ar
                      ? 'تطبيق «بُشرى» رفيقك الإسلامي اليومي: قرآن، أذكار، مواقيت صلاة، أذان، وحديقة صلواتك بدون أي إعلانات لوجه الله تعالى:\nhttps://play.google.com/store/apps/details?id=com.app.boshra'
                      : 'Boshra: Your daily Islamic companion with Quran, Adhan, Azkar, and habit tracking — 100% free and ad-free:\nhttps://play.google.com/store/apps/details?id=com.app.boshra';
                  Share.share(text);
                },
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.chat_rounded,
                title: context.qt('تواصل معنا عبر واتساب', 'WhatsApp Support'),
                subtitle: context.qt('لاقتراح ميزات جديدة أو الإبلاغ عن أي ملاحظة', 'Suggest new features or report any feedback directly'),
                onTap: () => _launchUrl('https://wa.me/201150125129', mode: LaunchMode.externalApplication),
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.mail_outline_rounded,
                title: context.qt('مراسلة المطور عبر البريد الإلكتروني', 'Email the Developer'),
                subtitle: context.qt('mahmoudashraf.eng19@gmail.com', 'mahmoudashraf.eng19@gmail.com'),
                onTap: () => _launchUrl('mailto:mahmoudashraf.eng19@gmail.com?subject=Boshra%20Feedback'),
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.code_rounded,
                title: context.qt('تراخيص المصادر المفتوحة', 'Open Source Licenses'),
                subtitle: context.qt('المكتبات والبرمجيات مفتوحة المصدر المستخدمة في التطبيق', 'Third-party open-source libraries that make Boshra possible'),
                onTap: () {
                  showLicensePage(
                    context: context,
                    applicationName: 'Boshra',
                    applicationVersion: _version,
                    applicationIcon: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Image.asset(
                        'assets/icons/main_logo.png',
                        width: 64,
                        errorBuilder: (c, e, s) => Icon(Icons.mosque_rounded, size: 64, color: cs.primary),
                      ),
                    ),
                    applicationLegalese: ar
                        ? 'تطبيق بُشرى وقف لوجه الله تعالى • جميع الحقوق محفوظة لخدمة المسلمين'
                        : 'Boshra is a free waqf for the sake of Allah • Dedicated to the Ummah',
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 28),

          // DEVELOPER INFO & DEDICATION
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cs.surfaceContainerLow,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.3)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: cs.primary.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.code_rounded, color: cs.primary, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.qt('تطوير وبرمجة', 'Developed By'),
                            style: TextStyle(fontSize: 12.5, color: cs.onSurfaceVariant),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            context.qt('المهندس / محمود أشرف', 'Eng. Mahmoud Ashraf'),
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // MEMORIAL & DEDICATION (SADAQAH JARIYAH)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark
                        ? cs.primary.withValues(alpha: 0.15)
                        : cs.primaryContainer.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: cs.primary.withValues(alpha: 0.3), width: 1.2),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.favorite_rounded, color: cs.primary, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            context.qt('صدقة جارية • إهداء ودعاء', 'Sadaqah Jariyah • In Loving Memory'),
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.bold,
                              color: cs.primary,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(Icons.favorite_rounded, color: cs.primary, size: 18),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        context.qt(
                          'برجاء الدعاء بالرحمة والمغفرة للمرحومة بإذن الله:\nبُشرى محمد',
                          'Please pray for the mercy and forgiveness of the late:\nBoshra Mohamed',
                        ),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.bold,
                          height: 1.5,
                          color: cs.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        context.qt(
                          '«اللهم اغفر لها وارحمها، وعافها واعفُ عنها، واجعل قبرها روضةً من رياض الجنة، وأسكنها الفردوس الأعلى بغير حساب ولا سابقة عذاب.»',
                          '“May Allah grant her His vast mercy and forgiveness, illuminate her resting place, and admit her into the Highest Paradise (Al-Firdaws) without reckoning.”',
                        ),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          fontStyle: FontStyle.italic,
                          height: 1.6,
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),
                Text(
                  context.qt(
                    '«اللهم اجعل هذا العمل خالصاً لوجهك الكريم، وصدقةً جارية عني وعن والديّ وعن كل من ساهم في نشره واستخدامه.»',
                    '“O Allah, make this work purely for Your Noble Face, and an ongoing charity on behalf of myself, my parents, and everyone who contributed to its development and spread.”',
                  ),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                    height: 1.6,
                    color: cs.onSurfaceVariant.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // FOOTER
          Center(
            child: Column(
              children: [
                Text(
                  '${context.qt('الإصدار', 'Version')} $_version (${context.qt('البناء', 'Build')} $_buildNumber)',
                  style: TextStyle(
                    color: cs.onSurfaceVariant.withValues(alpha: 0.8),
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  context.qt('صُنِع بحب وإتقان لخدمة أمة الإسلام 🤍', 'Crafted with devotion for the Ummah 🤍'),
                  style: TextStyle(
                    color: cs.onSurfaceVariant.withValues(alpha: 0.6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final IconData icon;
  final String title;
  const _SectionTitle({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icon, color: cs.primary, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: cs.onSurface,
          ),
        ),
      ],
    );
  }
}

class _CardContainer extends StatelessWidget {
  final List<Widget> children;
  const _CardContainer({required this.children});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? cs.surfaceContainerHighest.withValues(alpha: 0.45) : Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.35)),
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: cs.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: cs.primary, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12.8,
                    color: cs.onSurfaceVariant,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: cs.primary, size: 24),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14.8,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12.2,
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: 19,
              color: cs.onSurfaceVariant.withValues(alpha: 0.5),
            ),
          ],
        ),
      ),
    );
  }
}
